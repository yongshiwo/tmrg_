# ================================================================ Header begin
# Copyright (c) 2018 Nikhef - Dutch National Institute for Subatomic Physics.
# All rights reserved
# -----------------------------------------------------------------------------
# FILE NAME         : Makefile
# DEVELOPER         : Arseniy Vitkovskiy
# DEVELOPER'S EMAIL : arseniyv@nikhef.nl
# DEPARTMENT        : Electronics Technology
# -----------------------------------------------------------------------------
# REVISION HISTORY
# VERSION  DATE        AUTHOR              DESCRIPTION
# 1.00     2017-11-22  Arseniy Vitkovskiy  Initial version
# 1.20     2018-08-15  Arseniy Vitkovskiy  Added Cadence Genus synthesis rule.
#                                          syn_rc rule is depricated.
# -----------------------------------------------------------------------------
# TITLE       : Build Automation Script for Digital Design Flow 
# DESCRIPTION : This is a generic build automation script for digital
#             : simulation, synthesis, etc. It requires 'config.mk'   
#             : configuration file with user-defined design and technology 
#             : parameters.
#             : Usage. Run the following command to get help:
#             :   make help
#             : DO NOT EDIT THIS SCRIPT!
# LANGUAGE    : Bash
# -----------------------------------------------------------------------------
# STATUS      : 
# ==============================================================================
# $Id: Makefile 62 2021-05-17 09:59:01Z arseniyv $
# =================================================================== Header end

# Setting shell
# ------------
SHELL = /bin/bash

# Excplicit suffixes
# ------------------
.SUFFIXES:
.SUFFIXES: .v .vh .sv .svh .vhd

# Scripts directory
# --------------
SCRIPTS_DIR = scripts

# Includes and definitions
# ------------------------
include config.mk

# Timestamp
# ---------
TIMESTAMP := $(shell date +%Y%m%d_%H%M%S)

# Simulation tools
# ----------------
SIM_DIR = sim

## Cadence Incisive
SIM_TOOL = xrun
DEF_LST = $(foreach DEF,$(DEFINE_LST),-define $(DEF))
TOP_LST = $(foreach TOP,$(TOP_NAME),-top $(TOP))
INC_DIR_LST = $(foreach INCDIR,$(INC_DIR),-incdir $(INCDIR))
NOWARN_LST = $(foreach NWRN,$(NOWARN),-nowarn $(NWRN))
SIM_FLAGS = \
  -64bit \
  -smartorder \
  -assert \
  -access +rwc \
  -gateloopwarn \
  -ii_warn \
  -date \
  -status \
  -vlogext .vh \
  -mcdump \
  -mccodegen \
  -mcmaxcores 4 \
  $(NOWARN_LST) \
  $(TOP_LST) \
  $(INC_DIR_LST) \
  $(DEF_LST)
SIM_ELAB = -elaborate
SIM_GUI = -gui
SIM_RUN = -R
SEED = -seed random
SIM_TCL_NAME = sim.tcl
SIM_TCL = -input $(SIM_TCL_NAME)
WAVE_DB_NAME = waves.shm
SIM_CLEAN = -clean
LINT = -hal
REF_LIB_LST = $(foreach REF_LIB,$(REF_LIBS),-reflib $(REF_LIB))
### The "glbl.v" module connects the Global Set/Reset and Global Tristate signals to the design
GLBL := $(if $(GLBL),$(GLBL) -top glbl)
REF_LIB_LST := $(REF_LIB_LST) $(GLBL)

### Simulation script:
define SIM_TCL_SCR
database -open waves -into $(WAVE_DB_NAME) -default
probe -create $(TOP_NAME) -depth all -tasks -memories -all -database waves
#probe -show -verbose
endef
export SIM_TCL_SCR

# Synthesis
# ---------
SYN_DIR = syn/$(TIMESTAMP)
SYN_OUT_DIR = output
SYN_RPT_DIR = rpt

