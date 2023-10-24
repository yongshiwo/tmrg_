#!/bin/tcsh -e

# ##################################################################################################
# Environment Configuration for TPSCO65ISC
# Maintained in https://gitlab.cern.ch/tpsco/tpsco65isc/tpsco65isc_base
#
# How to run:
#  ./cern.cshrc.tpsco65isc.modules.csh
# ##################################################################################################
# Script path to generate local home directory
set GEN_LOCAL_HOME=/uelec/Projets/CDS_6/Pixel/TOWER/TOWER_TPS65ISC/mosaix/scripts/gen_local_home.sh
set GEN_LOCAL_LIBS=/uelec/Projets/CDS_6/Pixel/TOWER/TOWER_TPS65ISC/mosaix/scripts/gen_local_libs.sh

setenv MODULEPATH /uelec/libs/module

module purge
module remove-path PATH /usr/sbin:/usr/local/sbin

# set license servers
module load cds/lic/iphc cds/lic/in2p3

# SGE batch system
# module load lbs/sge/mic-eng/default-SGE_8.1.9-1

# Simulation/verification tools
module load cds/europactice/2022_2023/spectre-21.10
module load cds/europactice/2022_2023/xcelium-22.03
# module load cds/vmgr/200/VMANAGER_20.03.005

# Mentor's Questa
# module load mgc/questa-core-prime/QUESTA-CORE-PRIME_2021.4_1

# digital tools
module load cds/europactice/2022_2023/cfm-22.10
module load cds/europactice/2022_2023/genus-21.15

# other digital tools are 20.x :
module load cds/europactice/2022_2023/innovusExport-21.35
module load cds/europactice/2022_2023/ssv-21.15

# full custom etc
module load cds/europactice/2022_2023/ic-6.18
module load cds/europactice/2022_2023/quantus-21.11
module load cds/europactice/2022_2023/pvs-21.12
module load siemens/calibre/calibre-21

# cliosoft
# module load cliosoft/sos/sos_7.05.p9
module load cliosoft/sos7.05p9

# liberate
module load cds/europactice/2022_2023/liberate-21.77


# VCS
# if ( -f /eda/synopsys/2020-21/scripts/VCS_2020.12_RHELx86.csh ) then
#   source /eda/synopsys/2020-21/scripts/VCS_2020.12_RHELx86.csh
#   source /eda/synopsys/2020-21/scripts/VERDI_2020.12_RHELx86.csh
#   setenv SNPSLMD_LICENSE_FILE 1700@lnxmics1
#   setenv SNPSLMD_LICENSE_FILE_modshare 1700@lnxmics1:1
# else
#   echo "Not loading synopsys VCS. Check permissions."
# endif

# iverilog-v12-devel
#setenv PATH ${PATH}:/cerneda/various/RHELx86/iverilog-20210727/bin

setenv DM_TYPE noDm
setenv SUMASK 007
setenv PUMASK 027
setenv DMUMASK 027
setenv UUMASK 027
umask ${UUMASK}

set TMPFILE="`mktemp`"

# Generates Local Home directory
if ( -e ${GEN_LOCAL_HOME} ) then
  ${GEN_LOCAL_HOME} ${TMPFILE}
endif
# Generates link to the in the local directory to the save space
if ( -e ${GEN_LOCAL_LIBS} ) then
  ${GEN_LOCAL_LIBS}
endif
setenv CDS_WORKAREA "`cat ${TMPFILE}`"
setenv HOME ${CDS_WORKAREA}/homedir/virtual

rm -f {TMPFILE}

unsetenv TOOLPATH

setenv W3264_NO_HOST_CHECK 1

# setenv AMSHOME $INCISIVE_HOME

setenv TECHDIR ${CDS_WORKAREA}/Calibre/
setenv OSS_IRUN_BIND2 YES
#setenv pvs_source_added_place TRUE
setenv CDS_AUTO_64BIT ALL
setenv CAD_OS_REQUIRED RHEL6:RHEL7
setenv TMPDIR /Local/tmp/${USER}/tmp
setenv CDS_TMP_DIR /Local/tmp/${USER}/cds/tmp
setenv DRCTEMPDIR /Local/tmp/${USER}/cds/DRCTEMPDIR
mkdir -p ${CDS_TMP_DIR} ; mkdir -p ${DRCTEMPDIR}; mkdir -p ${TMPDIR}

if ( $?MIC_SGE_LOADED ) then
  setenv LBS_BASE_SYSTEM LBS_SGE
endif

mkdir -p ${CDS_WORKAREA}/tmpLibs
setenv QRC_ENABLE_EXTRACTION t

# setenv AMSHOME $INCISIVE_HOME

# create symbolic link to "true" .Xauthority , so X11 connections can happen
if ( ! -l "${HOME}/.Xauthority" ) then
  cd ${HOME}
  ln -s /home/${USER}/.Xauthority .
  cd -
endif

# variables
# setenv LIBERATEHOME "/eda/cadence/2021-22/RHELx86/LIBERATE_21.11.316"
#setenv pvs_source_added_place TRUE
