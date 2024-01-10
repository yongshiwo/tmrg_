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
    echo '  [--nogui]                         : Disables GUI.';\\
    echo '  [--install_venv]                  : Launches installation virtual environment.';\\
    echo '  [--init_sos]                      : Launches initialization of SOS workarea.';\\
    echo '  [--load]                          : Loads the design tools and PDK variables.';\\
    echo '  [--cdslib_symlinks]               : Refreshes the cdslib symlinks for gitlab & SOS integration.';\\
    echo '  [--update_tmrg_subtree]           : Updates the tmrg git subtree.';\\
    echo '  [--update_tmake_subtree]          : Updates the tmake git subtree.';\\
    echo '  [--update_tpsco65iscbase_subtree] : Updates the tpsco65isc_base git subtree.';\\
    echo '  [--update_tmakeflowkit_subtree]   : Updates the tmake_flowkit subtree.';\\
    echo '  [--help]                          : Prints this help dialog.';\\
    echo\\
"

set root_dir=`pwd`

# **************************************************************************** #
# Script control variables
set NO_GUI=0
set INSTALL_VENV=0
set INIT_SOS=0
set LOAD=0
set CDSSYMLINK=0
set CLUSTER=""
set TOOLS_EUROP_VERSION=""

set UPDATE_TMRG_GITSUBTREE=0
set UPDATE_TMAKE_GITSUBTREE=0
set UPDATE_TPSCO65ISCBASE_GITSUBTREE=0
set UPDATE_TMAKE_FLOWKIT_GITSUBTREE=0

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

  else if ("$i" == "--help") then
    Help
    exit 0

  else if ("$i" == "--cdslib_symlinks") then
    set CDSSYMLINK=1

  else if ("$i" == "--update_tmrg_subtree") then
    set UPDATE_TMRG_GITSUBTREE=1

  else if ("$i" == "--update_tmake_subtree") then
    set UPDATE_TMAKE_GITSUBTREE=1

  else if ("$i" == "--update_tpsco65iscbase_subtree") then
    set UPDATE_TPSCO65ISCBASE_GITSUBTREE=1

  else if ("$i" == "--update_tmakeflowkit_subtree") then
    set UPDATE_TMAKE_FLOWKIT_GITSUBTREE=1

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
  set TOOLS_EUROP_VERSION="2021-22"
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
    set CDSSYMLINK=0
    set UPDATE_GITSUBTREES=0


    set ACTIONS=`zenity --list --title 'Select action' \
        --text "Select the actions you would like to perform" \
        --checklist \
        --column 'Select' \
        --column 'Action' \
        1 "install_venv" \
        2 "init_sos" \
        3 "load_tools+pdk" \
        4 "refresh_cdslib_symlinks"`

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

      if ("$i" == "refresh_cdslib_symlinks") then
        set CDSSYMLINK=1
      endif

    end
endif

# **************************************************************************** #
# Main

if ( $INSTALL_VENV ) then

  # Create python venv
  echo "[info] Creating python venv..."

  # check if venv exists before destroying it; only checks in GUI mode
  if ( -d venv ) then
    if ( $NO_GUI == 0 ) then
      zenity --question --text="'venv' already exists. Force rebuild?"
      set QUIT_=$?
      if ( $QUIT_ != 0 ) then
        exit 1
      endif
    endif
  endif

  rm -rf venv
  python3 -m venv venv
  venv/bin/pip install --upgrade pip
  venv/bin/pip install --upgrade setuptools
  venv/bin/pip install pre-commit
  venv/bin/pip install numpy
  venv/bin/pip install pylint
  venv/bin/pip install mako
  venv/bin/pip install systemrdl-compiler
  venv/bin/pip install peakrdl-uvm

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
  echo "setenv CERN_MIC_TJ65_PDK $root_dir/../CERN_MIC_TJ65_PDK"  >> venv/bin/activate.csh
  echo "setenv CERN_MIC_TJ65_COMMON $root_dir/../CERN_MIC_TJ65_COMMON"  >> venv/bin/activate.csh
  echo "setenv PROJ_ROOT_FOLDER $root_dir/.."  >> venv/bin/activate.csh
  echo "setenv MOSAIX_GIT_ROOT $root_dir"  >> venv/bin/activate.csh
  echo "export CERN_MIC_TJ65_PDK=$root_dir/../CERN_MIC_TJ65_PDK"  >> venv/bin/activate
  echo "export CERN_MIC_TJ65_COMMON=$root_dir/../CERN_MIC_TJ65_COMMON"  >> venv/bin/activate
  echo "export PROJ_ROOT_FOLDER=$root_dir/.."  >> venv/bin/activate
  echo "export MOSAIX_GIT_ROOT=$root_dir"  >> venv/bin/activate

  # load submodules ontho the python env
  echo "[info] Installing python packages..."
  venv/bin/pip install -e tools/tmake
  venv/bin/pip install -e tools/tmrg

  # pre-commit should be loaded every time venv is loaded
  echo "pre-commit install"  >> venv/bin/activate.csh
  echo "pre-commit install"  >> venv/bin/activate

  # inject bin folder in path
  echo "setenv PATH $root_dir/bin:"'$PATH' >> venv/bin/activate.csh
  echo "export PATH=$root_dir/bin:"'$PATH' >> venv/bin/activate
