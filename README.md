# MOSAIX - MOnolithic Stitched Active pIXel

MOnolithic Stitched Active pIXel

Documentation: https://cern.ch/mosaix
e-group for access: https://groups-portal.web.cern.ch/group/mosaix-doc-users/details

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

The following subchapter attempts to briefly describe the designed analog workflow.
All OA (open access) libraries are versioned in ClioSoft SOS.
The SOS repository is located in the root folder, `MOSAIX` and all project libraries should be stored inside `cdslibs` folder.

Virtuso should be invoked inside `workspace` folder in order to use the correct `cds.lib` file.

```shell
pevicent@lnxmicv25 /projects/TOWER65/devel65/V1.0Tests/workAreas/pevicent/MOSAIX > tree -L 2 workspace/
workspace/
├── cds.lib           # <- versioned cds.lib, holds all libraries related to the project
└── cds.priv.lib      # <- non-versioned cds.priv.lib, allows the user to define libraries that should not (yet) be part of the project's cds.lib

0 directories, 2 files
```

### Creation of a new library

Example: library called `pixel_matrix_example`

- The OA library location should be: `MOSAIX/cdslibs/<libName>/oa/<libName>`
- All testbench material should **NOT** be in the design library, but in a separate library: `MOSAIX/cdslibs/<libName>_tb/oa/<libName>_tb`
- The top cell of the library should have the same name as the library, example: library name: pixel_matrix_example; cell name: pixel_matrix_example
- The library should be referenced to the tech library (not attached!), see below for example using Virtuoso, where it is referenced to the tpsco65isc analog tech lib:

![image.png](./docs/readme/images/create_new_lib.png)

![image.png](./docs/readme/images/refTchLib.png)

![image.png](./docs/readme/images/say_yes_to_checkin.png)

This allows to place all necessary files, which belong to the library, in the same folder structure. Example below, where the design OA lib, testbench OA lib, liberty files and RTL model live in the same folder structure:

```shell
pevicent@lnxmicv25 /projects/TOWER65/devel65/V1.0Tests/workAreas/pevicent/MOSAIX > tree -L 4 cdslibs/pixel_matrix_example/
cdslibs/pixel_matrix_example/
├── liberty                              # <- folder containing all the liberty files for the digital implementation
│   ├── pixel_matrix_example_max.lib     # <- liberty file for the digital implementation
│   ├── pixel_matrix_example_min.lib     # <- liberty file for the digital implementation
│   ├── pixel_matrix_example_skew1.lib   # <- liberty file for the digital implementation
│   ├── pixel_matrix_example_skew2.lib   # <- liberty file for the digital implementation
│   └── pixel_matrix_example_typ.lib     # <- liberty file for the digital implementation
├── oa                                   # <- folder containing all the OA libs
│   ├── pixel_matrix_example             # <- folder containing the design OA lib
│   │   ├── cdsinfo.tag
│   │   ├── pixel_matrix_example
│   │   │   ├── abstract
│   │   │   ├── layout
│   │   │   ├── schematic
│   │   │   └── symbol
│   │   └── tech.db
│   └── pixel_matrix_example_tb          # <- folder containing testbench design OA lib
│       ├── cdsinfo.tag
│       ├── data.dm
│       └── pixel_matrix_example
│           ├── config
│           ├── maestro
│           └── schematic
├── doc                                   # <- folder containing documentation
│   ├── image1.png
│   └── pixel_matrix_example.md           # <- example on how documentation can be added, via zmd/md file
└── rtl
    └── pixel_matrix_example.v           # <- folder containing the RTL model

14 directories, 10 files
```

Once the library has been created, verify that it is correctly defined in the project's `cds.lib`. It might require manual editing:

