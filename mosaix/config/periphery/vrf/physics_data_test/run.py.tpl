#!/usr/bin/env python3

"""Verification run script template"""

import logging
import os
import glob
import sys
import shutil
import xml.etree.ElementTree as ET


######################### BEGIN of pixel hits generation #########################

import random
import math
from string import Template
import numpy as np


# pylint: disable=line-too-long, unspecified-encoding, invalid-name, consider-using-f-string
# pylint: disable=consider-using-with, too-many-branches, too-many-statements, W0621, R0914, C0206, W0612, W0703

#### Settings
# cSTROBE_RATEs=[ int( 10e5), int( 5e5), int( 3.3e5), int( 2e5), int( 1e5)] # in s
STROBE_RATE = 5e5  # strobe frequency (Hz), equivalent to 2 us integration period
STROBE_LENGTH = 1.0 / STROBE_RATE  # in s
NSTROBES = 50

MODE_OF_OPERATION = (
    0  # Chose between mode of operation 0 = "Frame_crop" or 1 = "Frame_drop"
)

#### Parameters of LHC:

## Beam parameters
CINTERACTION_RATE = 100e3  # 100 kHz
CTOTAL_BUNCHES = 3564
CINTERACTING_BUNCHES = 1088
CBUNCH_DISTANCE = 50e-9  # 50ns

# Simplified physics model (only for L0 @ 18mm as this is most challenging)
# derived from numbers in:
# https://indico.cern.ch/event/1239383/contributions/5281416/attachments/2597686/4484654/hitDensityRLoad.pdf
#   0     1   2     3   4   5    6    7    8    9   10  11   12  13
# distance from the center of the layer in the beam dimensions

cParticleDensityPbPbCent = [
    112,
    102,
    82,
    66,
    54,
    45,
    39,
    35,
    31,
    28,
    26,
    24,
    22,
    20.0,
]  # /cm^2, 0-1% centrality
cParticleDensityQED = [
    14,
    13.5,
    12,
    10.5,
    9,
    8,
    7.1,
    6.6,
    6.1,
    5.7,
    5.4,
    5,
    4.7,
    4,
]  # /cm^2, for 10 us integration time @ 50 kHz average interaction rage
# 0-1, 5-10, 10-15, 15-20, 20-25, 25-30, 30-35, 35-40, 40-45, 45-50,
# 50-55, 55-60, 60-65, 65-70, 70-75, 75-80, 80-85, 85-90, 90-95, 95-100
cParticleDensityPbPbMid = [
    112,
    83,
    68,
    57,
    47,
    39,
    31,
    25,
    20,
    15,
    12,
    9,
    7,
    5,
    3,
    2,
    1.5,
    0.8,
    0.5,
    0.1,
]  # /cm^2
cParticleDensityPbPbMidRelative = [
    h / cParticleDensityPbPbMid[0] for h in cParticleDensityPbPbMid
]  #  event multiplicity of the centrality classes relative to 0-1% (most central)


def bunch_interaction_probability_calc(
    interaction_rate: float,
    interacting_bunches: int,
    total_bunches: int,
    bunch_distance: float,
):
    """Calculating the probability to have an interaction inside a bunch
    Assuming a flat probability derived from an average interaction rate"""
    nominal_bunch_distance = 25e-9
    bunch_rate = 1.0 / bunch_distance
    bunch_fraction = (
        float(interacting_bunches)
        / float(total_bunches)
        * bunch_distance
        / nominal_bunch_distance
    )
    return interaction_rate / (bunch_rate * bunch_fraction)


def strobe_interaction_probability(
    strobe_length: float, bunch_distance: float, bunch_interaction_probability: float
):
    """Probability to an interaciton inside a strobe
    Assuming all bunches in a strobe to be populated"""
    nstrobe_interaction_probability = (
        strobe_length / bunch_distance * bunch_interaction_probability
    )
    return nstrobe_interaction_probability


#### Parameters of MOSAIX