endif

if ( $INIT_SOS ) then
    echo "Populate SOS ..."
    deactivate || true
    source venv/bin/activate.csh
    cd tools/tpsco65isc_base && source ${CLUSTER}.modules.europractice.${TOOLS_EUROP_VERSION}.csh
    cd $root_dir/..
    soscmd newworkarea CERNSRV05 CERN_MIC_MOSAIX . -LCACHED
    soscmd populate .
    touch workspace/cds.priv.lib
    if ( -f workspace/cds.lib ) then
      cp workspace/cds.lib workspace/cds.lib.bk.`date +"%Y%m%d_%H%M%S"`
    endif
    echo "# WAITING: Automatically generated." > workspace/cds.lib
    echo "# WAITING: Move all personal libraries to 'cds.priv.lib'." >> workspace/cds.lib
    echo "# WAITING: Move all project libraries to 'cds.proj.lib'." >> workspace/cds.lib
    echo "SOFTINCLUDE cds.proj.lib" >> workspace/cds.lib
    echo "SOFTINCLUDE cds.priv.lib" >> workspace/cds.lib
    cd $root_dir
endif

if ( $LOAD ) then
    echo "[info] Loading tools ..."
    deactivate || true
    source venv/bin/activate.csh
    cd tools/tpsco65isc_base && source ${CLUSTER}.modules.europractice.${TOOLS_EUROP_VERSION}.csh && source tpsco65isc.variables.csh
    cd $root_dir
endif

if ( $CDSSYMLINK ) then

  # NOTE:
  # Uncomment as the OA views become available and useful!

  # pixel matrix

  ## stitched backbone
  #mkdir -p $root_dir/stitched_backbone
  #if ( -d $root_dir/stitched_backbone/oa ) then
  #  echo "[ERROR] '$root_dir/stitched_backbone/oa' already exists."
  #else
  #  ln -s $root_dir/../cdslibs/stitched_backbone/oa $root_dir/stitched_backbone/oa
  #endif

  # lecfp
  if ( -d $root_dir/lec/implementation/lecfp ) then
    echo "[ERROR] '$root_dir/lec/implementation/lecfp' already exists."
  else
    ln -s $root_dir/../cdslibs/lecfp $root_dir/lec/implementation/lecfp
  endif

  # lec

  # rsufp
  if ( -d $root_dir/rsu/implementation/rsufp ) then
    echo "[ERROR] '$root_dir/rsu/implementation/rsufp' already exists."
  else
    ln -s $root_dir/../cdslibs/rsufp $root_dir/rsu/implementation/rsufp
  endif

  # rsu

  # recfp
  if ( -d $root_dir/rec/implementation/recfp ) then
    echo "[ERROR] '$root_dir/rec/implementation/recfp' already exists."
  else
    ln -s $root_dir/../cdslibs/recfp $root_dir/rec/implementation/recfp
  endif

  # rec

  # smosaixfp
  if ( -d $root_dir/mosaix/implementation/smosaixfp ) then
    echo "[ERROR] '$root_dir/mosaix/implementation/smosaixfp' already exists."
  else
    ln -s $root_dir/../cdslibs/smosaixfp $root_dir/mosaix/implementation/smosaixfp
  endif

  # smosaix

  # mosaixfp
  if ( -d $root_dir/mosaix/implementation/mosaixfp ) then
    echo "[ERROR] '$root_dir/mosaix/implementation/mosaixfp' already exists."
  else
    ln -s $root_dir/../cdslibs/mosaixfp $root_dir/mosaix/implementation/mosaixfp
  endif

  # mosaix

  # peripheryTMR

  # unit_bias
  #mkdir -p $root_dir/unit_bias
  #if ( -d $root_dir/unit_bias/oa ) then
  #  echo "[ERROR] '$root_dir/unit_bias/oa' already exists."
  #else
  #  ln -s $root_dir/../cdslibs/MOSAIX_biasing/oa $root_dir/unit_bias/oa
  #endif

  # ...

