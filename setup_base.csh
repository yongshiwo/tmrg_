#!/bin/tcsh -e

# Argument parsings

set cern=0
set install=0
set uninstall=0
set update=0
set load=0
set venv=0

foreach i ( $* )
  if ("$i" == "cern" ) then
    set cern=1

  else if ("$i" == "install" ) then
    set install=1

  else if ("$i" == "update" ) then
    set update=1

  else if ("$i" == "load" ) then
    set load=1

  else if ("$i" == "venv" ) then
    set venv=1

  else
    echo "wrong argument"
    exit 1

  endif

end

# Recipe

if ($venv) then
  rm -rf venv
  python3 -m venv venv
  source venv/bin/activate.csh
  pip install --upgrade pip
  pip install --upgrade setuptools
  pip install pre-commit
  venv/bin/pre-commit install
endif

if ($cern) then
  source cern.modules.europractice.csh
endif

if ($install) then
  source setup_sos_pdk.csh
  source setup_sos_common.csh
endif

if ($uninstall) then
  rm -rf CERN_MIC_TJ65_PDK
  rm -rf CERN_MIC_TJ65_COMMON
endif

if ($update) then
  cd CERN_MIC_TJ65_PDK && soscmd update && cd -
  cd CERN_MIC_TJ65_COMMON && soscmd update && cd -
endif

if ($load) then
  source cern.tpsco65isc.variables.csh
endif
