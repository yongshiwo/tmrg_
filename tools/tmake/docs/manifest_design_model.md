# Design Modeling
This section focuses on modeling design (RTL and implementation) related aspects using tmake.

## Targets
A manifest can define targets by means of the `target` command in the manifest. The full syntax of this command is:

```python
target(name, desc, includes, top, rtl_files, rtl_incdirs, libs)
```
These arguments have the following meaning:

  * `name` is the name of the target which will be used to refer to it from other parts of the manifest and on the command line
  * `desc` is a target description (mostly for documentation) - optional
  * `includes` is a list of other targets to be included (see following sections on hierarchical designs) - optional
  * `top` is the name of the top level entity in this target
  * `rtl_files` is a Python list of RTL files (typically verilog files only)
  * `rtl_incdirs` is a Python list of include directory paths (relative or absolute) - optional
  * `libs` is a Python list of tmake libraries - optional

## Manifest conventions
### File references
References to files or folders in manifests can be either as relative or absolute paths. *tmake* will store absolute paths as they are given. Relative paths are given 'relative to the manifest file they are used in', and are resolved to absolute paths on invocation of *tmake*, so downstream tools/scripts invoked within *tmake* rules only ever see absolute path names.

All file/folder names provided to *tmake* are checked to exist at invocation time. This ensures that no step of the flow fails due to e.g. typos in file names etc, even when downstream tools don't implement proper file sanitation themselves.

### Inheritance
Targets (and environments, presented later) can inherit some or all of their contents from other items of same type. This is controlled through a list of `includes`. These normally are lists referring to other `target`s/`env`s defined earlier. During inheritance, the 'old' `target`/`env` (listed in the include field) is the *parent*, and the newly generated `target`/`env` is referred to as the *child*. On encountering such a list, the inheritance follows very simple rules:

  * Parents in the `includes` list are processed in order of occurrence in this list.
  * For primitive (i.e. string) fields such as `top`:
    * If provided in the child, the value of the field in any parent is overwritten.
    * If the *child* provides no value, the (first encountered) *parent* value will be inherited.
  * For complex (i.e. lists/dicts) fields such as `rtl_files`, the *parent* and *child* lists will be merged:
    * Parent elements are inserted *before* child elements in the resulting list
    * Duplicates occurring in the merged list are removed
    * The order of elements in the parent/child lists are preserved.

Examples:
```
target(name="a", rtl_files=["a.v"])
target(name="b", rtl_files=["b.v"])
target(name="c", rtl_files=["c.v"], top="c")

target(name="abc", includes=["a", "b", "c"])
# target abc:
#   rtl_files = ["a.v", "b.v", "c.v"]
#   top = "c"

target(name="abcd", includes=["a", "b", "c"], rtl_files=["d.v"], top="d")
# target abcd:
#   rtl_files = ["a.v", "b.v", "c.v", "d.v"]
#   top = "d"
```

Results in a design like this, where target `abc` contains the RTL files specified within `a`, `b`, and `c`, with the top being inherited from `c` (since the child does not specify any override). In `abcd` again inherits the files, but adds `d.v` and overrides the `top` field to `d` as well.

![inheritance example](img/target_inherit.svg)

This interitance pattern makes composing larger designs from smaller RTL blocks quite simple, as we will see below.

## Hierarchical RTL designs
Using inheritance, larger designs can be split up into smaller units. This helps keep manifests small and modular, and additionally allows running simulation on smaller units of the design without having to repeat file lists multiple times.

Example:
```
target(name="fifo_dp", top="fifo_dp", rtl_files=["fifo_dp.v", "gray_counter.v"])
target(name="arbiter", top="arbiter", rtl_files=["arbiter.v"])

target(name="concentrator", top="my_top", rtl_files=["my_top.v"], includes=["fifo_dp", "arbiter"])
```

![hierarchical design](img/design_hierarchical.svg)

This example allows running simulations of the FIFO and the top level design, without having to repeat any file names:
```
$ tmake fifo_dp-vrf                # run functional RTL simulations on FIFO block
$ tmake concentrator-tmr-impl      # run TMR implementation of top level block
$ tmake concentrator-tmr-impl-vrf  # run gate level simulation
```

## Target pruning
*tmake* will automatically prune any targets that don't have a `top` defined after reading all manifests. Having such targets in a manifest can be useful for intermediate logical file groups that should not be simulated, but will later be composed into useful larger designs (e.g. to separate out a large logical unit consisting of many files). By having these targets removed, they will not be available on the *tmake* command line to execute. It will also not be possible to define *tests* referring to such targets, reducing the chance of user error.

## Libraries
*tmake* uses **lib** (short for library) definitions to model any non-RTL components of a design. Examples of such elements are standard cell libraries and macro blocks that have already gone through an implementation process. Such libraries need representations for both a use in simulations (typically a behavioral/gate level Verilog model) and in implementation flows (typically physical and timing information). As such, the **lib** construct has the following syntax:

```
lib(name, desc, v_files, v_files_tmr, v_incdirs, lib_files, layout_info, si_files)
```

These arguments have the following meaning:

  * `name` is the name of the library which will be used to refer to it from other parts of the manifest
  * `desc` is a library description (mostly for documentation) - optional
  * `v_files` is a list of files that represent/model the library during simulations (non-synthesizable Verilog)
  * `v_files_tmr` can be an (optional) representation of this library that will only be passed through `tmr` steps. This field exists to work around limitations in the popular *tmrg* tool. A simplified version of the model can be created and passed (only) to *tmrg* (or whatever other tool used in the `tmr` flow) using this field. - optional, might be deprecated in future releases
  * `lib_files` is a dictionary containing one Liberty file for each corner defined in the `impl` flow used. Example: `{"TT": "block_tt.lib", "SS": "block_ss.lib", "FF": "block_ff.lib"}`. These files will be passed to implementation flows to communicate timing information.
  * `layout_info` is used to link physical (layout) information for use during implementation. Can either link to a single LEF file or a single folder containing an OpenAccess library. - Optional. LEF-based flows are not recommended.
  * `si_files` is used for additional SI-related (cdb) library information. Optional and deprecated, maintaned only for backwards-compatibility.

Which components of this definition will be used in different rules varies:

  * When `vrf` flows are executed, `v_files` will be passed and `lib_files`, `layout_info`, `si_files` are ignored.
  * When `impl` flows are executed, only `lib_files`, `layout_info` and `si_files` are used.
  * When `tmr` flows are executed, only `v_files` are used by default. If given, `v_files_tmr` is used instead.

