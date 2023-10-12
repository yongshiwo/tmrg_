# Glossary
This documentation uses a few words with specific meaning in the context of *tmake*, which are briefly explained below:

**manifest**: File in which design intent (files, hierarchies, interactions between components, ...) is communicated to tmake.

**target**: Unit of RTL files, which can be used for implementation flows or used as a "DUT" in a verification context. Assumed to be a self-contained set of files without the need for extra run-time defines to work as intended. Is (optionally) linked to a set of **libraries** that can be used during simulation/implementation.

**library**: A bundle of files representing a library, useful in implementation and verification contexts. A library bundles both a simulation model (e.g. a gate-level netlist or a behavioral model) and timing and physical design information. Especially timing files might be required for each corner defined in the implementation **flow** used.

**flow**: A concrete implementation of parts of a **rule**. Currently, triplication, implementation and verification flows are supported. Comes with assumptions of input and output files, supported simulators (for verification flows), process corners (for implementation flows), and a **skeleton** implementation of this flow.

**skeleton**: A skeleton (or 'flow template') is a set of files that execute a flow and is delivered together with it. This **skeleton** is copied to the user working directory (= population) on first invocation of the corresponding **rule**, but can subsequently be modified/customized by the user.

**template**: A template file is any file provided in a **flow**'s `config` directory with a `.tpl` extension. In these files, *tmake* will replace special tokens (typically of the form `$TMAKE_XYZ`) with other information at execution-time of a rule. The result of the templating process ends up in the `implementation` or `verification` directory corresponding to the target/rule combination executed.

**rule**: Rules can be executed for individual targets, and correspond to subsequent steps of flows. `tmr`, `tmr-impl`, `tmr-impl-vrf` are all referred to as `rules`. The rules are executed according to the used **flow** selected for each step.

**environment / test**: Environments and test are *tmake*'s verification components. They are similar in that they bundle verification-related files (verilog, python, ...), directories, options, defines, simulator options, etc. Two differences exist: Tests are executable, environments are not. Also, environments can be inherited from (to create other environments or tests), while tests can not be inherited from. By composing tests of different environment components (base environment, DUT-variant specific environments, ...), reuse is increased and redundancy in **manifest**s is reduced.