# Synopsys DC synthesis tool
# --------------------------
DC_SYN_DIR = syn
DC_SYN_CACHE_DIR = lib
DC_SYN_DDB_DIR = ddb
DC_SYN_NETLIST_DIR = netlist
DC_SYN_RPT_DIR = rpt
DC_SYN_TOOL = dc_shell
DC_SYN_FLAGS = \
  -64bit
DC_SYN_VARS = \
  -x "\
  set SCRIPTS_DIR $(SCRIPTS_DIR); \
  set DC_SYN_CACHE_DIR $(DC_SYN_CACHE_DIR); \
  set DC_SYN_DDB_DIR $(DC_SYN_DDB_DIR); \
  set DC_SYN_NETLIST_DIR $(DC_SYN_NETLIST_DIR); \
  set DC_SYN_RPT_DIR $(DC_SYN_RPT_DIR); \
  set VERILOG_SRC_FILES [list $(VERILOG_SRC_FILES)]; \
  set SYSVERILOG_SRC_FILES [list $(SYSVERILOG_SRC_FILES)]; \
  set VHDL_SRC_FILES [list $(VHDL_SRC_FILES)]; \
  set INC_DIR $(INC_DIR); \
  set SDC_FILE $(SDC_FILE); \
  set TECH_SYN_DIR $(TECH_SYN_DIR); \
  set SYN_DBS $(SYN_DBS); \
  set TOP_NAME $(TOP_NAME) \
  "
DC_SYN_SCRIPT_FILE = dc_syn.tcl
DC_SYN_SCRIPT = -f ../$(SCRIPTS_DIR)/$(DC_SYN_SCRIPT_FILE)
DC_SYN_GUI = -gui
DC_SYN_NO_GUI = -no_gui

# Cadence RC synthesis tool (depricated)
# --------------------------
RC_SYN_DIR = syn
RC_SYN_NETLIST_DIR = netlist
RC_SYN_RPT_DIR = rpt
RC_SYN_TOOL = rc
RC_SYN_FLAGS = \
  -64
RC_SYN_VARS = \
  -execute "\
  set RC_SYN_NETLIST_DIR $(RC_SYN_NETLIST_DIR); \
  set RC_SYN_RPT_DIR $(RC_SYN_RPT_DIR); \
  set VERILOG_SRC_FILES {$(VERILOG_SRC_FILES)}; \
  set SYSVERILOG_SRC_FILES {$(SYSVERILOG_SRC_FILES)}; \
  set VHDL_SRC_FILES {$(VHDL_SRC_FILES)}; \
  set INC_DIR $(INC_DIR); \
  set SDC_FILE $(SDC_FILE); \
  set TECH_SYN_DIR $(TECH_SYN_DIR); \
  set SYN_LIBS {$(SYN_LIBS)}; \
  set SYN_LEFS {$(SYN_LEFS)}; \
  set SYN_CAPTABS {$(SYN_CAPTABS)}; \
  set TOP_NAME $(TOP_NAME) \
  "
RC_SYN_SCRIPT_FILE = rc_syn.tcl
RC_SYN_SCRIPT = -files ../$(SCRIPTS_DIR)/$(RC_SYN_SCRIPT_FILE)
RC_SYN_GUI = -gui
RC_SYN_NO_GUI = -nogui

# Cadence Genus synthesis tool
CDS_SYN_DIR = $(SYN_DIR)_cds
CDS_SYN_OUT_DIR = $(SYN_OUT_DIR)
CDS_SYN_RPT_DIR = $(SYN_RPT_DIR)
CDS_SYN_TOOL = genus
CDS_SYN_FLAGS = \
  -batch
