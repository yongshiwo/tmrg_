.. _changelog:

Changelog
##########################

[1.1.0]
*********************************

Added
=================================

- Support for `struct` and `enum` SV constructs via `typedef`
- Support for structure and enumeration definition both inside and outside modules
- Support for structure and enumeration module ports
- Support for multiple dimensions in packed vectors and unpacked arrays
- Support for time precision specification in delays
- Support for `sync/async_set_reset` synthesis pragmas
- Support for unnamed gate instantiations
- Voted signals can be specified also via `assign` statements. This can be used to vote unpacked arrays.
- Test cases for the features above
- Test cases for reg initialization in declaration
- Test case for left-hand side concatenation with assign
- `Issue 80 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/80>`_ : Basic support for inline attributes
- Test case for `Issue 86 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/86>`_ 
- Test case class with comparison vs golden reference
- `Issue 83 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/83>`_ : pylint checks in CI
- `MR 174 <https://gitlab.cern.ch/tmrg/tmrg/-/merge_requests/174>`_ : extras (dependencies) definition for developers

Changed
=================================

- Rely on `pyparsing` dependency
- Object deepcopy is now *Pickle*-based
- Elaboration, Triplication and Formatting relies more heavily on named parsing results, instead of positional
- Improved reusability and modularity by removing and unifying redundant code
- Using objects instead of lists to ease code maintainability, readability and reusability
- Improved expressions readability
- Avoid import star syntax

Fixed
=================================

- `Issue 6 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/6>`_ : Reg with initial value is not supported
- `Issue 82 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/82>`_ : prevented crash on _is_enum_element
- `MR 175 <https://gitlab.cern.ch/tmrg/tmrg/-/merge_requests/175>`_ : various errors reported by pylint
- `Issue 86 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/86>`_ : wrong tmr error signal naming
- `Issue 88 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/88>`_ : end label now correctly placed
- `Issue 89 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/89>`_ : function declarations are not triplicated, return statement ends with semicolon
- `Issue 92 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/92>`_ : tbg crashes for modules with parameters

Deprecated
=================================

- `MR 179 <https://gitlab.cern.ch/tmrg/tmrg/-/merge_requests/179>`_ : psyco support

Removed
=================================

- Local copies of `pyparsing`.
- Mention of MIC cluster installation (not as it is not maintained anymore)
- Prune unnecessary imports

[1.0.0]
*********************************

Added
=================================

- Changelog
- Release script
- Limited support for SystemVerilog
- Verible in CI for SystemVerilog files
- Testcase for DFF with asynchronous reset when using SystemVerilog `always_ff` construct `Issue 50 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/50>`_ 
- Support for Verilog `param` construct in libraries
- `Issue 57 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/57>`_ : Support for Verilog attributes
- `MR 167 <https://gitlab.cern.ch/tmrg/tmrg/-/merge_requests/167>`_ : python-gitlab package to ubuntu20 docker

Changed
=================================

- Increased python recursion limit to 4000
- Fix the TMRG paper reference in the README file

Fixed
=================================

- `Issue 26 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/26>`_ : improved testing for `casez`/`casex` construct
- `Issue 25 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/25>`_ : SystemVerilog labelled `endmodule` construct support
- `Issue 28 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/28>`_ : SystemVerilog `logic` construct support
- `Issue 29 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/29>`_ : SystemVerilog `always_ff` construct support
- `Issue 31 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/31>`_ : SystemVerilog `always_comb` construct support
- `Issue 32 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/32>`_ : SystemVerilog `always_latch` construct support
- `Issue 33 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/33>`_ : SystemVerilog `import <package>::<parameter>` construct support
- `Issue 27 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/27>`_ : SystemVerilog `unique case` construct support
- `Issue 36 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/36>`_ : SystemVerilog testing using Verible
- `Issue 34 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/34>`_ : SystemVerilog `for` construct support
- `Issue 38 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/38>`_ : SystemVerilog `'0` construct on right-hand side support
- `Issue 43 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/43>`_ : SystemVerilog `int'()` cast construct in `for`-loop support
- `Issue 40 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/40>`_ : SystemVerilog `size`-definition of unpacked array construct support
- `Issue 41 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/41>`_ : SystemVerilog unpacked array construct in ports declaration support
- `Issue 42 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/42>`_ : SystemVerilog unpacked array of packed arrays in port definition construct support
- `Issue 44 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/44>`_ : SystemVerilog voting of unpacked array of packed arrays construct support
- `Issue 45 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/45>`_ : SystemVerilog localparam construct support
- `Issue 48 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/48>`_ : SystemVerilog genvar in for-loop was not correctly triplicated
- `Issue 47 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/47>`_ : SystemVerilog package parameter in module IO width support
- `Issue 46 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/46>`_ : SystemVerilog right-hand side cast to certain number of bits construct support
- `Issue 49 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/49>`_ : SystemVerilog right-hand side cast to certain number of bits construct support
- `Issue 53 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/53>`_ : SystemVerilog unpacked array of packed array as `localparam` construct support
- `Issue 52 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/52>`_ : Improved reproducibility across different systems
- `Issue 58 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/58>`_ : Expressions in case items are not output correctly
- `Issue 59 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/59>`_ : Blocking procedural assingment
- `Issue 60 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/60>`_ : TMRG silently ignores buf and similar primitives
- `Issue 62 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/62>`_ : Add support for integer parameter type
- `Issue 63 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/63>`_ : Add lifetime for functions
- `Issue 64 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/64>`_ : Add integer type for inline assignment
- `Issue 67 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/67>`_ : Add support for label after end statement
- `Issue 56 <https://gitlab.cern.ch/tmrg/tmrg/-/issues/56>`_ : TBG does not correctly recognises unpacked arrays as ports

Deprecated
=================================


Removed
=================================