REGIONS_STUDIED = 3
CPOWER_UNIT_LENGTH_Z = 3.531e-3 + (0.24e-3 / 6)
X_LENGTH = 3.531e-3 / REGIONS_STUDIED
Y_LENGTH = 9.782e-3 - 0.18e-3 - 0.52e-3
CREGIONS_AREA = X_LENGTH * Y_LENGTH

HITS_PER_PARTICLE = 3.12
Z_SELECTED = (
    3  # z selected 3 for pointing to the worst case regions in terms of hit density
)


#### Setup hits simulation
rng = np.random.default_rng(0)
nbunch_interaction_probability = bunch_interaction_probability_calc(
    interaction_rate=CINTERACTION_RATE,
    interacting_bunches=CINTERACTING_BUNCHES,
    total_bunches=CTOTAL_BUNCHES,
    bunch_distance=CBUNCH_DISTANCE,
)
meanStrobeInteractionProbability = strobe_interaction_probability(
    strobe_length=STROBE_LENGTH,
    bunch_distance=CBUNCH_DISTANCE,
    bunch_interaction_probability=nbunch_interaction_probability,
)

dataParticlePhysics = np.zeros(int(NSTROBES))

InteractionRate10us = strobe_interaction_probability(
    strobe_length=(1.0 / int(1e5)),
    bunch_distance=CBUNCH_DISTANCE,
    bunch_interaction_probability=nbunch_interaction_probability,
)


#### Define event genetor
def generate_event():
    """Generate hits corresponding for n regions
    for each event"""

    particles = np.zeros(int(REGIONS_STUDIED))
    pileup = rng.poisson(meanStrobeInteractionProbability)
    f.write(str(int(pileup)) + "\n")
    particle_mean_region = (
        (InteractionRate10us * 2)
        * cParticleDensityQED[Z_SELECTED]
        * STROBE_LENGTH
        / 10e-6
        * CREGIONS_AREA
        * 100
        * 100
    )

    for region_i in range(REGIONS_STUDIED):
        particles[region_i] += rng.poisson(particle_mean_region)

    for subevent in range(pileup):
        dummy_int = subevent  # For not triggering pylint
        cent = cParticleDensityPbPbMidRelative[
            rng.integers(low=0, high=len(cParticleDensityPbPbMidRelative))
        ]
        particle_mean_region = (
            cParticleDensityPbPbCent[Z_SELECTED] * cent * CREGIONS_AREA * 100 * 100
        )

        for region_i in range(REGIONS_STUDIED):
            particles[region_i] += rng.poisson(particle_mean_region)

    for region_i in range(REGIONS_STUDIED):
        f.write(
            str(
                int(
                    math.floor(
                        (particles[region_i] * HITS_PER_PARTICLE) + random.random()
                    )
                )
            )
            + "\n"
        )


#### write in file the randomly generator pixel hits

f = open("pixel_hits.txt", "w", encoding="ascii")

for iStrobe in range(int(NSTROBES)):
    generate_event()

for region in range(REGIONS_STUDIED + 1):
    f.write("0" + "\n")

f.close()


######################### END of cpixel hits generation #########################


######################### BEGIN of pixel hits matrix injection #########################


# Generate stimuli for pixel matrix model physics data test


DEST_FILE = "../../../../vrf/verilog/physics_data_test.stimuli"


NR_REGIONS = 3  # This value is only used to calculate the average of hits in a region, as the sensitive area will be different depending on the number of regions
NR_DOUBLE_COLUMNS = 26  # Number of columns per region
TRIAL = 0
INTEGRATION_PERIOD = 10  # Integration period in us
NR_ROWS = 427
ADDR_BIT_WIDTH = 10

NR_FRAMES = 50  # Depends on text file generated


STIMULI_INJECT_FORCE_HIT = Template(
    """force    physics_data_test.pixel_matrix.gen_pixel_double_column[${dcol}].double_column.gen_pixels[${row}].pixel_${left_right}.i_hit = 1;
"""
)