CDS_SYN_VARS = \
  -execute "\
  set TIMESTAMP $(TIMESTAMP); \
  set VERILOG_SRC_FILES {$(VERILOG_SRC_FILES)}; \
  set SYSVERILOG_SRC_FILES {$(SYSVERILOG_SRC_FILES)}; \
  set VHDL_SRC_FILES {$(VHDL_SRC_FILES)}; \
  set INC_DIR {$(INC_DIR)}; \
  set SDC_FILE $(SDC_FILE); \
  set TECH_SYN_DIR $(TECH_SYN_DIR); \
  set SYN_LIBS {$(SYN_LIBS)}; \
  set SYN_LEFS {$(SYN_LEFS)}; \
  set SYN_CAPTABS {$(SYN_CAPTABS)}; \
  set DEFINE_LST {$(DEFINE_LST)}; \
  set SYN_EFF $(SYN_EFF); \
  set MAP_EFF $(MAP_EFF); \
  set OPT_EFF $(OPT_EFF); \
  set CDS_SYN_RPT_DIR $(CDS_SYN_RPT_DIR); \
  set CDS_SYN_OUT_DIR $(CDS_SYN_OUT_DIR); \
  set NAND2_CELL_NAME $(NAND2_CELL_NAME); \
  set FLATTEN_NETLIST $(FLATTEN_NETLIST); \
  set CLOCK_GATING $(CLOCK_GATING); \
  set PHY_SYN $(PHY_SYN); \
  set FP_WIDTH $(FP_WIDTH); \
  set FP_HEIGHT $(FP_HEIGHT); \
  set PARAMETERS_LST $(PARAMETERS_LST); \
  set TOP_NAME $(TOP_NAME) \
  "
CDS_SYN_SCRIPT_FILES = \
  ../../$(SCRIPTS_DIR)/cds_syn_setup.tcl \
  ../../$(SCRIPTS_DIR)/cds_syn_basic.tcl
CDS_SYN_SCRIPT = -files "$(CDS_SYN_SCRIPT_FILES)"
CDS_LOG = -log $(TIMESTAMP)_cds

# Targets
# -------
## Help
help:
	@echo "Makefile usage:"
	@echo " $$ make compile TESTNAME=<YOUR_TEST_NAME>  # Compile and elaborate the design for simulation"
	@echo " $$ make run TESTNAME=<YOUR_TEST_NAME>      # Compile and run simulation"
	@echo " $$ make run_gui TESTNAME=<YOUR_TEST_NAME>  # Compile and run simulation in GUI"
	@echo " $$ make syn_dc                             # Run Synopsys DC synthesis"
	@echo " $$ make syn_cds                            # Run Cadence Genus synthesis"
	@echo " $$ make clean_sim                          # Remove simulation files"
	@echo " $$ make clean_syn                          # Remove synthesis files"
	@echo ""

## Compile and elaborate
compile:
	-mkdir $(SIM_DIR)
	cd $(SIM_DIR) && $(SIM_TOOL) $(SIM_FLAGS) $(SIM_ELAB) $(SIM_LIBS) $(REF_LIB_LST) $(VERILOG_SRC_FILES) $(VHDL_SRC_FILES) $(SYSVERILOG_SRC_FILES) $(TB_SRC_FILE)
  # Create simulation script
	@echo "$$SIM_TCL_SCR" > $(SIM_DIR)/$(SIM_TCL_NAME)

## Compile and run simulation
run: clean_sim compile
	cd $(SIM_DIR) && $(SIM_TOOL) $(SIM_RUN) $(SIM_TCL) $(SEED) +TESTNAME=$(TESTNAME)

## Compile and run simulation in GUI
#run_gui: clean_sim compile
#	cd $(SIM_DIR) && $(SIM_TOOL) $(SIM_RUN) $(SIM_TCL) $(SEED) $(SIM_GUI) &
run_gui:
	@echo "$$SIM_TCL_SCR" > $(SIM_DIR)/$(SIM_TCL_NAME)
	cd $(SIM_DIR) && $(SIM_TOOL) $(SIM_FLAGS) $(SIM_CLEAN) $(SIM_LIBS) $(REF_LIB_LST) $(VERILOG_SRC_FILES) $(VHDL_SRC_FILES) $(SYSVERILOG_SRC_FILES) $(TB_SRC_FILE) $(SIM_TCL) $(SEED) $(SIM_GUI) +TESTNAME=$(TESTNAME) &

