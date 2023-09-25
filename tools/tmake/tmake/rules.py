"""Target rule implementation"""

import datetime
import os
import shutil
import logging
import string
from . import core
from . import file_utils
from . import exceptions

def log_ctimes(file_list):
    logging.debug("| Timestamp                  | Path")
    for cur_file in sorted(file_list, key=os.path.getctime, reverse=True):
        logging.debug("| %s | %s", datetime.datetime.fromtimestamp(os.path.getctime(cur_file)), cur_file)

def update_required(in_files, out_files):
    """Checks whether an update is required for two sets of files
    A rule update is required whenever the newest input file is more recent than the oldest output file.
    
    The callee must ensure that all provided files exist in the file system.

    Symlinks are removed from the list of input files, as they don't have their own creation time.
    In case all output files are symlinks, a warning is emitted and the target is assumed
    to be up-to-date. This may happen in certain versioning systems, which convert read-only
    copies of design of files to symlinks pointing to a shared cache area.

    """
    in_files = list(filter(lambda x: not os.path.islink(x), in_files))
    out_files = list(filter(lambda x: not os.path.islink(x), out_files))
    if not in_files:
        raise exceptions.TmakeRuntimeError("All input files are symlinks. Cannot reliably check input file modification dates.")

    if not out_files:
        logging.warn("All output files are symlinks. Rule execution will be skipped regardless of file timestamp.")
        return 0

    newest_in = max(in_files, key=os.path.getctime)
    oldest_out = min(out_files, key=os.path.getctime)
    if global_opts["verbosity"]:
        logging.debug("Source files:")
        log_ctimes(in_files)
        logging.debug("Destination files:")
        log_ctimes(out_files)
    if os.path.getctime(newest_in) > os.path.getctime(oldest_out):
        return newest_in
    return 0

global_opts = {}
def global_tpl_dict(rule):
    """Pupulates a templating dictionary from the global command line options."""
    tpl_dict = {}
    tpl_dict["TMAKE_INTERACTIVE"] = int(global_opts["interactive"])
    tpl_dict["TMAKE_VERBOSITY"] = global_opts["verbosity"]
    if rule.endswith("tmr"):
        tpl_dict["TMAKE_RUN_OPTIONS"] = global_opts["tmr-options"]
    if rule.endswith("impl"):
        tpl_dict["TMAKE_RUN_OPTIONS"] = global_opts["impl-options"]
    if rule.endswith("vrf"):
        tpl_dict["TMAKE_RUN_OPTIONS"] = global_opts["vrf-options"]
        tpl_dict["TMAKE_SIM_SIMULATOR"] = global_opts["simulator"]
        tpl_dict["TMAKE_SIM_DELAY_CORNER"] = global_opts["delays"]
        tpl_dict["TMAKE_SIM_DEFINES"] = " ".join(global_opts["vrf-defines"])
    return tpl_dict

def vrf_generic_tpl_dict(target_name, test_name, rule):
    """Populates a templating dictionary for verification targets:
        TMAKE_TOP: target top level name
        TMAKE_SIM_TOP: verification env top level name
        TMAKE_SIM_DEFINES: as specified in verification env
        TMAKE_SIM_FILES: as specified in verification env
        TMAKE_SIM_FRAMEWORK{_TOP}: as specified in verification env
        TMAKE_SIM_SIMULATOR: from command line option or manifest
        TMAKE_SIM_OPTIONS: from manifest
    """

    target = core.get_target(target_name)
    test = core.get_test(test_name, target_name)
    tpl_dict = global_tpl_dict(rule)
    tpl_dict["TMAKE_TOP"] = target["top"]
    tpl_dict["TMAKE_SIM_TOP"] = test["vrf_top"]
    tpl_dict["TMAKE_SIM_FILES"] = " ".join(test["vrf_files"])
    tpl_dict["TMAKE_SIM_FRAMEWORK"] = test["vrf_framework"]
    tpl_dict["TMAKE_SIM_FRAMEWORK_TOP"] = test["vrf_framework_top"]
    tpl_dict["TMAKE_SIM_DEFINES"] += " " + " ".join(test["vrf_defines"])

    if tpl_dict["TMAKE_SIM_SIMULATOR"] is None:
        tpl_dict["TMAKE_SIM_SIMULATOR"] = test["default_sim"]
    simulator = tpl_dict["TMAKE_SIM_SIMULATOR"]

    if simulator in test["vrf_options"]:
        tpl_dict["TMAKE_SIM_OPTIONS"] = " ".join(test["vrf_options"][simulator])
    else:
        tpl_dict["TMAKE_SIM_OPTIONS"] = ""

    if not tpl_dict["TMAKE_SIM_DELAY_CORNER"]:  # set default if none provided
        if "impl" in rule:  # by default, use max delays for netlist verification
            logging.warning("Delay corner has been changed to maximum delays for post-implementation verification.")
            tpl_dict["TMAKE_SIM_DELAY_CORNER"] = "max"
        else:  # by default, use typ delays for RTL verification
            tpl_dict["TMAKE_SIM_DELAY_CORNER"] = "typ"

    if "vrf" in rule:
        tpl_dict["TMAKE_SIM_DEFINES"] += " SIM"
    if "tmr" in rule:
        tpl_dict["TMAKE_SIM_DEFINES"] += " TMR"
    if "impl" in rule:
        tpl_dict["TMAKE_SIM_DEFINES"] += " NETLIST"

    return tpl_dict

