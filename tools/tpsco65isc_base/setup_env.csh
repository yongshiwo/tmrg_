#!/bin/tcsh

# **************************************************************************** #
#  MOSAIX                                                                      #
#  Copyright (C) 2023 MOSAIX design team, CERN                                 #
#                                                                              #
#  This IP block is free for HEP experiments and other scientific research     #
#  purposes. Commercial exploitation of a chip containing the IP is not        #
#  permitted.  You can not redistribute the IP without written permission      #
#  from the authors. Any modifications of the IP have to be communicated back  #
#  to the authors. The use of the IP should be acknowledged in publications,   #
#  public presentations, user manual, and other documents.                     #
#                                                                              #
#  This IP is distributed in the hope that it will be useful, but WITHOUT ANY  #
#  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS   #
#  FOR A PARTICULAR PURPOSE.                                                   #
#                                                                              #
#                                                                              #
#  History:                                                                    #
#  2023/07/05 Pedro Leitao    : Created                                        #
#                                                                              #
# **************************************************************************** #

# **************************************************************************** #
# Verify shell


# **************************************************************************** #
# Help
alias Help "\\
    echo;\\
    echo 'Available options:';\\
    echo '  [--help]                          : Prints this help dialog.';\\
    echo '  [--nogui]                         : Disables GUI.';\\
    echo '  [--6m2y,--4m]                     : Selects metal stack. default is 6m2y';\\
    echo '  [--install_venv]                  : Launches installation virtual environment.';\\
    echo '  [--init_sos]                      : Launches initialization of SOS workarea.';\\
    echo '  [--load]                          : Loads the design tools and PDK variables.';\\
    echo\\
"

# **************************************************************************** #
# Script control variables
set root_dir=`pwd`
set NO_GUI=0
set INSTALL_VENV=0
set INIT_SOS=0
set LOAD=0
set METAL_STACK="6M2Y"
# **************************************************************************** #
# Argument selection

# Forces --nogui when argument list is bigger than 0
if ($# > 0) then
    set NO_GUI=1
endif

foreach i ( $* )
  if ("$i" == "--nogui" ) then
    set NO_GUI=1

  else if ("$i" == "--install_venv" ) then
    set INSTALL_VENV=1

  else if ("$i" == "--init_sos") then
    set INIT_SOS=1

  else if ("$i" == "--load") then
    set LOAD=1
  else if ("$i" == "--4m") then
    set METAL_STACK="4M"

  else if ("$i" == "--6m2y") then
    set METAL_STACK="6M2Y"

  else if ("$i" == "--help") then
    Help
    exit 0

  else
    echo "Unknown option '$i'"
    Help
    exit 1
  endif
end

# Find out in which institute the script is being called
if ($HOST =~ *.cern.ch) then
  echo Found CERN cluster: $HOST
  set CLUSTER="cern"
  set TOOLS_EUROP_VERSION="2023-24"
endif

if ($HOST =~ *.in2p3.fr) then
  echo Found IPHC cluster: $HOST
  set CLUSTER="iphc"
  set TOOLS_EUROP_VERSION="2021-22"
endif

if ( $NO_GUI == 0 ) then
    set INSTALL_VENV=0
    set INIT_SOS=0
    set LOAD=0
    set METAL_STACK="6M2Y"

    # GUI
    set ACTIONS=`zenity --list --title 'Select metal stack and actions' \
        --width=600 --height=400 \
        --text 'Select metal stack and actions' \
        --checklist \
        --column 'Select' \
        --column 'Action' \
      0 "4M" \
      1 "6M2Y"\
      2 "install_venv" \
      3 "init_sos" \
      4 "load_tools+pdk"`

    echo $ACTIONS

    foreach i ( $ACTIONS:as/|/ / )

      if ("$i" == "install_venv" ) then
        set INSTALL_VENV=1
      endif

      if ("$i" == "load_tools+pdk") then
        set LOAD=1
      endif

      if ("$i" == "init_sos") then
        set INIT_SOS=1
      endif

      if ("$i" == "6M2Y") then
        set METAL_STACK="6M2Y"
      endif

      if ("$i" == "4M") then
        set METAL_STACK="4M"
      endif

    end
endif

# **************************************************************************** #
# Main

if ( $INSTALL_VENV ) then

  # setup venv
  deactivate || true
  rm -rf venv
  python3 -m venv venv
  venv/bin/pip install --upgrade pip
  venv/bin/pip install --upgrade setuptools
  venv/bin/pip install pre-commit
  venv/bin/pip install pylint

  # install verible
  rm -rf tools/verible
  mkdir -p tools/verible
  cd tools/verible
  wget https://github.com/chipsalliance/verible/releases/download/v0.0-3428-gcfcbb82b/verible-v0.0-3428-gcfcbb82b-CentOS-7.9.2009-Core-x86_64.tar.gz
  tar xf verible*.tar.gz
  rm -rf verible*.tar.gz*
  cd $root_dir
  echo "setenv PATH $root_dir/tools/verible/verible-v0.0-3428-gcfcbb82b/bin:"'$PATH' >> venv/bin/activate.csh
  echo "export PATH=$root_dir/tools/verible/verible-v0.0-3428-gcfcbb82b/bin:"'$PATH' >> venv/bin/activate

  # inject project variables in venv script
  echo "setenv CERN_MIC_TJ65_PDK $root_dir/CERN_MIC_TJ65_PDK"  >> venv/bin/activate.csh
  echo "setenv CERN_MIC_TJ65_COMMON $root_dir/CERN_MIC_TJ65_COMMON"  >> venv/bin/activate.csh
  echo "export CERN_MIC_TJ65_PDK=$root_dir/CERN_MIC_TJ65_PDK"  >> venv/bin/activate
  echo "export CERN_MIC_TJ65_COMMON=$root_dir/CERN_MIC_TJ65_COMMON"  >> venv/bin/activate


  # load submodules ontho the python env
  echo "[info] Installing python packages..."
  # tmake is used for linting manifest
  git clone https://gitlab.cern.ch/tmake/tmake.git tools/tmake
  venv/bin/pip install -e tools/tmake

  # pre-commit should be loaded every time venv is loaded
  echo "pre-commit install"  >> venv/bin/activate.csh
  echo "pre-commit install"  >> venv/bin/activate

endif


if ( $INIT_SOS ) then
  # ensure venv is sourced
  deactivate || true
  source venv/bin/activate.csh

  # Load modules
  source ${CLUSTER}.modules.europractice.${TOOLS_EUROP_VERSION}.csh

  # Setup SOS
  mkdir -p CERN_MIC_TJ65_PDK
  soscmd newworkarea CERNSRV05 CERN_MIC_TJ65_PDK CERN_MIC_TJ65_PDK -LCACHED
  cd CERN_MIC_TJ65_PDK
  soscmd populate .
  cd $root_dir

  mkdir -p CERN_MIC_TJ65_COMMON
  soscmd newworkarea CERNSRV05 CERN_MIC_TJ65_COMMON CERN_MIC_TJ65_COMMON -LCACHED
  cd CERN_MIC_TJ65_COMMON
  soscmd populate .
  cd $root_dir
endif


if ( $LOAD ) then
  # ensure venv is sourced
  deactivate || true
  source venv/bin/activate.csh
  # Load modules
  source ${CLUSTER}.modules.europractice.${TOOLS_EUROP_VERSION}.csh
  # Load PDK
  source tpsco65isc.variables.csh $METAL_STACK
endif
