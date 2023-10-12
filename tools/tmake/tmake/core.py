"""tmake core implementation

Creates internal representations from the rules defined in user manifests.
This process involves absolute path resolution, target/env include resolution,
Replacing referenced libraries and targets by their objects.

All parameters passed to these functions are sanity checked, this includes
checking for the existence of specified files.  Library definition consistency
is enforced when libraries are referenced (i.e. when used in a target()
or env() definition).
"""

import logging
import os

from . import file_utils
from . import rules
from . import exceptions

def reset_context():
    global selected_flow, flows, libs, targets, envs, tests
    selected_flow = {"tmr": {}, "impl": {}, "vrf": {}}
    flows = {}
    libs = {}
    targets = {}
    envs = {}
    tests = {}

def str_inherit(child, parent):
    """Inherit a string definition from a parent and a child value.
    In case the child does not specify, the parent value is used, otherwise
    the child value overrides the parent."""
    if child == "":
        return parent
    else:
        return child

def list_inherit(child, parent):
    """Handle list inheritance. Both child and parent lists may already contain elements.
    Inheritance happens according to the following rules:
      * parent elements are inserted before child elements
      * duplicates occuring in the child lists are suppressed
      * the order of parent and child lists is preserved
    """
    merged_list = parent.copy()
    for child_elem in child:
        if child_elem not in merged_list:
            merged_list.append(child_elem)
    return merged_list

def get_impl_corners():
    if not selected_flow["impl"]:
        raise exceptions.TmakeInternalError("No implementation flow selected while checking library corners. This should not have happened.")
    return selected_flow["impl"]["corners"]

def check_lib_corners(lib_spec):
    if not lib_spec["lib_files"]:
        logging.warning("No timing libraries have been defined for library %s" % lib_spec["name"])
        return

    corners = get_impl_corners()
    for corner_name, corner_desc in corners:
        if corner_name not in lib_spec["lib_files"]:
            raise exceptions.TmakeManifestError("%s corner missing for library %s" % (corner_desc, lib_spec["name"]))

""" manifest rule registration backend calls"""
def register_flow(flow_spec):
    flow_name = flow_spec["name"]
    flow_spec["dir"] = os.getcwd()
    if flow_name in flows:
        raise exceptions.TmakeManifestError("Redefinition of flow %s detected" % flow_name)
    if not flow_spec["rules"]:
        raise exceptions.TmakeManifestError("Flow does not define any rules")
    flow_spec["options_selected"] = {}
    for opt in flow_spec["options"]:
        flow_spec["options_selected"][opt] = None

    flows[flow_name] = flow_spec
    logging.debug("Registered flow %s" % flow_name)

def register_use(use_spec):
    flow_name = use_spec["name"]
    if flow_name not in flows:
        raise exceptions.TmakeManifestError("Selected flow %s not defined" % flow_name)

    flow = flows[flow_name]
    flow_rules = flow["rules"]
    for rule in flow_rules:
        if selected_flow[rule] and selected_flow[rule] is not flow:
            raise exceptions.TmakeManifestError("Conflicting 'use' rules detected")
        selected_flow[rule] = flow
        for opt_name, opt_spec in flow["options"].items():
            opt_desc, opt_vals = opt_spec
            if opt_name not in use_spec["options"]:
                raise exceptions.TmakeManifestError("Not all options for flow %s provided, missing %s" % (flow_name, opt_name))
            opt_sel = use_spec["options"][opt_name]
            if opt_sel not in opt_vals:
                raise exceptions.TmakeManifestError("Invalid option value selected for %s: %s" % (flow_name, opt_name))
            flow["options_selected"][opt_name] = opt_sel
        logging.debug("Selected flow %s for %s" % (flow_name, rule))

