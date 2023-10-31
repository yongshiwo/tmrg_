# Gigabit Wireline Transmitter Power Supply Immune (GWT PSI)

The block is comprised of 
- digital interface unit and
- analog unit.

This directory contains synthesisable RTL of the digital interface, behavioral RTL models of the analog unit, self-checking testbench, as well as synthesis and implementation scripts.

## Source code structure

### Directory structure

```
gwt_psi
├── imp        # implementation scripts
├── inc        # Verilog header files
├── liberty    # Liberty files
├── model      # behavioral RTL models
├── rtl        # synthesisable RTL
├── vrf        # testbenches
├── config.mk  # RTL simulation configuration file
├── Makefile   # RTL simulation automation file
├── manifest
└── readme.md
```

### Design structure

`inc/ni_generic_defines.vh` - Verilog header file with global constants.

`rtl/ni_gwt_psi_m.v` - design top.

`rtl/ni_digital_if_m.v` - digital interface unit.

`model/Analog_unit_PSI_1_VG.sv` - analog unit.

`vrf/verilog/ni_gwt_psi_tb.sv` - self-checking testbench for the design top.

## RTL simulation

Simulation is base on the Make automation tool. The automation consists of the following files:

- `config.mk` - configuration file, which defines source files list, paths, module name of the simulated testbench.
- `Makefile` - specifies how to run the simulation.

Example:

```
make run_gui
```