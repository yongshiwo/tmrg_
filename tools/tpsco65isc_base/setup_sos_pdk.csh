#!/bin/tcsh -e

# Setups the TPSCO65ISC PDK SOS
# Maintained in https://gitlab.cern.ch/tpsco/tpsco65isc/tpsco65isc_base

# How to run:
#  ./setup_sos_pdk.csh

setenv pdk_dir CERN_MIC_TJ65_PDK

source setup_workdir.csh $pdk_dir

# Creates CERN_MIC_TJ65_ER1 workarea. The files in the workarea will
# be maintained as links to the
# cached revisions by the cache server in the cache repository.
soscmd newworkarea CERNSRV05 CERN_MIC_TJ65_PDK $pdk_dir -LCACHED
cd $pdk_dir
soscmd populate \
    cad \
    docs \
    emir \
    pdk_tps65isc_4.7.0 \
    tech_files \
    README \
    ddk_tps65isc_cds_2.0.1
cd -