def vrf_basedir(target):
    """Use user-provided verification base directory if provided, otherwise use target manifest location"""
    if global_opts["vrfdir"]:
        return file_utils.absolute_path(global_opts["vrfdir"])
    else:
        return os.path.join(target["dir"], "verification")

def vrf_target_dir(target_name):
    """Append branch name to target name in case a branch name was provided."""
    if global_opts["branch"]:
        return ".".join([target_name, global_opts["branch"]])
    else:
        return target_name

def vrf_run(target_name, test_name, rule, force):
    """Execution method for (untriplicated) verification rule.

    Provides all includes, RTL files and verification files as specified
    in the manifest.
    """
    target = core.get_target(target_name)
    test = core.get_test(test_name, target_name)

    tpl_dict = vrf_generic_tpl_dict(target_name, test_name, rule)

    tpl_dict["TMAKE_INCLUDE_DIRS"] = " ".join(target["rtl_incdirs"])
    tpl_dict["TMAKE_INCLUDE_DIRS"] += " " + " ".join(test["vrf_incdirs"])
    tpl_dict["TMAKE_DESIGN_VERILOG_FILES"] = " ".join(target["rtl_files"])

    tpl_dict["TMAKE_LIB_VERILOG_FILES"] = ""
    for lib in target["libs"]:
        tpl_dict["TMAKE_LIB_VERILOG_FILES"] += " " + " ".join(core.get_lib(lib)["v_files"])
        tpl_dict["TMAKE_INCLUDE_DIRS"] += " " + " ".join(core.get_lib(lib)["v_incdirs"])

    for lib in test["vrf_libs"]:
        tpl_dict["TMAKE_LIB_VERILOG_FILES"] += " " + " ".join(core.get_lib(lib)["v_files"])
        tpl_dict["TMAKE_INCLUDE_DIRS"] += " " + " ".join(core.get_lib(lib)["v_incdirs"])

    configdir = os.path.join(target["dir"], "config", target_name, rule, test_name)
    destdir = os.path.join(vrf_basedir(target), vrf_target_dir(target_name), rule, test_name)
    copy_and_template(configdir, destdir, tpl_dict)
    execute_flow_stage(destdir, "vrf")

    return 0

def vrf_clean(target_name, test_name, rule):
    target = core.get_target(target_name)
    destdir = os.path.join(vrf_basedir(target), vrf_target_dir(target_name), rule, test_name)
    if os.path.exists(destdir) and os.path.isdir(destdir):
        shutil.rmtree(destdir)

