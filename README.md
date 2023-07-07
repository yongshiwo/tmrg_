# MOSAIX - MOnolithic Stitched Active pIXel

MOnolithic Stitched Active pIXel

# How to get started (CERN)

## Sanity checks

- Ensure you are using `tcsh` shell. Example:
```
[venv] pevicent@lxmicp012 /projects/TOWER65/devel65/V1.0Tests/workAreas/pevicent/MOSAIX/mosaix_rtl/cdslibs (repo_bringup) > echo $SHELL
/bin/tcsh
```

## Quick start:

Ensure you are in one of the working nodes before doing any work.
```
ssh -X lnxmic7
```

```tcsh
ssh -X lnxmic7
cd /projects/TOWER65/devel65/V1.0Tests/workAreas/$USER
mkdir -p MOSAIX
cd MOSAIX
git clone ssh://git@gitlab.cern.ch:7999/mosaix/mosaix_rtl.git # If you have SSH keys enabled
cd mosaix_rtl
source setup_env.csh
```

If you don't have SSH keys enabled, use the clove via HTTP below or generate the keys following the tutorial [here](https://www.tutorialspoint.com/gitlab/gitlab_ssh_key_setup.htm)
```
git clone https://gitlab.cern.ch/mosaix/mosaix_rtl.git
```

Follow the GUI to facilitate installation & loading of tools/PDK:

![image.png](./docs/readme/images/setup_env_gui.png)

The available steps are the following:
1. `install_venv`: Launches the installation virtual environment
2. `init_sos`    : Launches initialization of SOS workarea. Only populates the `workarea` and `CERN_MIC_TJ65_PDK` reference repo
1. `load_tools+pdk` : Loads the design tools and PDK variables.
1. `refresh_cdslib_symlinks` : Refreshes the symlinks between SOS and git repository

The Steps 1. & 2. should be executed only once.

Step 3. whenever a new shell is created.

Step 4. whenever a new cell is added and/or the symlinks need to be regenerated.

The same script can be called without gui by adding `--nogui`:
```
[venv] pevicent@lxmicp012 /projects/TOWER65/devel65/V1.0Tests/workAreas/pevicent/MOSAIX/mosaix_rtl (repo_bringup) > source setup_env.csh --nogui --help

Available options:
  [--nogui]           : Disables GUI.
  [--install_venv]    : Launches installation virtual environment.
  [--init_sos]        : Launches initialization of SOS workarea.
  [--load]            : Loads the design tools and PDK variables.
  [--cdslib_symlinks] : Refreshes the cdslib symlinks for gitlab & SOS integration.
  [--help]            : Prints this help dialog.

```

## Project's folder structure

The root folder should be called `MOSAIX` in your user's workspace. The MOSAIX's SOS is populated inside the `MOSAIX` folder.
```shell
pevicent@lnxmicv25 /projects/TOWER65/devel65/V1.0Tests/workAreas/pevicent/MOSAIX > tree -L 1
.
├── cdslibs                 # <- folder containing the project libraries
├── CERN_MIC_TJ65_COMMON    # <- reference project for CERN_MIC_TJ65_COMMON
├── CERN_MIC_TJ65_PDK       # <- reference project for CERN_MIC_TJ65_PDK
├── mosaix_rtl              # <- the folder containing this git repository
├── sos.log                 # <- SOS log file, not versioned
└── workspace               # <- workarea folder from where Virtuoso should be invoked

5 directories, 1 file
```

The git repository `mosaix_rtl` folder should never be checked-in on SOS.

![image.png](./docs/readme/images/SOSpic.png)

## Analog workflow guidelines

The 

```
[venv] pevicent@lxmicp012 /projects/TOWER65/devel65/V1.0Tests/workAreas/pevicent/MOSAIX > tree mosaix_rtl/cdslibs -L 2
mosaix_rtl/cdslibs
- sos                    <- where SOS is populated; all SOS libraries would appear here
    - CERN_MIC_TJ65_PDK  <- reference library to CERN_MIC_TJ65_PDK
    - sos.log            <- SOS log file, non versioned
- workspace              <- folder from where to invoke Virtuoso
    - cds.lib            <- managed file by git that contains all the project libraries
    - cds.priv.lib       <- private cds.lib, where the designer can make their developments without placing them in the main cds.lib
```

### Folder structure for analog designs
Example: library called `pixel_matrix`

- The OA library location should be: `mosaix_rtl/cdslibs/sos/<libName>/oa/<libName>`
- The library should be referenced to the tech library (not attched!)


![image.png](./docs/readme/images/image.png)

![image-1.png](./docs/readme/images/image-1.png)

This allows to place all necessary files, which belong to the library, in the same folder structure. Example below, where the OA lib, liberty files and RTL model live in the same folder structure:
```
[venv] pevicent@lxmicp012 /projects/TOWER65/devel65/V1.0Tests/workAreas/pevicent/MOSAIX/mosaix_rtl/cdslibs (repo_bringup) > tree -L 4 sos/pixel_matrix/
sos/pixel_matrix/
- liberty
  - pixel_matrix_max.lib
  - pixel_matrix_min.lib
  - pixel_matrix_skew1.lib
  - pixel_matrix_skew2.lib
  - pixel_matrix_typ.lib
- model
  - pixel_matrix.v
- oa
  - pixel_matrix
    - cdsinfo.tag
    - pixel_matrix
      - abstract
      - layout
      - schematic
      - symbol
   -tech.db
```

## Digital workflow guidelines
*TBD*

## Links of Interest:
- to be added

## Coding guidelines: pre-commit hooks are in place
1. Python: https://www.python.org/dev/peps/pep-0008/
1. Verilog/SystemVerilog: https://github.com/lowRISC/style-guides/blob/master/VerilogCodingStyle.md

## PDK documentation
- to be added

## Used tools / submodules:
1. [tmake](https://gitlab.cern.ch/tmake/tmake), documentation [here](https://cern.ch/tmake)
1. [tmrg](https://tmrg.web.cern.ch/tmrg/), documentation [here](https://cern.ch/tmrg)
1. SOS for OA library versioning, documentation [here](file:///cerneda/cliosoft/RHELx86/sos_7.05.p9_linux64/docs/help/index.htm), to be open from within CERN MIC cluster
1. tmake_tpsco65isc_flowkit for digital implementation [here](https://gitlab.cern.ch/tpsco/tpsco65isc/tmake_tpsco65isc_flowkit)
1. europractice tools management from [here](https://gitlab.cern.ch/tpsco/tpsco65isc/tpsco65isc_base)

