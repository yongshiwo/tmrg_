# Quick Start
This chapter is supposed to provide new users with a quick run down of the most important features, glossing over technical details.

## Installation
*tmake* is hosted in a public [CERN Gitlab repository](https://gitlab.cern.ch/tmake/tmake/). The following basic commands will download and install *tmake* as well as the open source TMR insertion tool *tmrg* (which we will use to radiation-harden our first design later).

```
python3 -m venv venv
source venv/bin/activate
mkdir tools && cd tools
git clone ssh://git@gitlab.cern.ch:7999/tmrg/tmrg.git
git clone ssh://git@gitlab.cern.ch:7999/tmake/tmake.git
pip install -e tmrg/
pip install -e tmake/
cd ..
```

At this point, `tmake` should be ready to use. We can test this by simply invoking *tmake* in the current location:
```
$ tmake
[tmake] INFO	 tmake started
[tmake] ERROR	 Could not open file: /current/directory/manifest
[tmake] INFO	 No target specified.
...
```

*tmake* informs us that no manifest can be found: Our design intent is communicated to *tmake* using manifests, so we will have to continue by creating one to use *tmake*. For the moment, we will skip setting up any ASIC implementation flows, but will focus on TMR insertion and simulations.

## Example Design
As a trivial example, we will use an eight-bit counter plus its test bench. This example code is shipped with *tmake*, so copy it to the working directory now:

```
cp tools/tmake/example/counter_tsmc65/rtl/counter.v .
cp tools/tmake/example/counter_tsmc65/vrf/verilog/counter_verilog_test.v .
cp tools/tmake/example/counter_tsmc65/vrf/verilog/counterWrapper.v .
```

Look at these files. `counter.v` contains our design's RTL code - it's a rather simple up-counter. `counter_verilog_test.v` is our test bench, also written in plain verilog here for the sake of simplicity. `counterWrapper.v` is a wrapper around our RTL code. We need this wrapper for a simple reason: When we add TMR to our RTL code, its interfaces change (each port is replaced with multiple, redundant copies of itself). In order to re-use our test bench for both, we use this wrapper to adapt these interfaces within our test harness. This is a common design pattern in *tmake* and such wrappers can be easily generated using the *wrg* tool delivered with *tmrg*.

Now it's time to tell *tmake* about our design. Create a new file called *manifest*, and add the following contents:

```
from tmake import use, target, test

use("tmrg")
use("sim")
```

This first section imports some parts of the *tmake* API, in particular all the methods we'll use to tell it about our design intent. It then calls the `use` method, which tells *tmake* about the flow recipies we want to use. `tmrg` and `sim` are flow recipies that are shipped with *tmrg*, and they take care of TMR insertion (using *tmrg*) and simulation (using open source and commercial simulators) tasks. Continue the file as follows:

```
target(
    name="counter",
    top="counter",
    rtl_files=["counter.v"],
)
```

We now register a `target`, which in *tmake* corresponds to RTL units. Here we do the bare minimum: We assign an (arbitrary) name to our target (`counter`), we tell it about the top level verilog module name (`counter`), and we provide a list of RTL files. In this case, we only have a single file to list here. Files can be referenced either by their relative paths (relative to the location of the manifest) or using absolute paths. We now continue telling *tmake* about our verification files:

```
test(
    name="counter_test",
    target="counter",
    vrf_files=["counterWrapper.v", "counter_verilog_test.v"],
    default_sim="icarus",
)
```

Here, we define a single test for our design. Again, we first give our test a name (`counter_test`) we will use to invoke it. We tell tmake which `target` our `test` refers to, i.e. which DUT it exercises. Note that `target` here references the `counter` target we created earlier. We provide a list of verification files (which are our two Verilog files in this case. Finally, we provide the default simulator we want to use for this test, in this case Icarus Verilog. *tmake* also supports Cadence Xcelium (`xcelium`) and Incisive (`ius`), Mentor Questa (`questa`) and Synopsys VCS (`vcs`) ouf of the box. Feel free to put here whatever you have set up on your system.

That's all we need for a basic design. Design patterns and best practices for more complex designs and verification tasks can be found in the following sections. Below you can see a simple graphical representation of the design *tmake*, and how the two parts interact.

![Model of simple design](img/tutorial_design.svg)

Let's continue with actually running *tmake* to do something with our design. Invoke *tmake* without any arguments one more time.

```
$ tmake
[tmake] INFO	 tmake started
[tmake] INFO	 No target specified.
[tmake] INFO	 Available targets and associated tests:
[tmake] INFO	 - counter
[tmake] INFO	     - counter_test
```

As we can see, *tmake* has automatically read our manifest file and comprehended our design. Note how the test is listed below the target is has been assigned to. A manifest can contain as many targets or tests as you want, where there can be multiple tests per target. At this point, *tmake* will also have checked that all the files you have referenced in the manifest actually exist, so you will receive error messages if you e.g. introduce a typo anywhere in the list of files.

*tmake* continues to list some other interesting things:

```
[tmake] INFO	 Available rules:
[tmake] INFO	 - vrf
[tmake] INFO	 - impl
[tmake] INFO	 - impl-vrf
[tmake] INFO	 - tmr
[tmake] INFO	 - tmr-vrf
[tmake] INFO	 - tmr-impl
[tmake] INFO	 - tmr-impl-vrf
```

These are actually the rules that *tmake* can execute for a given target or test. You may be able to infer what these mean:

  * `vrf` refers to verification (i.e. simulation) flows
  * `impl` is for design implementation (i.e. synthesis and place-and-route) tasks
  * `tmr` is for redundancy insertion

As you can see, these rules can be chained, in order to execute them sequentially. For example, `tmr-impl-vrf` will add redundancy into our design (making it rad-hard), then go through an implementation flow, and finally launch a simulation of the resulting gate-level netlist. For the moment, let's stick with a very simple task, and just run a simulation.

```
$ tmake counter-vrf
[tmake] INFO	 tmake started
[tmake] INFO	 Autoselecting test counter_test for execution
[tmake] INFO	 Evaluating rule counter-vrf
[tmake] INFO	 Initially populating config directory from flow directory
Test finished.
counter_verilog_test.v:41: $finish called at 6425000 (1ps)
```

That was easy: We just ran a simulation, as evident from the message our test bench has produced ("Test finished.") - without having to fiddle with simulator invocation semantics, command line parameters, etc. You will notice that *tmake* automatically selected our `counter_test`, since it was the only one available. As soon as you have more than one, you have to specify the name of the test you want to run with the `-t` command line option:

```
$ tmake counter-vrf -t counter_test
```

If you have more than one simulator installed on the system you're running this, why not try another one? *tmake* supports the `-s` command line option to select a different simulator temporarily:

```
$ tmake counter-vrf -s xcelium
```

You will now see the (much more verbose) output from Cadence Xcelium, again without having to actually know how to invoke it - this is the part that *tmake* helps you out with here. If you want to know what it has done, feel free to take a look into the `verification` directory, in which the test was actually executed.

```
$ tree verification/
verification/
└── counter
    └── vrf
        └── counter_test
            ├── a.out
            └── run.py
```

We'll not go into details here how these files got here, but you will certainly notice the directory structure resembling the `target/rule/test/` combination we have specified, and you can take a look to see what was actually being done under the hood. Feel free to refer to a later section for the technical details *tmake* took care of here.

Let's continue and add some redundancy to our design. For this, we'll use the `tmr` rule. First, invoke it on its own, without trying to run a simulation:

```
$ tmake counter-tmr
[tmake] INFO	 tmake started
[tmake] INFO	 Evaluating rule counter-tmr
[tmake] INFO	 Initially populating config directory from flow directory
[tmake] INFO	 Expected output file implementation/counter/tmr/output/counterTMR.v does not exist, executing tmr.
[tmrg ] INFO	 Running tmrg
```

You see that *tmrg* was executed (note the last message in the log indicating its origin being *tmrg* itself). You can also see that its output files have ended up in `implementation/target/tmr/output/`. Each input RTL file generates an output file with the `TMR` suffix. You may inspect the file `counterTMR.v` that was generated in this case, to make sure it looks as expected from a counter with TMR.

As a final step for the moment, let's run a simulation with this triplicated design. For this, we use the `tmr-vrf` rule: This one will first execute a `tmr` step (as we just did), and then launch a simulation. Observe what happens when we invoke it:

```
$ tmake counter-tmr-vrf
[tmake] INFO	 Evaluating rule counter-tmr
[tmake] INFO	 Output files are up-to-date, not executing tmr.
[tmake] INFO	 Evaluating rule counter-tmr-vrf
Test finished.
counter_verilog_test.v:41: $finish called at 6425000 (1ps)
```

We can see that *tmake* first ran the `tmr` rule, but concluded that all output files are already up-to-date: This is another great feature of *tmake*: It will avoid invoking steps of your design flow that have already been executed. Only when you make a change to the input verilog files, the `tmr` step will need to be re-run. If you only change something in your test bench, no update is required - which allows you to iterate more quickly on simulations on larger designs, where running *tmrg* can take a long time. Still, you'll never accidentally forget to re-run *tmrg* when needed, since *tmake* checks if anything in the RTL has changed since its last execution.

As a second step, the `tmr-vrf` rule is executed, and again we see the output from our test bench informing us about a successful test finish. You might wonder how our `counterWrapper` will have known how to select the correct DUT now that we're running a simulation with TMR? Going back to the file, you'll see things like `ifdef TMR` and `ifdef NETLIST` being used to make this choice: *tmake* takes care of automatically invoking simulations with these defines whenever needed, so you can conditionally do SDF back-annotation at different stages of the design process.

A last thing you might want to know about: You can always clean up the results of rules executed by *tmake* using the `-c` (or `--clean`) command line option:

```
$ tmake counter-vrf -c
$ tmake counter-tmr -c
$ tmake counter-tmr-vrf -c
```

This is most of what you need to get going with simple designs of your own or when using *tmake* in existing projects. Feel free to continue reading to discover some of the other useful functionality it offers or for more technical explanations of what *tmake* does internally to make the designer's life easier.