def tmr_vrf_run(target_name, test_name, rule, force):
    """Execution method for (triplicated) verification rule.

    Assumes that all RTL includes have been taken care of during
    triplication and therefore does not pass these include dirs
    to verification.

    Defines a TMR symbol for verification.
    """
    target = core.get_target(target_name)
    test = core.get_test(test_name, target_name)

    tpl_dict = vrf_generic_tpl_dict(target_name, test_name, rule)
    # assume that triplication took care of all RTL imports, so only provide VRF include dirs
    tpl_dict["TMAKE_INCLUDE_DIRS"] = " ".join(test["vrf_incdirs"])

    tmr_out_dir = os.path.join(target["dir"], "implementation", target_name, "tmr", "output")
    tmr_rtl_files = tmr_get_rtl_filenames(target_name)
    tmr_rtl_files = [os.path.join(tmr_out_dir, fname) for fname in tmr_rtl_files]
    tpl_dict["TMAKE_DESIGN_VERILOG_FILES"] = " ".join(tmr_rtl_files)

    tpl_dict["TMAKE_LIB_VERILOG_FILES"] = ""
    for lib in target["libs"]:
        tpl_dict["TMAKE_LIB_VERILOG_FILES"] += " ".join(core.get_lib(lib)["v_files"]) + " "
        tpl_dict["TMAKE_INCLUDE_DIRS"] += " " + " ".join(core.get_lib(lib)["v_incdirs"])

    for lib in test["vrf_libs"]:
        tpl_dict["TMAKE_LIB_VERILOG_FILES"] += " ".join(core.get_lib(lib)["v_files"]) + " "
        tpl_dict["TMAKE_INCLUDE_DIRS"] += " " + " ".join(core.get_lib(lib)["v_incdirs"])

    configdir = os.path.join(target["dir"], "config", target_name, rule, test_name)
    destdir = os.path.join(vrf_basedir(target), vrf_target_dir(target_name), rule, test_name)
    copy_and_template(configdir, destdir, tpl_dict)
    execute_flow_stage(destdir, "vrf")

def tmr_get_rtl_filenames(target_name):
    """Generates a list of post-triplication files for a given target name.

    Assumes that triplication process disregards file hierarchy and all
    files end up with a TMR suffix. Only returns filenames without directory"
    """
    target = core.get_target(target_name)
    input_files = list(target["rtl_files"])
    output_files = []
    basenames = list(map(os.path.basename, input_files))
    names, exts = zip(*map(os.path.splitext, basenames))
    tmr_files = ["TMR".join(fname) for fname in zip(names, exts)]
    return tmr_files

def run_required(target_name, test_name, rule, src_files, check_fun, stage_output_files_fun):
    """Checks whether running is required for rules that _depend_ on input files AND _produce_ output files."""
    impl_check_result = check_fun(target_name, test_name, rule)
    if impl_check_result:
        logging.info("Expected output file %s does not exist, executing %s.", impl_check_result, rule)
        return True
    logging.debug("Checking if source files have changed:")
    update_check_result = update_required(src_files, stage_output_files_fun(target_name, test_name, rule))
    if update_check_result:
        logging.info("Input file %s is newer than newest output file, executing %s.", update_check_result, rule)
        return True
    return False

def tmr_run(target_name, test_name, rule, force):
    """Execution method for triplication rule.

    Passes all libraries, include directories and RTL files to the triplication
    flow.
    """
    target = core.get_target(target_name)
    tpl_dict = global_tpl_dict(rule)
    src_files = []
    tpl_dict["TMAKE_TOP"] = target["top"]
    tpl_dict["TMAKE_INCLUDE_DIRS"] = " ".join(target["rtl_incdirs"])

    tpl_dict["TMAKE_DESIGN_VERILOG_FILES"] = " ".join(target["rtl_files"])
    src_files.extend(target["rtl_files"])

    tpl_dict["TMAKE_LIB_VERILOG_FILES"] = ""
    for lib in target["libs"]:
        if core.get_lib(lib)["v_files_tmr"]:
            tpl_dict["TMAKE_LIB_VERILOG_FILES"] += " " + " ".join(core.get_lib(lib)["v_files_tmr"])
            src_files.extend(core.get_lib(lib)["v_files_tmr"])
        else:
            tpl_dict["TMAKE_LIB_VERILOG_FILES"] += " " + " ".join(core.get_lib(lib)["v_files"])
            src_files.extend(core.get_lib(lib)["v_files"])
        tpl_dict["TMAKE_INCLUDE_DIRS"] += " " + " ".join(core.get_lib(lib)["v_incdirs"])

    configdir = os.path.join(target["dir"], "config", target_name, rule)
    destdir = os.path.join(target["dir"], "implementation", target_name, rule)

    src_files.extend(file_utils.files_from_folder(configdir))
    if force or run_required(target_name, test_name, rule, src_files, tmr_check, tmr_get_output_files):
        copy_and_template(configdir, destdir, tpl_dict)
        execute_flow_stage(destdir, "tmr")
    else:
        logging.info("Output files are up-to-date, not executing tmr.")

