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
module load cds/spectre/211/SPECTRE_21.10.132
module load cds/xcelium/200/XCELIUM_20.09.001
module load cds/vmgr/200/VMANAGER_20.03.005

# Mentor's Questa
module load mgc/questa-core-prime/QUESTA-CORE-PRIME_2021.4_1

# digital tools
module load cds/confrml/211/CONFRML_21.10.300
module load cds/genus/211/GENUS_21.10.000

# other digital tools are 20.x :
module load cds/innovus/211/INNOVUS_21.11.000
module load cds/ssv/211/SSV_21.11.000

# full custom etc
module load cds/ic/618/IC_6.1.8.210
module load cds/quantus/211/QUANTUS_21.11.000
module load cds/pvs/211/PVS_21.10.000
module load mgc/calibre/CALIBRE_2021.3_35.19

# cliosoft
module load cliosoft/sos/sos_7.05.p9

# VCS
if ( -f /eda/synopsys/2020-21/scripts/VCS_2020.12_RHELx86.csh ) then
  source /eda/synopsys/2020-21/scripts/VCS_2020.12_RHELx86.csh
  source /eda/synopsys/2020-21/scripts/VERDI_2020.12_RHELx86.csh
  setenv SNPSLMD_LICENSE_FILE 1700@lnxmics1
  setenv SNPSLMD_LICENSE_FILE_modshare 1700@lnxmics1:1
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
