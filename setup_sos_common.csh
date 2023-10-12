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
soscmd populate .
cd -