def tmr_get_output_files(target_name, test_name, rule):
    target = core.get_target(target_name)
    destdir = os.path.join(target["dir"], "implementation", target_name, rule, "output")
    tmr_files = tmr_get_rtl_filenames(target_name)
    tmr_files = [os.path.join(destdir, fname) for fname in tmr_files]
    return tmr_files


def tmr_check(target_name, test_name, rule):
    """Checks that all expected files from triplication have been produced, in order
    to ensure they can be safely passed to the next stages of the flow.
    """
    tmr_files = tmr_get_output_files(target_name, test_name, rule)
    for tmr_file in tmr_files:
        if not os.path.isfile(tmr_file):
            return tmr_file
    return 0

def tmr_clean(target_name, test_name, rule):
    target = core.get_target(target_name)
    destdir = os.path.join(target["dir"], "implementation", target_name, rule)
    if os.path.exists(destdir) and os.path.isdir(destdir):
        shutil.rmtree(destdir)

def impl_get_libs(target_name):
    """Gathers library information from a target"""
    target = core.get_target(target_name)
    impl_def = core.get_selected_flow("impl")

    tpl_dict = {}
    tpl_dict["TMAKE_LIB_PHYSICAL"] = ""
    for corner, _ in impl_def["corners"]:
        tpl_dict["TMAKE_LIB_LIBERTY_FILES_%s" % corner] = ""
        tpl_dict["TMAKE_LIB_SI_FILES_%s" % corner] = ""

    for lib_name in target["libs"]:
        lib = core.get_lib(lib_name)
        tpl_dict["TMAKE_LIB_PHYSICAL"] += lib["layout_info"] + " "

        if not lib["lib_files"]:
            continue

        for corner, _ in impl_def["corners"]:
            lib_file = lib["lib_files"][corner]
            tpl_dict["TMAKE_LIB_LIBERTY_FILES_%s" % corner] += lib_file + " "

            try:
                si_file = lib["si_files"][corner]
                tpl_dict["TMAKE_LIB_SI_FILES_%s" % corner] += si_file + " "
            except KeyError: # SI files are optional, we can safely pass
                pass

    return tpl_dict

def impl_run(target_name, test_name, rule, force):
    """Execution method for (untriplicated) implementation"""
    target = core.get_target(target_name)
    tpl_dict = global_tpl_dict(rule)
    impl_def = core.get_selected_flow("impl")

    src_files = []
    tpl_dict["TMAKE_TOP"] = target["top"]
    tpl_dict["TMAKE_INCLUDE_DIRS"] = " ".join(target["rtl_incdirs"])
    tpl_dict["TMAKE_DESIGN_VERILOG_FILES"] = " ".join(target["rtl_files"])
    src_files.extend(target["rtl_files"])

    lib_dict = impl_get_libs(target_name)
    tpl_dict["TMAKE_LIB_PHYSICAL"] = lib_dict["TMAKE_LIB_PHYSICAL"]
    for corner, _ in impl_def["corners"]:
        tpl_dict["TMAKE_LIB_LIBERTY_FILES_%s" % corner] = lib_dict["TMAKE_LIB_LIBERTY_FILES_%s" % corner]
        tpl_dict["TMAKE_LIB_SI_FILES_%s" % corner] = lib_dict["TMAKE_LIB_SI_FILES_%s" % corner]

    for opt_name, opt_val in impl_def["options_selected"].items():
        tpl_dict["TMAKE_FLOW_OPT_%s" % opt_name] = opt_val

    configdir = os.path.join(target["dir"], "config", target_name, rule)
    destdir = os.path.join(target["dir"], "implementation", target_name, rule)

    src_files.extend(file_utils.files_from_folder(configdir))
    if force or run_required(target_name, test_name, rule, src_files, impl_check, impl_get_output_files):
        copy_and_template(configdir, destdir, tpl_dict)
        execute_flow_stage(destdir, "impl")
    else:
        logging.info("Output files are up-to-date, not executing impl.")

def impl_get_output_files(target_name, test_name, rule):
    target = core.get_target(target_name)
    destdir = os.path.join(target["dir"], "implementation", target_name, rule, "output")
    if "tmr" in rule:
        output_basename = target["top"] + "TMR"
    else:
        output_basename = target["top"]

    impl_files = ["%s.v" % output_basename, "%s.sdf" % output_basename]
    impl_files = [os.path.join(destdir, fname) for fname in impl_files]
    return impl_files