def register_lib(lib_spec):
    lib_name = lib_spec["name"]
    if lib_name in libs:
        raise exceptions.TmakeManifestError("Redefinition of library %s detected" % lib_name)
    
    # check existence of all referenced files
    for idx, path in enumerate(lib_spec["v_files"]):
        lib_spec["v_files"][idx] = file_utils.absolute_path(path)
        file_utils.check_file(lib_spec["v_files"][idx])
    
    for idx, path in enumerate(lib_spec["v_files_tmr"]):
        lib_spec["v_files_tmr"][idx] = file_utils.absolute_path(path)
        file_utils.check_file(lib_spec["v_files_tmr"][idx])

    for idx, path in enumerate(lib_spec["v_incdirs"]):
        lib_spec["v_incdirs"][idx] = file_utils.absolute_path(path)
        file_utils.check_dir(lib_spec["v_incdirs"][idx])

    if lib_spec["layout_info"]:
        lib_spec["layout_info"] = os.path.expandvars(lib_spec["layout_info"])
        if os.path.isdir(lib_spec["layout_info"]) or os.path.isfile(lib_spec["layout_info"]):
            lib_spec["layout_info"] = file_utils.absolute_path(lib_spec["layout_info"])

    for corner_name, corner_file in lib_spec["lib_files"].items():
        lib_spec["lib_files"][corner_name] = file_utils.absolute_path(corner_file)
        file_utils.check_file(lib_spec["lib_files"][corner_name])
    
    for corner_name, corner_file in lib_spec["si_files"].items():
        lib_spec["si_files"][corner_name] = file_utils.absolute_path(corner_file)
        file_utils.check_file(lib_spec["si_files"][corner_name])

    libs[lib_spec["name"]] = lib_spec
    logging.debug("Registered library %s" % lib_name)

def _lib_from_target(target_name, tmr):
    if target_name not in targets:
        raise exceptions.TmakeManifestError("Target %s not defined" % target_name)

    if tmr:
        impl_rule = "tmr-impl"
        target_top = targets[target_name]['top'] + "TMR"
        target_lib_name = target_name + "TMR"
    else:
        impl_rule = "impl"
        target_top = targets[target_name]['top']
        target_lib_name = target_name

    if target_lib_name in libs:
        logging.info("Library %s already registered, not re-registering" % target_top)
        return

    target_impl_dir = os.path.join(targets[target_name]["dir"], "implementation", target_name, impl_rule, "output")
    lib_corners = get_impl_corners()
    lib_dict = {}
    using_ldb_not_lib = None
    for corner, _ in lib_corners:
        base_path = os.path.join(target_impl_dir, "%s_%s" % (target_top, corner.lower()))

        if os.path.exists(base_path + ".ldb"):
            if using_ldb_not_lib is False:
                raise exceptions.TmakeInternalError("Compiled timing libraries (.ldb) available only for some corners of target %s in directory %s. Mixing .lib and .ldb is not allowed." % (target_top, target_impl_dir))

            lib_dict[corner] = base_path + ".ldb"
            using_ldb_not_lib = True
        elif os.path.exists(base_path + ".lib"):
            if using_ldb_not_lib is True:
                raise exceptions.TmakeInternalError("Compiled timing libraries (.ldb) available only for some corners of target %s in directory %s. Mixing .lib and .ldb is not allowed." % (target_top, target_impl_dir))

            lib_dict[corner] = base_path + ".lib"
            using_ldb_not_lib = False
        else:
            raise exceptions.TmakeFileError("Couldn't file neither .lib nor .ldb for target %s (corner %s) in %s." % (target_top, corner.lower(), target_impl_dir))

    lib_spec = {
        "name": target_lib_name,
        "desc": "Auto-generated post-implementation library from target %s." % target_name,
        "v_files": [os.path.join(target_impl_dir, "%s.v" % target_top)],
        "v_files_tmr": [],
        "v_incdirs": [],
        "lib_files": lib_dict,
        "si_files": {},
        "layout_info": os.path.join(target_impl_dir, target_top)}

    register_lib(lib_spec)

def impl_lib_from_target(target_name):
    _lib_from_target(target_name, False)

def tmr_impl_lib_from_target(target_name):
    _lib_from_target(target_name, True)