## Run incremental elaboration MSIE (of the testbench)
run_incr:

## HDL analysis linting
lint_gui:
	-mkdir $(SIM_DIR)
	cd $(SIM_DIR) && $(SIM_TOOL) $(SIM_FLAGS) $(SIM_LIBS) $(VERILOG_SRC_FILES) $(VHDL_SRC_FILES) $(SYSVERILOG_SRC_FILES) $(TB_SRC_FILE) $(LINT) $(SIM_GUI) &

## Synopsys DC synthesis
syn_dc: clean_syn
	-mkdir -p $(DC_SYN_DIR)
	-mkdir -p $(DC_SYN_DIR)/$(DC_SYN_CACHE_DIR)
	-mkdir -p $(DC_SYN_DIR)/$(DC_SYN_DDB_DIR)
	-mkdir -p $(DC_SYN_DIR)/$(DC_SYN_NETLIST_DIR)
	-mkdir -p $(DC_SYN_DIR)/$(DC_SYN_RPT_DIR)
	cd $(DC_SYN_DIR) && $(DC_SYN_TOOL) $(DC_SYN_FLAGS) $(DC_SYN_VARS) $(DC_SYN_SCRIPT)

## Cadence RC synthesis (depricated)
syn_rc: clean_syn
	-mkdir -p $(RC_SYN_DIR)
	-mkdir -p $(RC_SYN_DIR)/$(RC_SYN_NETLIST_DIR)
	-mkdir -p $(RC_SYN_DIR)/$(RC_SYN_RPT_DIR)
	cd $(RC_SYN_DIR) && $(RC_SYN_TOOL) $(RC_SYN_FLAGS) $(RC_SYN_VARS) $(RC_SYN_SCRIPT)

## Cadence Genus synthesis
syn_cds: clean_syn
	-mkdir -p $(CDS_SYN_DIR)
	-mkdir -p $(CDS_SYN_DIR)/$(SYN_OUT_DIR)
	-mkdir -p $(CDS_SYN_DIR)/$(SYN_RPT_DIR)
	cd $(CDS_SYN_DIR) && $(CDS_SYN_TOOL) $(CDS_LOG) $(CDS_SYN_FLAGS) $(CDS_SYN_VARS) $(CDS_SYN_SCRIPT)

## Remove all files
clean_all: clean_sim clean_syn

## Remove simulation files
clean_sim:
	cd $(SIM_DIR) && $(SIM_TOOL) $(SIM_CLEAN)
	rm -rf $(SIM_DIR)/irun.key $(SIM_DIR)/irun.log $(SIM_DIR)/$(SIM_TCL_NAME) $(SIM_DIR)/$(WAVE_DB_NAME)  $(SIM_DIR)/.simvision

## Remove syntesis files
clean_syn:
	#cd $(DC_SYN_DIR) && rm -rf $(DC_SYN_CACHE_DIR) $(DC_SYN_DDB_DIR) $(DC_SYN_NETLIST_DIR) $(DC_SYN_RPT_DIR) alib-52 command.log $(TOP_NAME).sdf $(TOP_NAME)_post.sdc
	#cd $(RC_SYN_DIR) && rm -rf $(RC_SYN_NETLIST_DIR) $(RC_SYN_RPT_DIR) fv change_names.log $(TOP_NAME).sdf $(TOP_NAME).sdc rc.cmd rc.log rtl2map.tcl run_script.tcl
	#cd $(SYN_DIR) && rm -rf fv final.rpt $(SYN_RPT_DIR)/**/.*_phys_eval_file*

## Test playground
test:
	@echo $(TIMESTAMP)
