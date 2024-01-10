#!/bin/tcsh -e

# ##################################################################################################
# Environment Configuration for TPSCO65ISC
# Maintained in https://gitlab.cern.ch/tpsco/tpsco65isc/tpsco65isc_base
#
# How to run:
#  ./tpsco65isc.variables.csh
# ##################################################################################################

# TPS related variables

set tps_variant=$1
if ($# == 0) then
  set tps_variant="6M2Y"
endif

if (! $?CERN_MIC_TJ65_PDK ) then
  echo "env(CERN_MIC_TJ65_PDK) not found. Exiting."
  exit 1
endif

if (! $?CERN_MIC_TJ65_COMMON ) then
  echo "env(CERN_MIC_TJ65_COMMON) not found. Exiting."
  exit 1
endif

setenv TPS_PDK_TECH "tps65isc"
setenv TPS_PDK_VER "pdk_tps65isc_4.7.0"
setenv TPS_DDK_VER "ddk_tps65isc_cds_2.0.1"
setenv TPS_PDK_VARIANT $tps_variant
setenv RCXTODFII_TYPE "QRC"
setenv TPS_PDK_ROOT ${CERN_MIC_TJ65_PDK}/${TPS_PDK_VER}/TPSCo_PDK
setenv TPS_CDL_HEADER_FILE ${TPS_PDK_ROOT}/${TPS_PDK_TECH}/pcell/ic61/${TPS_PDK_VARIANT}_default/pcellLib65n_maico_nm65c/cdlNetlist.header
setenv TPS_DDK_ROOT "${CERN_MIC_TJ65_PDK}/${TPS_DDK_VER}/TPS65ISC_Cadence_DDK/${TPS_PDK_VARIANT}"

if ( -f $TPS_PDK_ROOT/pdk_env/bin/env_var_setup ) then
  eval `$TPS_PDK_ROOT/pdk_env/bin/env_var_setup csh`
else
  echo "[ERROR] $TPS_PDK_ROOT/pdk_env/bin/env_var_setup does not exist.\n[ERROR] Populate PDK first."
  exit 1
endif

env | grep TPS