```python
pevicent@lnxmicv25 /projects/TOWER65/devel65/V1.0Tests/workAreas/pevicent/MOSAIX > tail workspace/cds.lib
# Although we use 1.8V libraries, lib definition needs to be 3.3V
UNDEFINE IO_TPS65ISC_W60_NP_6M2Y_33V
DEFINE IO_TPS65ISC_W60_NP_6M2Y_33V ${CERN_MIC_TJ65_COMMON}/cdslibs/TPS65ISC_TPSCo_IO_LIB/W60_NP_6M2Y_18V_LIB/oa/IO_TPS65ISC_W60_NP_6M2Y_33V

# Project libraries
DEFINE pixel_matrix_example        cdslibs/pixel_matrix_example/oa/pixel_matrix_example
DEFINE pixel_matrix_example_tb     cdslibs/pixel_matrix_example/oa/pixel_matrix_example_tb

# KEEP THIS AT THE END, USED FOR PRIVATE DEVELOPMENTS #
SOFTINCLUDE cds.priv.lib

```

### SOS quick tutorial

There are 4 main actions: Create, Checkout, Checkin, Cancel


## Digital workflow guidelines

### Run simple example:

#### counter

This will list all available tests and targets:
```
cd counter
> tmake
  [tmake] INFO     tmake started
  [tmake] INFO     No target specified.
  [tmake] INFO     Available targets and associated tests:
  [tmake] INFO     - counter
  [tmake] INFO         - sanity_test
  [tmake] INFO     - counter_8T
  [tmake] INFO         - sanity_test
  [tmake] INFO     - counter_LVT_12T
  [tmake] INFO         - sanity_test
  [tmake] INFO     - counter_SLVT_12T
  [tmake] INFO         - sanity_test
  [tmake] INFO     - counter_LVT_13T
  [tmake] INFO         - sanity_test
  [tmake] INFO     - counter_SLVT_13T
  [tmake] INFO         - sanity_test
  [tmake] INFO     - counter_DFM_13T
  [tmake] INFO         - sanity_test
  [tmake] INFO     - counter_22T_33V
  [tmake] INFO         - sanity_test
  [tmake] INFO     Available rules:
  [tmake] INFO     - vrf
  [tmake] INFO     - impl
  [tmake] INFO     - impl-vrf
  [tmake] INFO     - tmr
  [tmake] INFO     - tmr-vrf
  [tmake] INFO     - tmr-impl
  [tmake] INFO     - tmr-impl-vrf
```

This will run the `counter`'s sanity test:
```
cd counter
tmake -t sanity_test counter_LVT_12T-vrf
```

This will copy the digital flow from `tmake` and execute the implementation using `LVT_12T` library:
```
cd counter
tmake counter_LVT_12T-impl
```

to use 8T:
```
cd counter
tmake counter_8T-impl
```

The flowkit status can be monitored by:
```
firefox counter/implementation/counter_LVT_12T/impl/work/reports/qor.html
```

To triplicate and implement the design
```
cd counter
tmake counter_LVT_12T-tmr-impl
```

To run VCD generation from counter test
```
cd counter
tmake counter_LVT_12T-impl-vrf -vo="-define VCD +access+r"
```

To run the power analysis it is required to specify the open access view to use in the analysis.
To run dynamic power analysis vectorbased it is required to generate the VCD file first. If the flow cannot find VCD file it will run a vectorless analysis.
```
cd counter
tmake counter_LVT_12T-impl -f -io="-db 'oa . counter opt_signoff_block_finish' -from ir_dynamic -enabled report_dynamic_ir"
```

### Cadence Flowtool

#### Hierarchy of the flow

By default flowtool runs with tmake on top:
```
cd counter
tmake counter_LVT_12T-impl
```

After tmake populates the files it is also possible to run the flowtool directly:
```
cd counter/implementation/counter_LVT_12T/impl/work
flowtool -file ../scripts/flow.yaml
```

It is also possible to use the tools (Genus, Innovus, Voltus, Tempus ...) within flowtool folder structure and execute just part of script or single commands:
```
cd counter/implementation/counter_LVT_12T/impl/work
innovus -stylus
```