STIMULI_INJECT_RELEASE_HIT = Template(
    """release  physics_data_test.pixel_matrix.gen_pixel_double_column[${dcol}].double_column.gen_pixels[${row}].pixel_${left_right}.i_hit;
"""
)


STIMULI_READ_HIT = Template(
    """
@(posedge clk_i);
//if (pe_valid_hit != ${dcol_check}) begin $$display("%h", pixel_matrix.pe_valid_hit_o); $$error("wrong 'pe_valid_hit'"); $$finish; end
//if (pe_pixel_addr != ${paddr_check}) begin $$display("%h", pixel_matrix.pe_pixel_addr_o); $$error("wrong 'pe_pixel_addr'"); $$finish; end
@(negedge clk_i);
"""
)


STIMULI_CLK_POSEDGE = """
`ifdef TMR
  @(posedge physics_data_test.dut.frame_pulseA);
`else
  @(posedge physics_data_test.dut.frame_pulse);
`endif
"""

STIMULI_CLK_NEGEDGE = """
`ifdef TMR
  @(negedge physics_data_test.dut.frame_pulseA);
`else
  @(negedge physics_data_test.dut.frame_pulse);
`endif

"""

STIMULI_CHECK_EMPTY_MATRIX = """
if (any_pe_valid_hit != 0) $error("wrong 'pe_valid_hit'");
if (pe_pixel_addr != {1'b0,9'd0}) $error("wrong 'pe_pixel_addr'");
"""

nr_of_hits = [0, 0, 0]