endif

set UPDATE_TMRG=0
if ( $UPDATE_TMRG ) then

  set mpath=tools/tmrg
  set mname=tmrg
  set murl=ssh://git@gitlab.cern.ch:7999/tmrg/tmrg.git
  set mbranch=structs_wip
  git submodule deinit $mpath
  git rm -r --cached $mpath
  rm -rf $mpath
  git commit -m "Removed $mpath submodule"
  git remote add -f $mname $murl
  git subtree add --prefix $mpath $mname $mbranch --squash
  git commit -a -m "$mname cleaned up"
  git fetch $murl $mbranch

endif

if ( $UPDATE_TPSCO65ISCBASE_GITSUBTREE ) then
  # tpsco65isc_base
  echo "updating 'tools/tpsco65isc_base' ..."
  set mpath=tools/tpsco65isc_base
  set mname=tpsco65isc_base
  set murl=ssh://git@gitlab.cern.ch:7999/tpsco/tpsco65isc/tpsco65isc_base.git
  set mbranch=16-dfmbufd16a-cell-does-not-exit-in-the-13t_dfm-lib
  git rm -r --cached $mpath
  rm -rf $mpath
  git commit -m "Removed $mpath submodule"
  git remote add -f $mname $murl
  git subtree add --prefix $mpath $mname $mbranch --squash
  git commit -a -m "$mname cleaned up"
  git fetch $murl $mbranch
endif

if ( $UPDATE_TMAKE_GITSUBTREE ) then
  # tmake
  echo "updating 'tools/tmake' ..."
  set mpath=tools/tmake
  set mname=tmake
  set murl=ssh://git@gitlab.cern.ch:7999/tmake/tmake.git
  set mbranch=master
  git rm -r --cached $mpath
  rm -rf $mpath
  git commit -m "Removed $mpath submodule"
  git remote add -f $mname $murl
  git subtree add --prefix $mpath $mname $mbranch --squash
  rm -rf tools/tmake/flows/tsmc*
  git commit -a -m "$mname cleaned up"
  git fetch $murl $mbranch
endif

if ( $UPDATE_TMRG_GITSUBTREE ) then
  # tmrg
  echo "updating 'tools/tmrg' ..."
  set mpath=tools/tmrg
  set mname=tmrg
  set murl=ssh://git@gitlab.cern.ch:7999/tmrg/tmrg.git
  set mbranch=master
  git rm -r --cached $mpath
  rm -rf $mpath
  git commit -m "Removed $mpath submodule"
  git remote add -f $mname $murl
  git subtree add --prefix $mpath $mname $mbranch --squash
  git commit -a -m "$mname cleaned up"
  git fetch $murl $mbranch
endif

if ( $UPDATE_TMAKE_FLOWKIT_GITSUBTREE ) then
  # tmake_tpsco65isc_flowkit
  echo "updating 'tools/tmake_tpsco65isc_flowkit' ..."
  set mpath=tools/tmake_tpsco65isc_flowkit
  set mname=tmake_tpsco65isc_flowkit
  set murl=ssh://git@gitlab.cern.ch:7999/tpsco/tpsco65isc/tmake_tpsco65isc_flowkit.git
  set mbranch=master
  git rm -r --cached $mpath
  rm -rf $mpath
  git commit -m "Removed $mpath submodule"
  git remote add -f $mname $murl
  git subtree add --prefix $mpath $mname $mbranch --squash
  git commit -a -m "$mname cleaned up"
  git fetch $murl $mbranch
endif
