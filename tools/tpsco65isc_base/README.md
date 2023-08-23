# tpsco65isc_base repository

This repository holds the scripts to
- Keep track and load the necessary tools at CERN
- Create and update SOS repositories, namely `common` and `pdk` at CERN

This repo can be used in two ways:
- as a git submodule on your project
- as a standalone repo for tech setup and analog design

## To close this repo
```tcsh
cd /projects/TOWER65/devel65/V1.0Tests/workAreas/$USER
git clone https://gitlab.cern.ch/tpsco/tpsco65isc/tpsco65isc_base.git
```

## To add this repo as a submodule
```tcsh
git submodule add ssh://git@gitlab.cern.ch:7999/tpsco/tpsco65isc/tpsco65isc_base.git <path>
```

## Getting started

This repository should be a submodule of your project or you can use as a starting point. It keeps tracks of the tool versions, PDK and COMMON repositories.
A working example is provided in https://gitlab.cern.ch/tpsco/tpsco65isc/examples/counter

To run everything at once, from a CERN MIC cluster machine, run

```tcsh
source setup_base.csh cern install load
```

The options:
```tcsh
- cern    : loads the latest europractice tools, defined in `cern.modules.europractice2023.csh`
- install : populates the ClioSoft SOS repositories, namely `CERN_MIC_TJ65_PDK` and `CERN_MIC_TJ65_COMMON`, and typically populates the latest release. A password prompt might appear.
- update  : updates the ClioSoft SOS repositories. A password prompt might appear.
- load    : loads the variables definitions from TPSCO65ISC technology. To be ran after `cern` and `install`
```

## Getting started with analog flow
A template workspace is alredy provided in workfolder `workspace`. To get started and launch virtuoso:
```
cd workspace
virtuoso &
```