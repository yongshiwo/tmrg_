# tpsco65isc_base repository

This repository holds the base to setup the TPSCo65ISC technology

This repo can be used in two ways:
- as a standalone repo for tech setup and analog design
- as a git submodule on your project

## To clone this repo (example is in CERN cluster)
```tcsh
mkdir -p /projects/TOWER65/devel65/V1.0Tests/workAreas/$USER/tpsco/tpsco65isc
cd /projects/TOWER65/devel65/V1.0Tests/workAreas/$USER/tpsco/tpsco65isc
git clone https://gitlab.cern.ch/tpsco/tpsco65isc/tpsco65isc_base.git
```

## To add this repo as a submodule
```tcsh
git submodule add ssh://git@gitlab.cern.ch:7999/tpsco/tpsco65isc/tpsco65isc_base.git <path>
```

## Getting started

It is recommended to use `csh`

To facilitate the bringup, a single entry point exists to setup the tool:
```csh
source setup_env.csh
```

This bring the GUI:

![Alt text](images/setup_env_gui.png)

The following options are available:
- '4M' metal stack
- '6M2Y' metal stack
- install python virtual environment
- initialize SOS
- load tools and PDK/DDK

`init_venv` will will create a python `venv` to keep track of the system variables.

`init_sos` will populate two ClioSoft SOS repositories:
- CERN_MIC_TJ65_COMMON
- CERN_MIC_TJ65_PDK

So your password will the prompt twice during setup.

With `load_tools+pdk` the system variables, modulesa and PDK/DDK are loaded the PDK/DDK system variables are echoed.

Example:
```
TPS_PDK_TECH=tps65isc
TPS_PDK_VER=pdk_tps65isc_4.7.0
TPS_DDK_VER=ddk_tps65isc_cds_2.0.1
TPS_PDK_VARIANT=
(...)
```

It is also possible to run the script without GUI
```
[venv] pevicent@lxmicp017 /projects/TOWER65/devel65/V1.0Tests/workAreas/pevicent/tpsco/tpsco65isc/tpsco65isc_base (8-add-pre-commit-hooks) > source setup_env.csh --help

Available options:
  [--help]                          : Prints this help dialog.
  [--nogui]                         : Disables GUI.
  [--6m2y,--4m]                     : Selects metal stack. default is 6m2y
  [--install_venv]                  : Launches installation virtual environment.
  [--init_sos]                      : Launches initialization of SOS workarea.
  [--load]                          : Loads the design tools and PDK variables.
```

## Getting started with analog flow
A template workspace is alredy provided in workfolder `workspace`. To get started and launch virtuoso:
```
cd workspace
virtuoso &
```