def register_target(target_spec):
    target_name = target_spec["name"]
    if target_name in targets:
        raise exceptions.TmakeManifestError("Redefinition of target %s detected" % target_name)

    target_spec["dir"] = os.getcwd()

    # Unpack includes
    rtl_includes = []

    for block_name in target_spec["includes"]:
        block_flavor = target_spec["includes"][block_name]

        try:
            if block_flavor == "rtl":
                rtl_includes.append(block_name)
            elif block_flavor == "impl":
                _lib_from_target(block_name, False)
                target_spec["libs"].append(block_name)
            elif block_flavor == "tmr-impl":
                _lib_from_target(block_name, True)
                target_spec["libs"].append(block_name + "TMR")
            else:
                raise exceptions.TmakeManifestError("Unsupported stage '%s' for include %s in target %s" % (block_flavor, block_name, target_name))

        except exceptions.TmakeFileError as e:
            raise exceptions.TmakeIncludeError("Unable to create %s library from target %s: Implementation output is missing or incomplete." % (block_flavor, block_name))

    # check referenced files for existence
    for idx, path in enumerate(target_spec["rtl_files"]):
        target_spec["rtl_files"][idx] = file_utils.absolute_path(path)
        file_utils.check_file(target_spec["rtl_files"][idx])
    
    for idx, path in enumerate(target_spec["rtl_incdirs"]):
        target_spec["rtl_incdirs"][idx] = file_utils.absolute_path(path)
        file_utils.check_dir(target_spec["rtl_incdirs"][idx])

    # check referenced libraries
    for lib_name in target_spec["libs"]:
        if lib_name not in libs:
            raise exceptions.TmakeManifestError("Library %s not defined" % lib_name)
        check_lib_corners(libs[lib_name])

    # process includes
    for include in rtl_includes:
        if include not in targets:
            raise exceptions.TmakeManifestError("Included target %s not defined" % include)
        target_spec["top"] = str_inherit(target_spec["top"], targets[include]["top"])
        target_spec["rtl_files"] = list_inherit(target_spec["rtl_files"], targets[include]["rtl_files"])
        target_spec["rtl_incdirs"] = list_inherit(target_spec["rtl_incdirs"], targets[include]["rtl_incdirs"])
        target_spec["libs"] = list_inherit(target_spec["libs"], targets[include]["libs"])
    target_spec["includes"] = []

    targets[target_name] = target_spec
    logging.debug("Registered target %s" % target_name)

def register_env(env_spec):
    if not selected_flow["vrf"]:
        raise exceptions.TmakeManifestError("Environments can not be defined without selected vrf flow.")

    env_name = env_spec["name"]

    # check referenced files for existence
    for idx, path in enumerate(env_spec["vrf_files"]):
        env_spec["vrf_files"][idx] = file_utils.absolute_path(path)
        file_utils.check_file(env_spec["vrf_files"][idx])
    
    for idx, path in enumerate(env_spec["vrf_incdirs"]):
        env_spec["vrf_incdirs"][idx] = file_utils.absolute_path(path)
        file_utils.check_dir(env_spec["vrf_incdirs"][idx])

    # check referenced libraries
    for lib_name in env_spec["vrf_libs"]:
        if lib_name not in libs:
            raise exceptions.TmakeManifestError("Library %s not defined" % lib_name)
        check_lib_corners(libs[lib_name])

    # check simulator options
    simulators = [sim[0] for sim in selected_flow["vrf"]["simulators"]]
    for sim_name in env_spec["vrf_options"]:
        if sim_name not in simulators:
            raise exceptions.TmakeManifestError("Simulator %s not defined in selected verification flow." % sim_name)

    if env_spec["default_sim"] and env_spec["default_sim"] not in simulators:
        raise exceptions.TmakeManifestError("Default simulator %s not defined in selected verification flow." % env_spec["default_sim"])
    
    frameworks = [fw[0] for fw in selected_flow["vrf"]["simulation_frameworks"]]
    if env_spec["vrf_framework"] and env_spec["vrf_framework"] not in frameworks:
        raise exceptions.TmakeManifestError("Simulation framework %s not defined in selected verification flow." % env_spec["vrf_framework"])
    
    # process includes
    for include in env_spec["includes"]:
        if include not in envs:
            raise exceptions.TmakeManifestError("Included environment %s not defined" % include)
        env_spec["target"] = str_inherit(env_spec["target"], envs[include]["target"])
        env_spec["vrf_files"] = list_inherit(env_spec["vrf_files"], envs[include]["vrf_files"])
        env_spec["vrf_incdirs"] = list_inherit(env_spec["vrf_incdirs"], envs[include]["vrf_incdirs"])
        env_spec["vrf_libs"] = list_inherit(env_spec["vrf_libs"], envs[include]["vrf_libs"])
        env_spec["vrf_defines"] = list_inherit(env_spec["vrf_defines"], envs[include]["vrf_defines"])
        for opt_k, opt_v in envs[include]["vrf_options"].items():
            if opt_k not in env_spec["vrf_options"]:
                env_spec["vrf_options"][opt_k] = opt_v
            else:
                env_spec["vrf_options"][opt_k].extend(opt_v)

        env_spec["vrf_top"] = str_inherit(env_spec["vrf_top"], envs[include]["vrf_top"])
        env_spec["vrf_framework"] = str_inherit(env_spec["vrf_framework"], envs[include]["vrf_framework"])
        env_spec["vrf_framework_top"] = str_inherit(env_spec["vrf_framework_top"], envs[include]["vrf_framework_top"])
        env_spec["default_sim"] = str_inherit(env_spec["default_sim"], envs[include]["default_sim"])

    env_spec["includes"] = []

    if env_spec["_is_test"]:
        if env_spec["target"] not in targets:
            raise exceptions.TmakeManifestError("Test %s defined with invalid target: %s" % (env_name, env_spec["target"]))
    
        if not env_spec["default_sim"]:
            raise exceptions.TmakeManifestError("Test %s defined without default simulator." % env_name)

        if (env_name, env_spec["target"]) in envs:
            raise exceptions.TmakeManifestError("Redefinition of test %s for target %s detected" % (env_name, env_spec["target"]))
        
        tests[(env_name, env_spec["target"])] = env_spec
        logging.debug("Registered test %s" % env_name)
    else:
        if env_name in envs:
            raise exceptions.TmakeManifestError("Redefinition of environment %s detected" % env_name)
        envs[env_name] = env_spec
        logging.debug("Registered environment %s" % env_name)

