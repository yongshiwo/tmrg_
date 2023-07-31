#!/bin/tcsh -e

# Setups the TPSCO65ISC COMMON SOS
# Maintained in https://gitlab.cern.ch/tpsco/tpsco65isc/tpsco65isc_base

# How to run:
#  ./setup_sos_common.csh

setenv common_dir CERN_MIC_TJ65_COMMON

source setup_workdir.csh $common_dir

# Creates CERN_MIC_TJ65_ER1 workarea. The files in the workarea will
# be maintained as links to the
# cached revisions by the cache server in the cache repository.
soscmd newworkarea CERNSRV05 CERN_MIC_TJ65_COMMON $common_dir -LCACHED
cd $common_dir
soscmd populate \
    PDK \
    cdslibs/CERN_CUSTOM_IO_CELLS \
    cdslibs/CERN_STD_8T_1P2V_LVT \
    cdslibs/STD_13T_DFM_1P2V_LVT \
    cdslibs/tps65fs390isc \
    cdslibs/TPS65ISC_STD_12T_1P2V_LVT \
    cdslibs/TPS65ISC_STD_12T_1P2V_SLVT \
    cdslibs/tps65isc_std_13t_lvt \
    cdslibs/tps65isc_std_13t_slvt \
    cdslibs/TPS65ISC_TPSCo_IO_LIB
cd -
