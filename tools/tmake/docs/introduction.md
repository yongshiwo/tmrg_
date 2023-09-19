# Introduction
The ASIC design process in the HEP community is driven by the need for radiation-hardened circuit
implementations. *tmake* was conceived as a tool used to partially automate the design flow of
digital circuits utilizing triple-modular redundancy (TMR) as a means of radiation hardening.

## Scope, Motivation and Features
tmake is intended to automate many aspects the ASCI design process from RTL code to physical
implementation. It offers support for both unhardened and hardened designs easily,
which facilitates evaluating the penalties (power, area, speed, ...) associated with triplication.
The triplication process itself is provided by an external tool (such as *tmrg*), which are fully
integrated into the *tmake* workflow. Simulations are possible to run for each step along the design
flow: using RTL code, triplicated RTL code, post-synthesis and post-place-and-route. The
support for multiple simulators (from open source simulators for small simulations up to commercial
simulators with UVM support) allows optimal use of available resources (licenses, CPU power),
especially when also applying *tmake* in automated regression testing.

## Theory of Operation
*tmake* is built upon a small set of fundamental concepts, which allow the user to quickly start
simulating their first designs, while also allowing them to dynamically scale them to larger
projects.

Generally, *tmake* follows instructions provided in manifest files. These manifest files are simple
text files called `manifest`. Manifests can describe both the design and verification information
(functional units, hierarchies, test cases) as well as how stages of the design flow are
implemented (simulator support, synthesis scripts, ...). Any user manifest needs to specify which
workflow definitions to use. Included in *tmake* are a set of flow definitions already supporting
triplication, synthesis and a full place-and-route workflow.

*tmake* operates on user-provided `target-rule` combinations. A target resembles any design component
(anything from a sub-subcomponent to a full chip design), while a rule specifies which action to
execute. An overview of available rules and their dependency chains can be seen below.

![tmake rules](img/tmake_rules.svg)

*tmake* automatically takes care of dependency tracking in a similar fashion as the well-known GNU
Make does: Whenever a rule has dependencies which are not yet fulfilled, all dependent rules will be
executed first. For example, instructing *tmake* to run a post-synthesis netlist simulation of a
triplicated design requires the triplication process itself to have completed and also a successful
synthesis to be executed if these steps have not been done before. In a similar fashion, it detects
whenever source files for a specific target have been updated and reruns the required parts of the
design flow according to the specified rules.
*tmake* keeps track of the expected artifacts of each build step and detects if any step did not
produce all the files required for the next one.

On first invocation of a `target-rule` pair, a `config` folder is populated with templates of the
flow steps to be executed. This folder can be put under version control and the templates can be
edited to customize each part of the flow. For each following invocation, *tmake* reads the contents
of this folder and fills any template files.
For implementation targets (triplication, synthesis, place-and-route), the results of this process
end up in a folder called `implementation` in the same directory as the corresponding manifest. For
simulation targets, the results instead end up in a directory called `work`, which is always located
in the current working directory. This separation allows running multiple simulations of the same
target in parallel (for example in a batch system) while avoiding filename conflicts. During the
templating step, tmake substitutes a given set of variables with contents from the manifest.

In this way, it guarantees that any part of the flow can still be fully customized (think
place-and-route scripts), while keeping information about the target definitions (file names,
include directories) centralized in the `manifest` file.
