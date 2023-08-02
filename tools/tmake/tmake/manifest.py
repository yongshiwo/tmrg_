"""Manifest rule definitions

This module contains the design specification functions that are exposed to the manifest. The
methods defined here already perform basic type checking, as the input arguments are
user-specified.
Errors raise a ManifestError together with a meaningful error description. The stacktrace at this
point should still be short enough to comprehend where in the manifest errors originate from.
"""

import logging
import functools

from . import loader
from . import core
from .exceptions import TmakeIncludeError, TmakeManifestError

def _check_type(x, x_type, x_name):
    if not isinstance(x, x_type):
        raise TmakeManifestError("%s must be %s." % (x_name, x_type.__name__))

def load(path):
    loader.load(path)

def flow(
        name="", desc="",
        rules=None, corners=None, simulators=None, simulation_frameworks=None,
        work_dir="work", output_dir="out", run_cmd="run",
        options=None):
    """Flow definition rule"""
    # remove default None for empty list initializers
    rules = rules or []
    corners = corners or []
    simulators = simulators or []
    simulation_frameworks = simulation_frameworks or []
    options = options or {}
    arg_dict = locals()

    arg_types = [(name, str, "Flow name"), (desc, str, "Flow description"),
                 (rules, list, "Flow rule spec"), (corners, list, "Flow corner spec"),
                 (simulators, list, "Simulator spec"), (simulation_frameworks, list, "Simulation framework spec"),
                 (work_dir, str, "Flow work directory"), (output_dir, str, "Flow output directory"),
                 (run_cmd, str, "Flow run command"), (options, dict, "Flow option spec")]
    for arg in arg_types:
        _check_type(*arg)

    core.register_flow(arg_dict)

def use(name="", options=None):
    """Flow selection rule"""
    options = options or {}
    arg_dict = locals()
    
    arg_types = [(name, str, "Flow name selector"), (options, dict, "Flow option selector")]
    for arg in arg_types:
        _check_type(*arg)

    core.register_use(arg_dict)

def lib(name="", desc="",
        v_files=None, v_files_tmr=None, v_incdirs=None, lib_files=None, layout_info="", si_files=None):
    """Library definition rule"""
    v_files = v_files or []
    v_files_tmr = v_files_tmr or []
    v_incdirs = v_incdirs or []
    lib_files = lib_files or {}
    si_files = si_files or {}
    arg_dict = locals()

    arg_types = [(name, str, "Library name"), (desc, str, "Library description"),
                 (v_files, list, "Library verilog filenames"), (v_files_tmr, list, "Simplified library verilog filenames"),
                 (v_incdirs, list, "Library verilog include directories"),
                 (lib_files, dict, "Library libfile spec"), (layout_info, str, "Library layout information"),
                 (si_files, dict, "Library cdb SI information")]
    for arg in arg_types:
        _check_type(*arg)
        
    core.register_lib(arg_dict)

def target(
        name="", desc="",
        includes=None,
        top="",
        rtl_files=None, rtl_incdirs=None,
        libs=None,
        skip_on_include_errors=False):
    """Target definition rule"""
    includes = includes or {}
    if isinstance(includes, list):  # support for list-style include definitions
        includes = {include: "rtl" for include in includes}
    rtl_files = rtl_files or []
    rtl_incdirs = rtl_incdirs or []
    libs = libs or []
    arg_dict = locals()

    arg_types = [(name, str, "Target name"), (desc, str, "Target description"),
                 (includes, dict, "Target includes"),
                 (top, str, "Target top level"), (rtl_files, list, "Target RTL files"),
                 (rtl_incdirs, list, "Target RTL include directories"), (libs, list, "Target libraries"),
                 (skip_on_include_errors, bool, "Skip target registration if there are include errors")]
    for arg in arg_types:
        _check_type(*arg)

    try:
        core.register_target(arg_dict)
    except TmakeIncludeError as e:
        if skip_on_include_errors:
            logging.warning("Cannot register target %s", name)
            logging.warning("  %s: %s", e.__class__.__name__, str(e))
        else:
            raise e

def env(name="", desc="", 
        includes=None,
        target="", vrf_top="",
        vrf_files=None, vrf_incdirs=None, vrf_libs=None,
        vrf_options=None, vrf_defines=None,
        vrf_framework="", vrf_framework_top="",
        default_sim="",
        _is_test=False
        ):
    """Environment definition rule
    
    Note: _is_test is not part of the public API and only used by the test() rule.
    """
    includes = includes or []
    vrf_files = vrf_files or []
    vrf_incdirs = vrf_incdirs or []
    vrf_libs = vrf_libs or []
    vrf_options = vrf_options or {}
    vrf_defines = vrf_defines or []
    arg_dict = locals()

    arg_types = [(name, str, "Environment name"), (desc, str, "Environment description"),
                 (includes, list, "Environment includes"), (target, str, "Environment target"),
                 (vrf_top, str, "Verification top level entitiy"),
                 (vrf_files, list, "Verification files"),
                 (vrf_incdirs, list, "Verification include directories"),
                 (vrf_libs, list, "Verification libs"),
                 (vrf_options, dict, "Verification options"),
                 (vrf_defines, list, "Verification defines"),
                 (vrf_framework, str, "Verification framework"),
                 (vrf_framework_top, str, "Verification framework top module"),
                 (default_sim, str, "Default simulator"),
                 (_is_test, bool, "Test specifier")]
    for arg in arg_types:
        _check_type(*arg)

    core.register_env(arg_dict)

"""Test definition rule - simply defines an environment with is_test=True."""
test = functools.partial(env, _is_test=True)

