#!/bin/bash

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
#  2023/07/04 Pedro Leitao    : Created                                        #
#                                                                              #
# **************************************************************************** #

# Sanity check

# **************************************************************************** #
# Help
Help()
{
    echo
    echo "Available options:"
    echo "  [-g, --gui]     : Launches GUI."
    echo "  [-i, --install] : Launches installation virtual environment."
    echo "  [-s, --sos]     : Launches initialization of SOS workarea."
    echo "  [-l, --load]    : Loads the design tools and PDK variables."
    echo "  [-h, --help]    : Prints this help dialog. "
    echo
}

ROOT_DIR=`pwd`

# **************************************************************************** #
# Script control variables
GUI=0
INSTALL_VENV=0
POPULATE_SOS=0
LOAD=0

# **************************************************************************** #
# Argument selection

# at least one option is required
[ $# -eq 0 ] && echo "No options selected." && Help

#    Single colon (:) - Value is required for this option
#    Double colon (::) - Value is optional
#    No colons - No values are required
SHORT=g,i,s,l,h
LONG=gui,install,sos,load,help
OPTS=$(getopt -a -n setup_env.sh --options $SHORT --longoptions $LONG -- "$@" 2>/dev/null)
if [[ $? -ne 0 ]]; then # getopt reported failure
    # Rerun the same getopt command so we can capture stderr output *only* this time.
    # Inefficient (and a potential maintenance headache, if literals were involved), but this will only execute in case of invalid input.
    # Alternatively, redirect the first getopt invocation's stderr output to a temp. file and read it here.
    errmsg=$(getopt -o $SHORT -l $LONG -- "$@" 2>&1 1>&-)
    # Strip getopt's prefix and augment with custom information.
    echo -e "${errmsg#getopt: }\n" 1>&2
    Help
    return 1
fi
# set positional arguments in their proper place
eval set -- "$OPTS"

echo $OPTS
while true
do
  case "$1" in
    -g | --gui )
      GUI=1
      shift 1
      ;;
    -i | --install )
      INSTALL_VENV=1
      shift 1
      ;;
    -s | --sos )
      POPULATE_SOS=1
      shift 1
      ;;
    -l | --load )
        LOAD=1
        shift 1
        ;;
    -h | --help )
      Help
      return 0
      ;;
    -- )
        shift 1
        break
        ;;
  esac
done

# **************************************************************************** #
# Main

# If GUI is selected, only -g|--gui is taken into account; other argsare ignored
if [[ "$GUI" -eq 1 ]]; then
    INSTALL_VENV=0
    POPULATE_SOS=0
    LOAD=0


    ans=$(zenity --list --title 'Select action' \
        --text 'Select the actions you would like to perform' \
        --checklist \
        --column 'Select' \
        --column 'Action' \
        1 "install venv" \
        2 "load tools+pdk"
        3 "populate sos" \
        )

    echo $ans

    IFS='|' read -ra selected_actions <<< "$ans"
    echo ${selected_actions[@]}

    for selected_action in "${selected_actions[@]}" ; do
        if [[ $selected_action = 'install venv' ]] ;  then
                INSTALL_VENV=1
        fi
        if [[ $selected_action = 'populate sos' ]] ;  then
                POPULATE_SOS=1
        fi
        if [[ $selected_action = 'load tools+pdk' ]] ; then
                LOAD=1
        fi
    done
fi

# Setting up venv
if [[ "$INSTALL_VENV" -eq 1 ]]; then

    # check if venv exists before destroying it
    if [ -d venv ] ; then
        if [[ "$GUI" -eq 1 ]] ; then
            QUIT_=0
            zenity --question --text="'venv' already exists. Force rebuild?"
            QUIT_=$?
            if [[ ! "$QUIT_" -eq 0 ]] ; then
                return 1
            fi
        else
            while true; do
                read -p "'venv' already exists. Force rebuild? [Y/N] " yn
                case $yn in
                    [Yy]* ) break;;
                    [Nn]* ) return;;
                    * ) echo "Please answer Y or N";;
                esac
            done

        fi
    fi

    # create venv
    echo "[info] Creating python venv ..."
    deactivate || true
    rm -rf venv
    python3 -m venv venv
    # install verible
    rm -rf tools/verible
    mkdir -p tools/verible
    cd tools/verible
    wget https://github.com/chipsalliance/verible/releases/download/v0.0-2884-g42c9491b/verible-v0.0-2884-g42c9491b-CentOS-7.9.2009-Core-x86_64.tar.gz
    tar xf verible*.tar.gz
    rm -rf verible*.tar.gz*
    cd $ROOT_DIR
    echo "export PATH=\"$ROOT_DIR/tools/verible/verible-v0.0-2884-g42c9491b/bin:\$PATH\"" >> venv/bin/activate

    # inject project variables in venv script
    echo "export CERN_MIC_TJ65_PDK=$ROOT_DIR/cdslibs/CERN_MIC_TJ65_PDK"  >> venv/bin/activate
    echo "export CERN_MIC_TJ65_COMMON=$ROOT_DIR/cdslibs/CERN_MIC_TJ65_COMMON"  >> venv/bin/activate

    # load venv
    #. venv/bin/activate
    venv/bin/pip install --upgrade pip
    venv/bin/pip install --upgrade setuptools
    venv/bin/pip install pre-commit
    venv/bin/pre-commit install

    # Initialize submodules
    echo "[info] Initializing git submodules..."
    rm -rf tools/tpsco65isc_base && git submodule update --init -- tools/tpsco65isc_base
    rm -rf tools/tmake && git submodule update --init -- tools/tmake
    rm -rf tools/tmrg && git submodule update --init -- tools/tmrg
    rm -rf tools/tmake_tpsco65isc_flowkit && git submodule update --init -- tools/tmake_tpsco65isc_flowkit

    # load submodules ontho the python env
    echo "[info] Installing python packages..."
    venv/bin/pip install -e tools/tmake
    venv/bin/pip install -e tools/tmrg
    venv/bin/pip install pylint
fi

if [[ "$LOAD" -eq 1 ]]; then
    echo "[info] Loading tools ..."
    deactivate || true
    source venv/bin/activate
    cd tools/tpsco65isc_base && source cern.modules.europractice.sh && source cern.tpsco65isc.variables.sh && cd $ROOT_DIR
fi

if [[ "$POPULATE_SOS" -eq 1 ]]; then
    echo "Populate SOS ..."
    deactivate || true
    source venv/bin/activate
    mkdir -p cdslibs/sos
    cd cdslibs/sos
    soscmd newworkarea CERNSRV05 CERN_MIC_MOSAIX . -LCACHED
    cd $ROOT_DIR
fi