#### Running part of the flow

When the flowtool is used without any parameters it will run the whole flow defined in flow.yaml:

```
tmake counter_LVT_12T-impl
```

However, it is possible to run only part of the flow. Here are some examples.

Running only part of the flow:
```
tmake counter_LVT_12T-impl -io="-flow synthesis"
```

Running until a specific step:
```
tmake counter_LVT_12T-impl -io="-to init_floorplan"
```

Running a specific step:
```
tmake counter_LVT_12T-impl -io="-from init_floorplan -to init_floorplan"
```

Have in mind that the same operations can be executed without tmake:
```
cd counter/implementation/counter_LVT_12T/impl/work
flowtool -file ../scripts/flow.yaml -flow synthesis
flowtool -file ../scripts/flow.yaml -to init_floorplan
flowtool -file ../scripts/flow.yaml -from init_floorplan -to init_floorplan
```

#### Modes of flow execution

Before running the actual flow it is possible to have a look on the list of steps that will be executed:
```
tmake counter_LVT_12T-impl -io="-predict verbose"
tmake counter_LVT_12T-impl -io="-predict summary"
tmake counter_LVT_12T-impl -io="-predict script"
```
The last command will present a complete list of commands that will be executed by the flow.

To have a log printed in the console during the flow:
```
tmake counter_LVT_12T-impl -io="-verbose"
```

To run in an interactive mode:
```
tmake counter_LVT_12T-impl -io="-interactive_run"
tmake counter_LVT_12T-impl -io="-interactive"
```
In the first case the tool will run the steps while in the second case the tool will open and do nothing.

To reset the flow and run it again:
```
tmake counter_LVT_12T-impl -io="-reset"
```

### Implementation folder

The CERN digital flow uses tmake. In order to speed up implementation, it is advised to work on the `/scratch` folder, as unlike the user's workarea, there is no versioning of this volume.

A script, `create_implementation_folder`, creates the `implementation` folder in scratch volume and generates a symbolic link. In order to cope with *multiple* targets inside each *implementation* folder, the correct syntax is as follow:
```
create_implementation_folder <target>
```
Example below:

```bash
pevicent@lxmicp021 /projects/TOWER65/devel65/V1.0Tests/workAreas/pevicent/MOSAIX/mosaix_rtl/right_endcap > ls -l
total 6
drwxr-x---. 4 pevicent mic-tower65    4 Nov 10 10:42 config/
-rw-r--r--. 1 pevicent mic-users   2192 Nov 12 09:37 manifest
drwxr-xr-x. 3 pevicent mic-users      5 Nov 12 10:19 rtl/
drwxr-x---. 4 pevicent mic-tower65    4 Nov 10 10:42 verification/
drwxr-x---. 3 pevicent mic-tower65    3 Nov  9 16:02 vrf/
```

```
pevicent@lxmicp021 /projects/TOWER65/devel65/V1.0Tests/workAreas/pevicent/MOSAIX/mosaix_rtl/right_endcap > create_implementation folder recfp
pevicent@lxmicp021 /projects/TOWER65/devel65/V1.0Tests/workAreas/pevicent/MOSAIX/mosaix_rtl/right_endcap > ls -l
total 7
drwxr-x---. 4 pevicent mic-tower65    4 Nov 10 10:42 config/
drwxr-xr-x. 2 pevicent mic-tower65    3 Nov 12 09:39 implementation/
-rw-r--r--. 1 pevicent mic-users   2192 Nov 12 09:37 manifest
drwxr-xr-x. 3 pevicent mic-users      5 Nov 12 10:19 rtl/
drwxr-x---. 4 pevicent mic-tower65    4 Nov 10 10:42 verification/
drwxr-x---. 3 pevicent mic-tower65    3 Nov  9 16:02 vrf/
pevicent@lxmicp021 /projects/TOWER65/devel65/V1.0Tests/workAreas/pevicent/MOSAIX/mosaix_rtl/right_endcap > ls -l implementation/
total 9
lrwxrwxrwx. 1 pevicent mic-tower65 120 Nov 12 09:39 recfp -> /cephfs/micscr02/scratch/pevicent/MOSAIX/right_endcap/implementation/recfp/20231112_093943-93-missing-single-mosaix-flow/
```