def cleanup():
    """Cleanup method, to be invoked after manifest reading.
      - Removes all environments that are not tests
      - Removes all targets that define no "top"
    """
    # delete all environments that are not tests
    env_list = list(envs.keys())
    for env in env_list:
        if not envs[env]["_is_test"] or not envs[env]["vrf_files"]:
            del envs[env]
            logging.debug("Removed environment %s" % env)

    # delete all targets that have no top level or no rtl files defined
    target_list = list(targets.keys())
    for target in target_list:
        if targets[target]["top"] == "" or not targets[target]["rtl_files"]:
            del targets[target]
            logging.debug("Removed target %s" % target)

    # check if all environment targets are still there
    for env_name, env_dict in envs.items():
        if env_dict["target"] not in targets:
            raise exceptions.TmakeManifestError("Target %s referenced in environment %s is not a valid target." % (env_dict["target"], env_name))
        if env_dict["default_sim"] == "":
            raise exceptions.TmakeManifestError("No default simulator specified for environment %s" % env_name)

def get_selected_flow(name):
    return selected_flow[name]

def get_target(name):
    return targets[name]

def is_target(name):
    return name in targets

def get_env(name):
    return envs[name]

def is_env(name):
    return name in envs

def get_test(test_name, target_name):
    return tests[(test_name, target_name)]

def is_test(test_name, target_name):
    return (test_name, target_name) in tests

def get_test_names_for_target(target):
    test_names = []
    for test_key in tests:
        if test_key[1] == target:
            test_names.append(test_key[0])
    return test_names

def get_lib(name):
    return libs[name]

def run(target_rule, test, force, clean, populate, global_args):
    # verify command line arguments
    try:
        target, rule = target_rule.split("-", 1)
    except ValueError:
        raise exceptions.TmakeRuntimeError("Invalid target-rule-combination specified.")

    if target not in targets:
        raise exceptions.TmakeRuntimeError("No such target: %s" % target)
    if test is not None and (test, target) not in tests:
        raise exceptions.TmakeRuntimeError("No such test: %s" % test)

    # pass control to rule implementation
    rules.run(target, rule, test, force, clean, populate, global_args)

def log_libs():
    logging.info("Available libraries:")
    for lib in libs:
        logging.info("- %s", lib)

def log_targets():
    logging.info("Available targets:")
    for target in targets:
        logging.info("- %s", target)

def log_targets_and_tests():
    logging.info("Available targets and associated tests:")
    for target in targets:
        logging.info("- %s", target)
        for test_key in tests:
            if test_key[1] == target:
                logging.info("    - %s", test_key[0])

def log_tests_for_target(target):
    logging.info("Available tests for target %s:", target)
    for test_key in tests:
        if test_key[1] == target:
            logging.info("- %s", test_key[0])

def log_tests():
    logging.info("Available tests:")
    for test_key in tests:
        logging.info("- %s", test_key[0])
