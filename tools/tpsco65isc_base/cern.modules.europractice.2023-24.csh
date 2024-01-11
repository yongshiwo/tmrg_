#!/bin/tcsh -e

# ##################################################################################################
# Environment Configuration for TPSCO65ISC
# Maintained in https://gitlab.cern.ch/tpsco/tpsco65isc/tpsco65isc_base
#
# How to run:
#  ./cern.cshrc.tpsco65isc.modules.csh
# ##################################################################################################

setenv MODULEPATH /vlsicad/vlsilibs/modulefiles:/usr/share/Modules/modulefiles:/etc/modulefiles:/usr/share/modulefiles

module purge
module remove-path PATH /usr/sbin:/usr/local/sbin

# SGE batch system
module load lbs/sge/mic-eng/default-SGE_8.1.9-1

# Simulation/verification tools
module load cds/spectre/231/SPECTRE_23.10.242
module load cds/xcelium/230/XCELIUM_23.03.007
module load cds/vmgr/230/VMANAGER_23.03.004

# Mentor's Questa
module load mgc/questa-core-prime/QUESTA-CORE-PRIME_2021.4_1

# digital tools
module load cds/confrml/231/CONFRML_23.10.300
# the new bundle DDI groups Genus, Innovus, Joules:
module load cds/ddi/223/DDIEXPORT_22.33.000
# tempus voltus stay in SSV
module load cds/ssv/221/SSV_22.13.000

# full custom etc
# the Virtuoso 6.1.8 is dead
# Long live Virtuoso Studio (23.1)
module load cds/ic/231/IC_23.10.020
module load cds/quantus/231/QUANTUS_23.10.000
module load cds/pvs/222/PVS_22.22.000
# Calibre - not yet official Europractice 2024 however best guess
module load mgc/calibre/CALIBRE_2023.4_26

# cliosoft
module load cliosoft/sos/sos_7.05.p9

# VCS use module from T-2022.06-SP2 distribution
if ( -f /eda/synopsys/2022-23/scripts/VCS_2022.06-SP2_RHELx86.csh ) then
  module load snps/vcs/VCS_T-2022.06-SP2
  module load snps/verdi/VERDI_T-2022.06-SP2
else
  echo "Not loading synopsys VCS. Check permissions."
endif

# iverilog-v12-devel
setenv PATH ${PATH}:/cerneda/various/RHELx86/iverilog-20210727/bin

# git-2.21.4 with subtree
module load utils/git/2.21/git-2.21.4

setenv DM_TYPE noDm
setenv SUMASK 007
setenv PUMASK 027
setenv DMUMASK 027
setenv UUMASK 027
umask ${UUMASK}

setenv CDS_WORKAREA /projects/TOWER65/devel65/V1.0Tests/workAreas/${USER}
setenv HOME ${CDS_WORKAREA}/homedir/virtual

unsetenv TOOLPATH

setenv W3264_NO_HOST_CHECK 1

setenv AMSHOME $INCISIVE_HOME

setenv TECHDIR ${CDS_WORKAREA}/Calibre/
setenv OSS_IRUN_BIND2 YES
#setenv pvs_source_added_place TRUE
setenv CDS_AUTO_64BIT ALL
setenv CAD_OS_REQUIRED RHEL6:RHEL7
setenv TMPDIR /localdata/tmp/${USER}/tmp
setenv CDS_TMP_DIR /localdata/tmp/${USER}/cds/tmp
setenv DRCTEMPDIR /localdata/tmp/${USER}/cds/DRCTEMPDIR
mkdir -p ${CDS_TMP_DIR} ; mkdir -p ${DRCTEMPDIR}; mkdir -p ${TMPDIR}

if ( $?MIC_SGE_LOADED ) then
  setenv LBS_BASE_SYSTEM LBS_SGE
endif

mkdir -p ${CDS_WORKAREA}/tmpLibs
setenv QRC_ENABLE_EXTRACTION t

setenv AMSHOME $INCISIVE_HOME

# create symbolic link to "true" .Xauthority , so X11 connections can happen
if ( ! -l "${HOME}/.Xauthority" ) then
  cd ${HOME}
  ln -s /homedir/${USER}/.Xauthority .
  cd -
endif

# variables
setenv LIBERATEHOME "/eda/cadence/2021-22/RHELx86/LIBERATE_21.11.316"
#setenv pvs_source_added_place TRUE
