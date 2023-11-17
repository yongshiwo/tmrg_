# Formal Fault Injection using Jasper FSV

This directory contains files necessary to perform formal fault injection. A comprehensive introduction to formal analysis and how jasper fsv works is beyond the scope of this README file.

For more information on jasper gold kindly refer to Cadence support pages.

## Quick Start
To setup Jasper:
```
cd $MOSAIX_GIT_ROOT/mosaix/vrf/jasper/
source setup.csh
```

To run the analysis:
```
cd $MOSAIX_GIT_ROOT/mosaix/vrf/jasper/fsv
jg -fsv
<In the GUI under File->TCL Scripts->Source... choose periphery.tcl>
```

To debug a failure:
1. Right click on the failing assertion
2. Choose visualize