with open(DEST_FILE, "w") as outfile_:
    outfile_.write("// Automatically generated. Edit at your own risk.\n")

    line_count = 0

    with open(
        ("pixel_hits.txt"),
        "r",
    ) as a:

        for line_r in a:

            if (line_count % (NR_REGIONS + 1)) == 0:

                hits = {}
                for j in range(NR_REGIONS):

                    for _ in range(nr_of_hits[j]):
                        hit_written = 0
                        while hit_written == 0:
                            dcol = random.randrange(
                                ((j * NR_DOUBLE_COLUMNS)), ((j + 1) * NR_DOUBLE_COLUMNS)
                            )
                            row = random.randrange(0, NR_ROWS)
                            left_right, left_right_bin = random.choice(
                                [["left", 0], ["right", 1]]
                            )
                            if dcol not in hits:
                                hits[dcol] = {}
                            if row not in hits[dcol]:
                                hits[dcol][row] = {}
                            if left_right_bin not in hits[dcol][row]:
                                hits[dcol][row][left_right_bin] = []
                            if left_right not in hits[dcol][row][left_right_bin]:
                                hits[dcol][row][left_right_bin].append(left_right)
                                hit_written = 1

                # Sort the hits dictionary
                hits = dict(sorted(hits.items()))  # sort dcol
                for key in hits:
                    hits[key] = dict(sorted(hits[key].items()))  # sort row
                for key in hits:
                    for key_ in hits[key]:
                        hits[key][key_] = dict(
                            sorted(hits[key][key_].items())
                        )  # sort sort left, right

                # ###################################
                # Write stimuli
                # ###################################

                # check that it is empty
                # if MODE_OF_OPERATION == 0:
                #    outfile_.write(STIMULI_CHECK_EMPTY_MATRIX)

                outfile_.write(STIMULI_CLK_POSEDGE)

                dcol_check = 0x0
                paddr_check = {}

                # inject all hits, force
                for dcol, row_lrb_lr in hits.items():
                    for row, lrb_lr in row_lrb_lr.items():
                        for lrb, lr in lrb_lr.items():

                            outfile_.write(
                                STIMULI_INJECT_FORCE_HIT.substitute(
                                    {
                                        "dcol": dcol,
                                        "row": row,
                                        "left_right": str(lr[0]),
                                    }
                                )
                            )
                            paddr = lrb << (ADDR_BIT_WIDTH - 1) | row
                            try:
                                paddr_check[dcol].append(paddr)
                            except KeyError:
                                paddr_check[dcol] = [paddr]

                    dcol_check = dcol_check | 1 << dcol

                # clk cyckle
                outfile_.write(STIMULI_CLK_NEGEDGE)

                # inject all hits, release
                for dcol, row_lrb_lr in hits.items():
                    for row, lrb_lr in row_lrb_lr.items():
                        for lrb, lr in lrb_lr.items():

                            outfile_.write(
                                STIMULI_INJECT_RELEASE_HIT.substitute(
                                    {
                                        "dcol": dcol,
                                        "row": row,
                                        "left_right": str(lr[0]),
                                    }
                                )
                            )

                line_r = line_r.rstrip()
                int_line = int(line_r)
            else:
                line_r = line_r.rstrip()
                int_line = int(line_r)
                nr_of_hits[(line_count % (NR_REGIONS + 1)) - 1] = int_line

            line_count = line_count + 1

        # Adding hits for the last period
        hits = {}
        for j in range(NR_REGIONS):
            for _ in range(nr_of_hits[j]):
                hit_written = 0
                while hit_written == 0:
                    dcol = random.randrange(
                        ((j * NR_DOUBLE_COLUMNS)), ((j + 1) * NR_DOUBLE_COLUMNS)
                    )
                    row = random.randrange(0, NR_ROWS)
                    left_right, left_right_bin = random.choice(
                        [["left", 0], ["right", 1]]
                    )
                    if dcol not in hits:
                        hits[dcol] = {}
                    if row not in hits[dcol]:
                        hits[dcol][row] = {}
                    if left_right_bin not in hits[dcol][row]:
                        hits[dcol][row][left_right_bin] = []
                    if left_right not in hits[dcol][row][left_right_bin]:
                        hits[dcol][row][left_right_bin].append(left_right)
                        hit_written = 1

        # Sort the hits dictionary
        hits = dict(sorted(hits.items()))  # sort dcol
        for key in hits:
            hits[key] = dict(sorted(hits[key].items()))  # sort row
        for key in hits:
            for key_ in hits[key]:
                hits[key][key_] = dict(
                    sorted(hits[key][key_].items())
                )  # sort sort left, right

        # ###################################
        # Write stimuli
        # ###################################

        # check that it is empty
        # if MODE_OF_OPERATION == 0:
        #    outfile_.write(STIMULI_CHECK_EMPTY_MATRIX)

        outfile_.write(STIMULI_CLK_POSEDGE)

        dcol_check = 0x0
        paddr_check = {}

        # inject all hits, force
        for dcol, row_lrb_lr in hits.items():
            for row, lrb_lr in row_lrb_lr.items():
                for lrb, lr in lrb_lr.items():

                    outfile_.write(
                        STIMULI_INJECT_FORCE_HIT.substitute(
                            {
                                "dcol": dcol,
                                "row": row,
                                "left_right": str(lr[0]),
                            }
                        )
                    )
                    paddr = lrb << (ADDR_BIT_WIDTH - 1) | row
                    try:
                        paddr_check[dcol].append(paddr)
                    except KeyError:
                        paddr_check[dcol] = [paddr]

            dcol_check = dcol_check | 1 << dcol

        # clk cyckle
        outfile_.write(STIMULI_CLK_NEGEDGE)

        # inject all hits, release
        for dcol, row_lrb_lr in hits.items():
            for row, lrb_lr in row_lrb_lr.items():
                for lrb, lr in lrb_lr.items():

                    outfile_.write(
                        STIMULI_INJECT_RELEASE_HIT.substitute(
                            {
                                "dcol": dcol,
                                "row": row,
                                "left_right": str(lr[0]),
                            }
                        )
                    )

        line_r = line_r.rstrip()
        int_line = int(line_r)


######################### END of pixel hits matrix injection #########################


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