def impl_check(target_name, test_name, rule):
    """Checks that all expected files from implementation have been produced, in order
    to ensure they can be safely passed to the next stages of the flow.
    """
    impl_files = impl_get_output_files(target_name, test_name, rule)
    for impl_file in impl_files:
        if not os.path.isfile(impl_file):
            return impl_file
    return 0

def impl_clean(target_name, test_name, rule):
    target = core.get_target(target_name)
    destdir = os.path.join(target["dir"], "implementation", target_name, rule)
    if os.path.exists(destdir) and os.path.isdir(destdir):
        shutil.rmtree(destdir)

def impl_vrf_run(target_name, test_name, rule, force):
    """Execution method for post-implementation netlist verification"""
    target = core.get_target(target_name)
    test = core.get_test(test_name, target_name)

    tpl_dict = vrf_generic_tpl_dict(target_name, test_name, rule)
    tpl_dict["TMAKE_INCLUDE_DIRS"] = " ".join(test["vrf_incdirs"])

    if "tmr" in rule:
        impl_target = "tmr-impl"
        output_basename = target["top"] + "TMR"
    else:
        impl_target = "impl"
        output_basename = target["top"]

    impl_dir = os.path.join(target["dir"], "implementation", target_name, impl_target, "output")
    tpl_dict["TMAKE_DESIGN_VERILOG_FILES"] = os.path.join(impl_dir, "%s.v" % output_basename)
    tpl_dict["TMAKE_SIM_FILES"] += " " + os.path.join(impl_dir, "%s.sdf" % output_basename)

    tpl_dict["TMAKE_LIB_VERILOG_FILES"] = ""
    for lib in target["libs"]:
        tpl_dict["TMAKE_LIB_VERILOG_FILES"] += " ".join(core.get_lib(lib)["v_files"]) + " "
        tpl_dict["TMAKE_INCLUDE_DIRS"] += " " + " ".join(core.get_lib(lib)["v_incdirs"])

    for lib in test["vrf_libs"]:
        tpl_dict["TMAKE_LIB_VERILOG_FILES"] += " ".join(core.get_lib(lib)["v_files"]) + " "
        tpl_dict["TMAKE_INCLUDE_DIRS"] += " " + " ".join(core.get_lib(lib)["v_incdirs"])

    configdir = os.path.join(target["dir"], "config", target_name, rule, test_name)
    destdir = os.path.join(vrf_basedir(target), vrf_target_dir(target_name), rule, test_name)
    copy_and_template(configdir, destdir, tpl_dict)
    execute_flow_stage(destdir, "vrf")

def tmr_impl_run(target_name, test_name, rule, force):
    """Execution method for (triplicated) implementation"""
    target = core.get_target(target_name)
    tpl_dict = global_tpl_dict(rule)
    impl_def = core.get_selected_flow("impl")

    src_files = []
    tpl_dict["TMAKE_TOP"] = target["top"] + "TMR"
    # assume TMR has taken care of all includes, so RTL include dirs are not required anymore
    tpl_dict["TMAKE_INCLUDE_DIRS"] = ""
    tmr_out_dir = os.path.join(target["dir"], "implementation", target_name, "tmr", "output")
    tmr_rtl_files = tmr_get_rtl_filenames(target_name)
    tmr_rtl_files = [os.path.join(tmr_out_dir, fname) for fname in tmr_rtl_files]
    tpl_dict["TMAKE_DESIGN_VERILOG_FILES"] = " ".join(tmr_rtl_files)
    src_files.extend(tmr_rtl_files)

    lib_dict = impl_get_libs(target_name)
    tpl_dict["TMAKE_LIB_PHYSICAL"] = lib_dict["TMAKE_LIB_PHYSICAL"]
    for corner, _ in impl_def["corners"]:
        tpl_dict["TMAKE_LIB_LIBERTY_FILES_%s" % corner] = lib_dict["TMAKE_LIB_LIBERTY_FILES_%s" % corner]
        tpl_dict["TMAKE_LIB_SI_FILES_%s" % corner] = lib_dict["TMAKE_LIB_SI_FILES_%s" % corner]

    for opt_name, opt_val in impl_def["options_selected"].items():
        tpl_dict["TMAKE_FLOW_OPT_%s" % opt_name] = opt_val

    configdir = os.path.join(target["dir"], "config", target_name, rule)
    destdir = os.path.join(target["dir"], "implementation", target_name, rule)

    src_files.extend(file_utils.files_from_folder(configdir))


    if force or run_required(target_name, test_name, rule, src_files, impl_check, impl_get_output_files):
        copy_and_template(configdir, destdir, tpl_dict)
        execute_flow_stage(destdir, "impl")
    else:
        logging.info("Output files are up-to-date, not executing tmr-impl.")

