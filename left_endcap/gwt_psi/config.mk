# Project configuration file
# ==========================
# Example
# ==========================

# Include the subdesigns
# ----------------------


# Repository paths
# ----------------
RB_DIR := $(MOSAIX_GIT_ROOT)/left_endcap/gwt_psi

RB_RTL_DIR := $(RB_DIR)/rtl
RB_INC_DIR := $(RB_DIR)/inc
RB_MOD_DIR  := $(RB_DIR)/model
RB_TB_DIR  := $(RB_DIR)/vrf/verilog
#RB_VIP_DIR := $(RB_TB_DIR)/vip 
#RB_SDC_DIR := $(RB_DIR)/sdc

# Source files list
# -----------------
VERILOG_SRC_FILES += \
  $(RB_INC_DIR)/ni_generic_defines.vh \
  $(RB_RTL_DIR)/ni_dff_cell_wrp_m.v \
  $(RB_RTL_DIR)/ni_dly_cell_wrp_m.v \
  $(RB_RTL_DIR)/ni_sync_l2l_m.v \
  $(RB_RTL_DIR)/ni_sync_rst_m.v \
  $(RB_RTL_DIR)/ni_stream_afifo_m.v \
  $(RB_RTL_DIR)/ni_lock_det_m.v \
  $(RB_RTL_DIR)/ni_su_dll_m.v \
  $(RB_RTL_DIR)/ni_digital_if_m.v \
  $(RB_RTL_DIR)/ni_gwt_psi_m.v

SYSVERILOG_SRC_FILES += 

VHDL_SRC_FILES += 

INC_DIR += \
  $(RB_INC_DIR)
  
TB_SRC_FILE += \
  $(RB_TB_DIR)/testbenchGWTFifo.v \
  $(RB_TB_DIR)/ni_gwt_psi_tb.sv

#  $(RB_TB_DIR)/test_bench_Analog_unit_PSI_1_VG.sv \

# Reference libraries
# -------------------
## These libraries were compiled in Vivado for ISE using 
## "Tools -> Compile Simulation Libraries..."
REF_LIBS += 
## The "glbl.v" module connects the Global Set/Reset and Global Tristate signals 
## to the design
#GLBL = $(XILINX_VIVADO)/data/verilog/src/glbl.v

# Design details
# ---------------
#TOP_NAME = testbenchGWTFifo
TOP_NAME = ni_gwt_psi_tb
#TOP_NAME = test_bench_Analog_unit_PSI_1_VG
DEFINE_LST += \
  FUNCTIONAL
PARAMETERS_LST =

# Target technology installation path
# -----------------------------------
TECH_NAME = STD_13T_DFM_1P2V_LVT
TECH_DIR = $(CERN_MIC_TJ65_COMMON)/cdslibs/$(TECH_NAME)/real_std_13t_dfm_1p2v_lvt
TECH_SIM_DIR = $(TECH_DIR)/verilog
TECH_SYN_DIR = 

# Simulation libraries list
# -----------------------
SIM_LIBS = \
  $(TECH_SIM_DIR)/ccs_13T_DFM_LVT__udp.v \
  $(TECH_SIM_DIR)/ccs_13T_DFM_LVT_.v \
  $(RB_MOD_DIR)/GWTFifo.sv \
  $(RB_MOD_DIR)/GWTSerializer.sv \
  $(RB_MOD_DIR)/PLL_PSI_2_VG.sv \
  $(RB_MOD_DIR)/GWT_PSI_5_VG.sv \
  $(RB_MOD_DIR)/Analog_unit_PSI_1_VG.sv \
  $(RB_MOD_DIR)/BGR_LDO_1_VG.sv \
  
# Simulation tool configuration
#------------------------------
# Do not show the following warnings
NOWARN += \

# Synthesis libraries list
# ------------------------
SYN_LIBS = 
SYN_LEFS = 
SYN_CAPTABS = 
NAND2_CELL_NAME = 

# Synthesis options
# -----------------
SDC_FILE = 
SYN_EFF = medium
MAP_EFF = medium
OPT_EFF = medium
FLATTEN_NETLIST = 0
CLOCK_GATING = 0
# Physical synthesis
PHY_SYN = 0
FP_WIDTH = 0
FP_HEIGHT = 0
