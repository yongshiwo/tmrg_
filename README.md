# tmake - build system for fault-tolerant ASICs

*tmake* aims to be a tool useful in streamlining the design, implementation and verification of
fault-tolerant ASIC designs. It integrates the processes of tool-assisted triplication, simulations,
synthesis and place-and-route in a flexible process entirerly defined by mainfest files similar to
the common UNIX Makefiles.

# First steps
A few simple designs are included with tmake showcasing its capabilities. They can be found in
the `examples` directory. Have a look at their `manifest` files and issue `tmake` in order to get
started with the process of using it. A quick reference for the tool and its options is available
as a [cheat sheet](docs/cheatsheet/tmake_cheat_sheet.pdf).

# Installation
For compatibility with the microelectronics cluster environment, an installation into a python
virtual environment is recommended. The following command line can be used to install both tmake and
tmrg. 

```
python3 -m venv venv
source venv/bin/activate
mkdir tools && cd tools
git clone ssh://git@gitlab.cern.ch:7999/tmrg/tmrg.git
git clone ssh://git@gitlab.cern.ch:7999/tmake/tmake.git
pip install -e tmrg/
cd tmake/
git submodule update --init -- flows/tsmc65_flowkit  # adjust for the technology you want to use
cd ..
pip install -e tmake/
```

For support of cocotb test benches and the cocotb SEU injection framework, also execute:
```
pip install cocotb
git clone ssh://git@gitlab.cern.ch:7999/ADPLL/cocotb-seu-sim.git
pip install -e cocotb-seu-sim/
```

Now, everytime you login to your project, enable the virtual environment:
```
source venv/bin/activate
```

To leave the virtual environment, use:
```
deactivate
```

