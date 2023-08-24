#!/usr/bin/env python3

"""Verification run script template"""

import logging
import os
import glob
import sys
import shutil
import xml.etree.ElementTree as ET

# pylint: disable=line-too-long, unspecified-encoding, invalid-name, consider-using-f-string
# pylint: disable=too-many-branches, too-many-statements, W0122, W0621, R0914, C0206, W0612, W0703, R0801


def cadence_pre_run_function():
    """create an empty cds.lib file"""
    with open("cds.lib", "a") as _:
        pass


SIMULATOR_OPTIONS = {
    "ius": {
        "executable": "irun",
        "default_opts": "-sv -cdslib cds.lib -l sim.log",
        "def_timescale": "-timescale 1ps/1ps",
        "incdir": "-incdir ",
        "libfile": "-v ",
        "define": "-define ",
        "gui": "-gui -access +rwc",
        "nogui": "",
        "pre_run_function": cadence_pre_run_function,
        "cap_frameworks": ["uvm", "cocotb"],
        "uvm_opts": "-uvm",
        "uvm_testname": "+UVM_TESTNAME=%s",
        "delay_opts": {"typ": "-typdelays", "min": "-mindelays", "max": "-maxdelays"},
    },
    "xcelium": {
        "executable": "xrun",
        "default_opts": "-sv -cdslib cds.lib -l sim.log",
        "def_timescale": "-timescale 1ps/1ps",
        "incdir": "-incdir ",
        "libfile": "-v ",
        "define": "-define ",
        "gui": "-gui -access +rwc",
        "nogui": "",
        "pre_run_function": cadence_pre_run_function,
        "cap_frameworks": ["uvm", "cocotb"],
        "uvm_opts": "-uvm",
        "uvm_testname": "+UVM_TESTNAME=%s",
        "delay_opts": {"typ": "-typdelays", "min": "-mindelays", "max": "-maxdelays"},
    },
    "icarus": {
        "executable": "iverilog",
        "default_opts": "",
        "def_timescale": "",
        "incdir": "-I",
        "libfile": "",
        "define": "-D",
        "gui": "-D VCD",
        "nogui": "",
        "pre_run_function": None,
        "cap_frameworks": ["cocotb"],
        "uvm_opts": "",
        "uvm_testname": "",
        "delay_opts": {"typ": "-T typ", "min": "-T min", "max": "-T max"},
    },
    "vcs": {
        "executable": "vcs",
        "default_opts": "-sverilog -full64 -l sim.log",
        "def_timescale": "-timescale=1ps/1ps",
        "incdir": "+incdir+",
        "libfile": "-v ",
        "define": "+define+",
        "gui": "-kdb -debug_access+all",
        "nogui": "-R",
        "pre_run_function": None,
        "cap_frameworks": ["uvm", "cocotb"],
        "uvm_opts": "-ntb_opts uvm-1.1",
        "uvm_testname": "+UVM_TESTNAME=%s",
        "delay_opts": {"typ": "+typdelays", "min": "+mindelays", "max": "+maxdelays"},
    },
    "questa": {
        "executable": "qverilog",
        "default_opts": "-sv -64 -l sim.log",
        "def_timescale": "-timescale=1ps/1ps",
        "incdir": "+incdir+",
        "libfile": "-v ",
        "define": "+define+",
        "gui": "-gui",
        "nogui": "",
        "pre_run_function": None,
        "cap_frameworks": ["uvm", "cocotb"],
        "uvm_opts": "",
        "uvm_testname": "-R +UVM_TESTNAME=%s -",
        "delay_opts": {"typ": "+typdelays", "min": "+mindelays", "max": "+maxdelays"},
    },
}

#### Generate pixel hits and inject to matrix

with open("scripts/pixel_hit_generator.py") as open_file:
    exec(open_file.read())

with open("scripts/pixel_hit_matrix_injection.py") as open_file:
    exec(open_file.read())

####


