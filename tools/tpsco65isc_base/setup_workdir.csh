#!/bin/tcsh -e

# Populates a workdir in
# Maintained in https://gitlab.cern.ch/tpsco/tpsco65isc/tpsco65isc_base

# How to run:
#  ./setup_sos_pdk.csh [directory name] [relative_path=.]

setenv workdir $argv[1]

if ( $# == 2 ) then
  setenv workdir $argv[2]/$workdir
endif

if ( $# > 2 || $# < 1) then
    echo "*ERROR* Unexpected number of arguments '$#' '$argv'"
    exit 1
endif

if ( -d $workdir ) then
    echo "*WARN* '$workdir' folder already exists. Do nothing."
    exit 1
endif

mkdir -p $workdir
