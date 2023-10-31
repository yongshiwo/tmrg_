# Slow Control

This directory contains all the collaterals related to MOSAIX slow control. Most of the collaterals are generated from the RDL description of address map. Following is the list of generated files:

1. `rtl/gen/*_regs.sv` : RTL for registers in the endpoint
2. `rtl/gen/*_endpoint.sv` : RTL for the endpoint
3. `rtl/gen/*_endpoint_inst.svh` : Include file which contains `endpoint` instantiation and the signal declarations
4. `../docs/gen/*_regs.md` : Register description documentation

If you want to add/modify/remove a register from one of the end-points, edit the corresponding rdl file under `rdl/` directory. More information on RDL syntax can be found in [SystemRDL 2.0 specification](https://www.accellera.org/images/downloads/standards/systemrdl/SystemRDL_2.0_Jan2018.pdf).

To re-generate all the collaterals run:
```
make -C $MOSAIX_GIT_ROOT/slow_control/scripts/
```