def main():
    """All values below are replaced by tmake during template evaluation"""

    TMAKE_TOP = "$TMAKE_TOP"
    TMAKE_INCLUDE_DIRS = "$TMAKE_INCLUDE_DIRS".rstrip().split()
    TMAKE_DESIGN_VERILOG_FILES = "$TMAKE_DESIGN_VERILOG_FILES".rstrip().split()
    TMAKE_INTERACTIVE = "$TMAKE_INTERACTIVE"
    TMAKE_SIM_TOP = "$TMAKE_SIM_TOP"
    TMAKE_SIM_FILES = "$TMAKE_SIM_FILES".rstrip().split()
    TMAKE_LIB_VERILOG_FILES = "$TMAKE_LIB_VERILOG_FILES".rstrip().split()
    TMAKE_SIM_SIMULATOR = "$TMAKE_SIM_SIMULATOR"
    TMAKE_SIM_OPTIONS = "$TMAKE_SIM_OPTIONS"
    TMAKE_RUN_OPTIONS = "$TMAKE_RUN_OPTIONS"
    TMAKE_SIM_DEFINES = "$TMAKE_SIM_DEFINES".rstrip().split()
    TMAKE_SIM_DELAY_CORNER = "$TMAKE_SIM_DELAY_CORNER"
    TMAKE_SIM_FRAMEWORK = "$TMAKE_SIM_FRAMEWORK"
    TMAKE_SIM_FRAMEWORK_TOP = "$TMAKE_SIM_FRAMEWORK_TOP"

    # basic data validation
    if not TMAKE_DESIGN_VERILOG_FILES:
        raise ValueError("TMAKE_DESIGN_VERILOG_FILES is empty")

    if not TMAKE_SIM_FILES:
        raise ValueError("TMAKE_SIM_FILES is empty")

    if TMAKE_INTERACTIVE not in ("0", "1"):
        raise ValueError(
            "Unsupported GUI option (TMAKE_INTERACTIVE=%s)" % TMAKE_INTERACTIVE
        )
    gui = int(TMAKE_INTERACTIVE)

    if TMAKE_SIM_SIMULATOR not in SIMULATOR_OPTIONS:
        raise ValueError(
            "Unsupported simulator (TMAKE_SIM_SIMULATOR=%s)" % TMAKE_SIM_SIMULATOR
        )
    simulator = SIMULATOR_OPTIONS[TMAKE_SIM_SIMULATOR]

    if TMAKE_SIM_FRAMEWORK not in ("", "cocotb", "uvm"):
        raise ValueError(
            "Unsupported simulation framework (TMAKE_SIM_FRAMEWORK=%s)"
            % TMAKE_SIM_FRAMEWORK
        )

    if TMAKE_SIM_FRAMEWORK in ("cocotb", "uvm") and not TMAKE_SIM_FRAMEWORK_TOP:
        raise ValueError(
            "TMAKE_SIM_FRAMEWORK_TOP must be specified when using '%s' framework."
            % TMAKE_SIM_FRAMEWORK
        )

    if TMAKE_SIM_FRAMEWORK == "cocotb" and not TMAKE_SIM_TOP:
        raise ValueError("TMAKE_SIM_TOP must not be empty for cocotb tests.")

    if TMAKE_SIM_FRAMEWORK and TMAKE_SIM_FRAMEWORK not in simulator["cap_frameworks"]:
        raise ValueError(
            "Simulator '%s' does not support verification framework '%s'."
            % (TMAKE_SIM_SIMULATOR, TMAKE_SIM_FRAMEWORK)
        )

    executable = simulator["executable"]
    if shutil.which(executable) is None:
        info = "\nDetected on the system:\n"
        for sim in SIMULATOR_OPTIONS:
            info += "  %s : %s\n" % (
                sim,
                shutil.which(SIMULATOR_OPTIONS[sim]["executable"]),
            )
        raise ValueError(
            "Executable for '%s' simulator (cmd: '%s') not found."
            % (TMAKE_SIM_SIMULATOR, executable)
            + info
        )

    simulator_options = [TMAKE_SIM_OPTIONS]
    simulator_options.append(simulator["default_opts"])
    if TMAKE_SIM_FRAMEWORK != "cocotb":
        simulator_options.append(simulator["def_timescale"])

    simulator_options.append(TMAKE_RUN_OPTIONS)
    simulator_options.append(simulator["delay_opts"][TMAKE_SIM_DELAY_CORNER])
    simulator_options.extend(
        [simulator["incdir"] + incdir for incdir in TMAKE_INCLUDE_DIRS]
    )
    simulator_options.extend(
        [simulator["define"] + define for define in TMAKE_SIM_DEFINES]
    )
    simulator_options.extend(
        [simulator["libfile"] + libfile for libfile in TMAKE_LIB_VERILOG_FILES]
    )

    if simulator["pre_run_function"] is not None:
        simulator["pre_run_function"]()

    if gui:
        simulator_options.append(simulator["gui"])
    else:
        simulator_options.append(simulator["nogui"])

    vrf_py_dirs = []
    vrf_v_files = []
    for vrf_file in TMAKE_SIM_FILES:
        _, ext = os.path.splitext(vrf_file)
        if ext == ".sdf":
            target_name = os.path.basename(vrf_file)
            if os.path.exists(target_name):
                os.unlink(target_name)
            os.symlink(vrf_file, target_name)
        elif ext == ".py":
            vrf_py_dirs.append(os.path.dirname(vrf_file))
        else:
            if vrf_file not in TMAKE_DESIGN_VERILOG_FILES:
                vrf_v_files.append(vrf_file)

    retval = 0
    if TMAKE_SIM_FRAMEWORK == "cocotb":
        with open("Makefile", "w") as makefile:
            makefile.write("# Auto generated Makefile.\n")
            makefile.write("# Do not edit it by hand.\n\n")
            makefile.write("PYTHONPATH:=$(PYTHONPATH):%s\n" % ":".join(vrf_py_dirs))
            makefile.write("TOPLEVEL_LANG = verilog\n")
            makefile.write("SIM = %s\n" % TMAKE_SIM_SIMULATOR)
            makefile.write("TOPLEVEL = %s\n" % TMAKE_SIM_TOP)
            makefile.write("MODULE = %s\n" % TMAKE_SIM_FRAMEWORK_TOP)
            makefile.write("COMPILE_ARGS = %s\n" % " ".join(simulator_options))
            makefile.write("RTL_SOURCES = %s\n" % " ".join(TMAKE_DESIGN_VERILOG_FILES))
            makefile.write("RTL_INCLUDE_DIRS = %s\n" % " ".join(TMAKE_INCLUDE_DIRS))
            makefile.write("VRF_SOURCES = %s\n" % " ".join(vrf_v_files))
            makefile.write("VERILOG_SOURCES = $(RTL_SOURCES) $(VRF_SOURCES)\n")
            makefile.write("COCOTB_HDL_TIMEUNIT = 1ns\n")
            makefile.write("COCOTB_HDL_TIMEPRECISION = 1fs\n")
            makefile.write("export RTL_SOURCES\n")
            makefile.write("export RTL_INCLUDE_DIRS\n")
            makefile.write("export PYTHONPATH\n")
            for define in TMAKE_SIM_DEFINES:
                makefile.write("export %s\n" % define)
            makefile.write("include $(shell cocotb-config --makefiles)/Makefile.sim\n")
        if os.path.isfile("results.xml"):
            os.remove("results.xml")
        retval = os.system("make")
        retval = retval >> 8
        if os.path.isfile("results.xml"):
            results = ET.parse("results.xml")
            for testcase in results.getroot().iter("testcase"):
                for tag in testcase:
                    if tag.tag.lower() == "failure":
                        logging.error("Test '%s' failed!", testcase.attrib["classname"])
                        retval = 2
        else:
            logging.error("File `results.xml` does not exist.")
            retval = 1
    elif TMAKE_SIM_FRAMEWORK == "uvm":
        simulator_options.extend(TMAKE_DESIGN_VERILOG_FILES)
        simulator_options.extend(vrf_v_files)
        simulator_options.append(simulator["uvm_opts"])
        simulator_options.append(simulator["uvm_testname"] % TMAKE_SIM_FRAMEWORK_TOP)
        cmd = simulator["executable"] + " " + (" ".join(simulator_options))
        retval = os.system(cmd)
        retval = retval >> 8
        if not retval:
            if not os.path.isfile("sim.log"):
                logging.error(
                    "Test failed as the output log file (sim.log) does not exist!"
                )
                retval = 1
            else:
                ERROR_LEVELS = ("UVM_FATAL : ", "UVM_ERROR : ")
                with open("sim.log") as file:
                    for line in file.readlines():
                        if any(error_level in line for error_level in ERROR_LEVELS):
                            messages = int(line.split(":")[1])
                            if messages:
                                retval = 2
                                logging.error(
                                    "Test failed because of '%s'!", line.strip()
                                )
    else:
        simulator_options.extend(TMAKE_DESIGN_VERILOG_FILES)
        simulator_options.extend(vrf_v_files)
        cmd = simulator["executable"] + " " + (" ".join(simulator_options))
        retval = os.system(cmd)
        retval = retval >> 8
        if TMAKE_SIM_SIMULATOR == "icarus" and retval == 0:
            retval = os.system("./a.out")
            retval = retval >> 8

    if gui and TMAKE_SIM_SIMULATOR == "icarus" and retval == 0:
        vcd_files = list(glob.glob("**.vcd"))
        if vcd_files:
            # shuld we select the file which was modified last?
            os.system("gtkwave %s" % vcd_files[0])

    if gui and TMAKE_SIM_SIMULATOR == "vcs" and retval == 0:
        os.system("./simv* -gui=sx")

    sys.exit(retval)


if __name__ == "__main__":
    logging.basicConfig(
        level=logging.INFO, format="[runsim] %(levelname)s\t %(message)s"
    )
    try:
        main()
        sys.exit(0)
    except Exception as e:
        for line in str(e).split("\n"):
            logging.error(line)
        sys.exit(1)
