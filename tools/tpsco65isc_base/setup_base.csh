#!/bin/tcsh

# Argument parsings

set cluster=""
set install=0
set uninstall=0
set update_sos=0
set load_modules=0
set load_tech=0
set venv=0

foreach i ( $* )

  if ("$i" == "install" ) then
    set install=1

  else if ("$i" == "update_sos" ) then
    set update_sos=1

  else if ("$i" == "load_modules" ) then
    set load_modules=1

  else if ("$i" == "load_tech" ) then
    set load_tech=1

  else if ("$i" == "venv" ) then
    set venv=1

  else
    echo "wrong argument"
    exit 1

  endif
end

# Find out in which institute the script is being called

if ($HOST =~ *.cern.ch) then
  echo Found CERN cluster: $HOST
  set cluster="cern"
endif

if ($HOST =~ *.in2p3.fr) then
  echo Found IPHC cluster: $HOST
  set cluster="iphc"
endif


if ($venv) then
  rm -rf venv
  python3 -m venv venv
  source venv/bin/activate.csh
  pip install --upgrade pip
  pip install --upgrade setuptools
  pip install pre-commit
  venv/bin/pre-commit install
endif

if ($load_modules) then
  source $custer.modules.europractice.csh
endif

if ($install) then
  source setup_sos_pdk.csh
  source setup_sos_common.csh
endif

if ($uninstall) then
  rm -rf CERN_MIC_TJ65_PDK
  rm -rf CERN_MIC_TJ65_COMMON
endif

if ($update_sos) then
  cd CERN_MIC_TJ65_PDK && soscmd update && cd -
  cd CERN_MIC_TJ65_COMMON && soscmd update && cd -
endif

if ($load_tech) then
  source tpsco65isc.variables.csh
endif