def dummy_check(target_name, test_name, rule):
    """Dummy check method which always succeeds. Can be used for all rules
    that don't need to check the creation of output files.
    """
    return 0

def _resolve_deps(target, rule):
    """Resolve dependencies for a top-level rule.

    When executed in order, should guarantee that all required
    files are up to date before next step is executed.

    Returns list of (target, rule)-tuples to be executed in order.
    """
    resolved = []
    resolved.append((target, rule))

    # this loop could be extended for more complex target handling
    current = rule
    while rules[current]["dep_rule"]:
        current = rules[current]["dep_rule"]
        resolved.append((target, current))
    return reversed(resolved)

def copy_and_template(srcdir, destdir, tpl_dict):
    """Copy directory tree while evaluating templates according to the following rules:
        - required directories are created
        - non-template files are symlinked to the source directory
        - template-files are evaluated and placed in the destination directory
    """
    if not os.path.exists(destdir):
        os.makedirs(destdir)

    for current_dir_src, subdirs, files in os.walk(srcdir):
        current_dir_dest = os.path.join(destdir, os.path.relpath(current_dir_src, srcdir))
        for subdir in subdirs:
            subdir_dest = os.path.join(current_dir_dest, subdir)
            if not os.path.exists(subdir_dest):
                os.makedirs(subdir_dest)
        for subfile in files:
            subfile_src = os.path.join(current_dir_src, subfile)
            basename, ext = os.path.splitext(subfile)
            if ext == ".tpl":
                subfile_dest = os.path.join(current_dir_dest, basename)
                shutil.copy2(subfile_src, subfile_dest)
                with open(subfile_src, "r") as tpl_in_file, open(subfile_dest, "w") as tpl_out_file:
                    template = string.Template(tpl_in_file.read())
                    tpl_out_file.write(template.safe_substitute(tpl_dict))
            else:
                subfile_dest = os.path.join(current_dir_dest, subfile)
                if not os.path.exists(subfile_dest):
                    os.symlink(subfile_src, subfile_dest)

def copy_flow_tree(target, test, rule):
    """Copies files for the current stage from the flow definition to a new config directory.

    Checks if files are already in place and tries to also warns in case the flow directory is more recent.
    """
    stage = rule.split("-")[-1]
    srcdir = os.path.join(core.get_selected_flow(stage)["dir"], stage)
    destdir = os.path.join(core.get_target(target)["dir"], "config", target, rule, test)
    if os.path.exists(destdir):
        logging.debug("Config directory already exists, not copying data from flow directory")
        logging.debug("Checking if flow provides newer data:")
        if update_required(file_utils.files_from_folder(srcdir), file_utils.files_from_folder(destdir)):
            logging.warning("Flow directory appears to have more recent content, consider upgrading:")
            logging.warning("  e.g. kdiff3 %s %s", srcdir, destdir)
    else:
        logging.info("Initially populating config directory from flow directory")
        shutil.copytree(srcdir, destdir)

def execute_flow_stage(basedir, stage):
    """Executes the specified flow stage entry point inside the correct directory"""
    backup_dir = os.getcwd()
    run_cmd = core.get_selected_flow(stage)["run_cmd"]
    run_dir = os.path.join(basedir, os.path.dirname(run_cmd))
    run_executable = os.path.basename(run_cmd)
    os.chdir(run_dir)
    retval = os.system("./" + run_executable)
    os.chdir(backup_dir)
    if retval:
        raise exceptions.TmakeRuntimeError("Non-zero return code while exeucting %s." % os.path.join(run_dir, run_cmd))