The `implementation/<target>` folder used by tmake now resides in the scratch volume, yielding a faster implementation runtime.
To keep track and segmentation of multiple implementation runs, the `date_hour` and `gitbranch` are added to the path at `create_implementation_folder` runtime.

### pack implementation folder for SOS

A script, `create_pack <folder_name>`, creates the a pack of data that can be committed onto SOS.
This allows the blob of data to be versioned without the need to version file-by-file. See image below:

![Alt text](docs/readme/images/sos-pack.png)

Run this from within the `MOSAIX/cdslibs` folder and create/commit after pack creation.

## Verification guidelines

This section is still a draft.

### Formal flows

The following workflows with Jasper gold are supported. Follow the links for further guidelines on how to use the flows.

1. [Formal fault injection and verification](mosaix/vrf/jasper/fsv/README.md)

## Documentation contribution guidelines

- The website for the documentation is located in https://www.cern.ch/mosaix
- Access is managed by e-group: `mosaix-doc-users`, users can register [here](http://simba3.web.cern.ch/simba3/SelfSubscription.aspx?userHasAccount=true&groupName=mosaix-doc-users)
- The documentation uses `MkDocs`, https://www.mkdocs.org
- Access to the documentation is done via e-group: `mosaix-doc-users`
- The documentation in folder [docs](/docs) and the entry point is [index.md](/docs/index.md)

### How to add documentation

There are two ways to add documentation:
- Via gitlab.cern.ch web IDE
- Via local editor

Both should always mean that a new branch should be created, a merge request created, reviewed, and accepteed ontho master.

It is possible to preview the documentation generated by the branch by editing the URL: `https://mosaix.docs.cern.ch/<branch_name>/index.html`

### How to add documentation and view in local machine
The script `make_doc` will generate the documentation and launch firefox in the local machine for preview.

## Links of Interest:
- https://webservices-portal.web.cern.ch
- https://groups-portal.web.cern.ch/group/mosaix-doc-users/details


## Coding guidelines: pre-commit hooks are in place
1. Python: https://www.python.org/dev/peps/pep-0008/
1. Verilog/SystemVerilog: https://github.com/lowRISC/style-guides/blob/master/VerilogCodingStyle.md

## PDK documentation

### CERN DFM documentation

is located [here](cad/TJ65_CERN_DFM_Manual_v0.2.pdf)

## Used tools / submodules:
1. [tmake](https://gitlab.cern.ch/tmake/tmake), documentation [here](https://cern.ch/tmake)
1. [tmrg](https://tmrg.web.cern.ch/tmrg/), documentation [here](https://cern.ch/tmrg)
1. SOS for OA library versioning, documentation [here](file:///cerneda/cliosoft/RHELx86/sos_7.05.p9_linux64/docs/help/index.htm), to be open from within CERN MIC cluster
1. tmake_tpsco65isc_flowkit for digital implementation [here](https://gitlab.cern.ch/tpsco/tpsco65isc/tmake_tpsco65isc_flowkit)
1. europractice tools management from [here](https://gitlab.cern.ch/tpsco/tpsco65isc/tpsco65isc_base)

## Add another institute
- The definitions to load tools are located in `tools/tpsco65isc_base/*.modules.europractice.csh` and this is specific to institute (CERN, IPHC, NIKHEF, ...)
- The sourcing of the right file is handled by `setup_env.csh`, depending on the host name

Example:
```
if ($HOST =~ *.cern.ch) then
  echo Found CERN cluster: $HOST
  set CLUSTER="cern"
endif
```
## Issue/Merge requeste templating

Templates are in place when creating. Please follow the suggested guidelines.
