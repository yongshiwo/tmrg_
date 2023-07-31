#!/bin/tcsh -e

# ##################################################################################################
# Environment Configuration for TPSCO65ISC
# Maintained in https://gitlab.cern.ch/tpsco/tpsco65isc/tpsco65isc_base
#
# How to run:
#  ./cern.cshrc.tpsco65isc.modules.csh
# ##################################################################################################

# TPS related variables

if (! $?CERN_MIC_TJ65_PDK ) then
  setenv CERN_MIC_TJ65_PDK `pwd`/CERN_MIC_TJ65_PDK
endif

if (! $?CERN_MIC_TJ65_COMMON ) then
  setenv CERN_MIC_TJ65_COMMON `pwd`/CERN_MIC_TJ65_COMMON
endif

setenv TPS_CLUSTER "CERN"
setenv TPS_PDK_TECH "tps65isc"
setenv TPS_PDK_VER "pdk_tps65isc_4.7.0"
setenv TPS_DDK_VER "ddk_tps65isc_cds_2.0.1"
setenv TPS_PDK_VARIANT "6M2Y"
setenv RCXTODFII_TYPE "QRC"
setenv TPS_PDK_ROOT ${CERN_MIC_TJ65_PDK}/${TPS_PDK_VER}/TPSCo_PDK
setenv TPS_CDL_HEADER_FILE ${TPS_PDK_ROOT}/${TPS_PDK_TECH}/pcell/ic61/${TPS_PDK_VARIANT}_default/pcellLib65n_maico_nm65c/cdlNetlist.header
setenv TPS_DDK_ROOT "${CERN_MIC_TJ65_PDK}/${TPS_DDK_VER}/TPS65ISC_Cadence_DDK/${TPS_PDK_VARIANT}"
setenv TPS_DIG_LIBS_VERILOG "/vlsicad/micsoft/TOWER65/digital_20191200/tps65isc/std/TPS65ISC_STDCELL_LIB"
setenv TPS_DIG_LIBS_LIBS "/vlsicad/micsoft/TOWER65/digital_20191200/tps65isc/std/TPS65ISC_STDCELL_LIB"

if ( -f $TPS_PDK_ROOT/pdk_env/bin/env_var_setup ) then
  eval `$TPS_PDK_ROOT/pdk_env/bin/env_var_setup csh`
else
  echo "**WARN**  $TPS_PDK_ROOT/pdk_env/bin/env_var_setup does not exist.\n**WARN**  Populate PDK first"
endif

env | grep TPS