def check_available_rules():
    global rules
    rules = {
        "vrf": {
            "dep_flows": ["vrf"],
            "dep_rule": "",
            "run": vrf_run,
            "check_post": dummy_check,
            "clean": vrf_clean,
            "available": True
        },
        "impl": {
            "dep_flows": ["impl"],
            "dep_rule": "",
            "run": impl_run,
            "check_post": impl_check,
            "clean": impl_clean,
            "available": True
        },
        "impl-vrf": {
            "dep_flows": ["impl", "vrf"],
            "dep_rule": "impl",
            "run": impl_vrf_run,
            "check_post": dummy_check,
            "clean": vrf_clean,
            "available": True
        },
        "tmr": {
            "dep_flows": ["tmr"],
            "dep_rule": "",
            "run": tmr_run,
            "check_post": tmr_check,
            "clean": tmr_clean,
            "available": True
        },
        "tmr-vrf": {
            "dep_flows": ["tmr", "vrf"],
            "dep_rule": "tmr",
            "run": tmr_vrf_run,
            "check_post": dummy_check,
            "clean": vrf_clean,
            "available": True
        },
        "tmr-impl": {
            "dep_flows": ["tmr", "impl"],
            "dep_rule": "tmr",
            "run": tmr_impl_run,
            "check_post": impl_check,
            "clean": impl_clean,
            "available": True
        },
        "tmr-impl-vrf": {
            "dep_flows": ["tmr", "impl", "vrf"],
            "dep_rule": "tmr-impl",
            "run": impl_vrf_run,
            "check_post": dummy_check,
            "clean": vrf_clean,
            "available": True
        }
    }

    tmr_selected = bool(core.get_selected_flow("tmr"))
    impl_selected = bool(core.get_selected_flow("impl"))
    vrf_selected = bool(core.get_selected_flow("vrf"))
    selected = {"tmr": tmr_selected, "impl": impl_selected, "vrf": vrf_selected}

    for rule in rules:
        for dep_flow in rules[rule]["dep_flows"]:
            if not selected[dep_flow]:
                rules[rule]["available"] = False

def run(target, rule, test, force, clean, populate, global_args):
    """Runs a specified target-rule(-test) combination.

    This process includes:
        - argument validation
        - dependency resolution
        - running all dependencies
        - running the target-rule
    """
    # store global arguments
    global global_opts
    global_opts = global_args

    if rule not in dict(filter(lambda ruledict: ruledict[1]["available"], rules.items())):
        raise exceptions.TmakeRuntimeError("No such rule: %s. Was a corresponding flow selected (with use())?" % rule)
    if "vrf" in rule and global_args["simulator"] is not None:
        if global_args["simulator"] not in [sim[0] for sim in core.get_selected_flow("vrf")["simulators"]]:
            raise exceptions.TmakeRuntimeError("Simulator %s not defined in verification target." % global_args["simulator"])
    if test is None and "vrf" in rule:
        test_names = core.get_test_names_for_target(target)
        if not test_names:
            raise exceptions.TmakeRuntimeError("No tests available for target %s" % target)
        if len(test_names) == 1:
            test = test_names[0]
            logging.info("Autoselecting test %s for execution", test)
        else:
            core.log_tests_for_target(target)
            raise exceptions.TmakeRuntimeError("More than one test available, please select one test (--test)")
    if "vrf" in rule:
        try:
            core.get_test(test, target)
        except KeyError:
            raise exceptions.TmakeRuntimeError("Test %s does not belong to target %s" % (test, target))

    if clean:
        logging.info("Cleaning up %s-%s", target, rule)
        rules[rule]["clean"](target, test, rule)
        return

    # resolve dependencies, run all required rules
    targets_rules_resolved = _resolve_deps(target, rule)
    final_target_rule = (target, rule)
    for target, rule in targets_rules_resolved:
        logging.info("Evaluating rule %s-%s", target, rule)

        if "vrf" in rule:
            copy_flow_tree(target, test, rule)
        else:
            copy_flow_tree(target, "", rule)
        if populate:
            continue

        force_stage = force and ((target, rule) == final_target_rule)
        if force:
            logging.info("Forcing execution of %s-%s", target, rule)
        errors = rules[rule]["run"](target, test, rule, force_stage)
        if errors:
            raise exceptions.TmakeRuntimeError("Executing %s-%s resulted in an error." % (target, rule))

        errors = rules[rule]["check_post"](target, test, rule)
        if errors:
            raise exceptions.TmakeRuntimeError("Executing %s-%s did not produce all required files. Missing %s" % (target, rule, errors))

def log_rules():
    logging.info("Available rules:")
    for rule in dict(filter(lambda ruledict: ruledict[1]["available"], rules.items())):
        logging.info("- %s", rule)
