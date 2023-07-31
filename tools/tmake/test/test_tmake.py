import os
import pytest

@pytest.fixture(autouse=True)
def tmp_run_dir(monkeypatch, tmp_path):
    """Fixture running each test in an isolated, temporary directory"""
    monkeypatch.chdir(tmp_path)

class Tmake:
    def __init__(self, monkeypatch):
        self._monkeypatch = monkeypatch
    
    def run(self, arg_list=None):
        """Execute tmake main, verify it exits using sys.exit(), return exit code"""
        arg_list = arg_list or []
        self._monkeypatch.setattr("sys.argv", ["tmake"] + arg_list)

        from tmake.tmake import main as tmake_main
        with pytest.raises(SystemExit) as retval:
            tmake_main()
        return retval.value.code

@pytest.fixture
def tmake(monkeypatch):
    tmake_runner = Tmake(monkeypatch)
    yield tmake_runner

@pytest.fixture
def dummy_flows(tmp_run_dir):
    """Fixture to populate dummy flows"""
    flow_dir = "dummy_flows"
    os.mkdir(flow_dir)

    with open(os.path.join(flow_dir, "manifest"), "w") as flow_manifest:
        flow_manifest.write(
            """
from tmake import flow

flow(
    name="dummy_impl",
    rules=["impl"],
    corners=[("TC", "Typical Case")],
    work_dir="work",
    output_dir="output",
    run_cmd="run.sh"
)

flow(
    name="dummy_vrf",
    rules=["vrf"],
    simulators=[("stub", "Sample Simulator")],
    simulation_frameworks=[],
    work_dir="work",
    run_cmd="run.sh"
)
            """
        )

    # implementation flow template
    os.mkdir(os.path.join(flow_dir, "impl"))
    with open(os.path.join(flow_dir, "impl", "run.sh.tpl"), "w") as flow_run:
        flow_run.write(
            """
#!/bin/bash
mkdir output
touch output/${TMAKE_TOP}.v
touch output/${TMAKE_TOP}.sdf
touch output/${TMAKE_TOP}_tc.lib
            """
        )
    os.chmod(os.path.join(flow_dir, "impl", "run.sh.tpl"), 0o744)
    
    # verification flow template
    os.mkdir(os.path.join(flow_dir, "vrf"))
    with open(os.path.join(flow_dir, "vrf", "run.sh.tpl"), "w") as flow_run:
        flow_run.write(
            """
#!/bin/bash
            """
        )
    os.chmod(os.path.join(flow_dir, "vrf", "run.sh.tpl"), 0o744)

    

@pytest.fixture
def sample_target(tmp_run_dir, dummy_flows):
    with open("manifest", "w") as manifest:
        manifest.write(
            """
from tmake import load, use, target, test, env

load("dummy_flows")
use("tmrg")
use("dummy_impl")
use("dummy_vrf")

target(
    name="sample_target",
    top="sample",
    rtl_files=["sample.v"],
)

target(
    name="sample_target_2",
    top="sample",
    rtl_files=["sample.v"],
)

env(
    name="sample_test_env",
    vrf_files=["sample_tb.v"],
    default_sim="stub"
)
    
test(
    name="sample_test",
    target="sample_target",
    includes=["sample_test_env"]
)

test(
    name="sample_test",
    target="sample_target_2",
    includes=["sample_test_env"]
)

            """
        )
    with open("sample.v", "w") as verilog:
        verilog.write(
            """
            `timescale 1ns/1ps

            module sample();
            endmodule
            """
        )
    
    with open("sample_tb.v", "w") as verilog:
        verilog.write(
            """
            `timescale 1ns/1ps

            module sample_tb();
                sample sample();
            endmodule
            """
        )

def expect_in_stderr(capture, string):
    assert string in str(capture.readouterr())

def expect_not_in_stderr(capture, string):
    assert string not in str(capture.readouterr())

def expect_multiple_in_stderr(capture, expect=None, expect_not=None):
    expect = expect or []
    expect_not = expect_not or []
    stderr = str(capture.readouterr())

    for item in expect:
        assert item in stderr
    for item in expect_not:
        assert item not in stderr

def test_no_manifest(tmake, capfd):
    """Generate error message and return code without manifest"""
    assert not tmake.run()  # TODO / BUG: Why does tmake not return 1 when this error is encountered?
    expect_in_stderr(capfd, "Could not open file")

def test_empty_manifest(tmake, capfd):
    """No error with an empty manifest"""
    with open("manifest", "w"):
        pass
    assert not tmake.run()
    expect_not_in_stderr(capfd, "Could not open file")

def test_avail_rules_none(tmake, dummy_flows, capfd):
    """Tests available rules: no use statement"""
    with open("manifest", "w") as manifest:
        manifest.write(
            """
from tmake import load

load("dummy_flows")
            """
        )
    assert not tmake.run()
    expect_multiple_in_stderr(capfd, expect=[], expect_not=["tmr", "impl", "vrf"])

def test_avail_rules_tmr(tmake, dummy_flows, capfd):
    """Tests available rules: no use statement"""
    with open("manifest", "w") as manifest:
        manifest.write(
            """
from tmake import load, use

load("dummy_flows")
use("tmrg")
            """
        )
    assert not tmake.run()
    expect_multiple_in_stderr(capfd, expect=["tmr"], expect_not=["impl", "vrf"])

def test_avail_rules_impl(tmake, dummy_flows, capfd):
    """Tests available rules: no use statement"""
    with open("manifest", "w") as manifest:
        manifest.write(
            """
from tmake import load, use

load("dummy_flows")
use("dummy_impl")
            """
        )
    assert not tmake.run()
    expect_multiple_in_stderr(capfd, expect=["impl"], expect_not=["tmr", "vrf"])

def test_avail_rules_tmr_impl(tmake, dummy_flows, capfd):
    """Tests available rules: no use statement"""
    with open("manifest", "w") as manifest:
        manifest.write(
            """
from tmake import load, use

load("dummy_flows")
use("tmrg")
use("dummy_impl")
            """
        )
    assert not tmake.run()
    expect_multiple_in_stderr(capfd, expect=["tmr", "impl", "tmr-impl"], expect_not=["vrf"])

def test_avail_rules_tmr_impl_vrf(tmake, dummy_flows, capfd):
    """Tests available rules: no use statement"""
    with open("manifest", "w") as manifest:
        manifest.write(
            """
from tmake import load, use

load("dummy_flows")
use("tmrg")
use("dummy_impl")
use("dummy_vrf")
            """
        )
    assert not tmake.run()
    expect_multiple_in_stderr(capfd, expect=["tmr", "impl", "vrf", "tmr-vrf", "tmr-impl", "tmr-impl-vrf", "impl-vrf"])

def test_manifest_filename(tmake, capfd):
    """Check -m option searches for manifest in specified directory"""
    manifest_dir = "manifest_dir"
    os.mkdir(manifest_dir)

    with open(os.path.join(manifest_dir, "manifest"), "w"):
        pass
    assert not tmake.run(["-m", "manifest_dir"])
    expect_not_in_stderr(capfd, "Could not open file")

def test_sample_vrf(tmake, sample_target):
    """Run vrf rule on valid sample target"""
    assert not tmake.run(["sample_target-vrf"])

def test_sample_vrf_explicit_test(tmake, sample_target):
    """Run vrf rule on valid sample target"""
    assert not tmake.run(["sample_target-vrf", "-t", "sample_test"])

def test_sample_tmr(tmake, sample_target):
    """Run tmr rule on valid sample target"""
    assert not tmake.run(["sample_target-tmr"])
    assert os.path.exists(os.path.join("implementation", "sample_target", "tmr", "output", "sampleTMR.v"))

def test_sample_tmr_vrf(tmake, sample_target):
    """Run tmr-vrf dependency chain on valid sample target"""
    assert not tmake.run(["sample_target-tmr-vrf"])
    assert os.path.exists(os.path.join("implementation", "sample_target", "tmr", "output", "sampleTMR.v"))

def test_sample_impl(tmake, sample_target):
    """Run impl rule on valid sample target"""
    assert not tmake.run(["sample_target-impl"])
    assert os.path.exists(os.path.join("implementation", "sample_target", "impl", "output", "sample.v"))

def test_sample_impl_vrf(tmake, sample_target):
    """Run impl-vrf dependency chain on valid sample target"""
    assert not tmake.run(["sample_target-impl-vrf"])
    assert os.path.exists(os.path.join("implementation", "sample_target", "impl", "output", "sample.v"))

def test_sample_tmr_impl(tmake, sample_target):
    """Run tmr-impl dependency chain on valid sample target"""
    assert not tmake.run(["sample_target-tmr-impl"])
    assert os.path.exists(os.path.join("implementation", "sample_target", "tmr", "output", "sampleTMR.v"))
    assert os.path.exists(os.path.join("implementation", "sample_target", "tmr-impl", "output", "sampleTMR.v"))

def test_sample_tmr_impl_vrf(tmake, sample_target):
    """Run tmr-impl-vrf dependency chain on valid sample target"""
    assert not tmake.run(["sample_target-tmr-impl-vrf"])
    assert os.path.exists(os.path.join("implementation", "sample_target", "tmr", "output", "sampleTMR.v"))
    assert os.path.exists(os.path.join("implementation", "sample_target", "tmr-impl", "output", "sampleTMR.v"))

def test_update_required(tmake, sample_target):
    """Checks the 'is-an-update-required' logic on the tmr-impl flow by running tmake twice"""
    assert not tmake.run(["sample_target-tmr-impl", "-v"])
    assert os.path.exists(os.path.join("implementation", "sample_target", "tmr", "output", "sampleTMR.v"))
    assert os.path.exists(os.path.join("implementation", "sample_target", "tmr-impl", "output", "sampleTMR.v"))
    assert not tmake.run(["sample_target-tmr-impl"])
    assert os.path.exists(os.path.join("implementation", "sample_target", "tmr", "output", "sampleTMR.v"))
    assert os.path.exists(os.path.join("implementation", "sample_target", "tmr-impl", "output", "sampleTMR.v"))

def test_tmr_clean(tmake, sample_target):
    """Checks the 'clean tmr directory' functionality"""
    assert not tmake.run(["sample_target-tmr"])
    assert os.path.exists(os.path.join("implementation", "sample_target", "tmr", "output", "sampleTMR.v"))
    assert not tmake.run(["sample_target-tmr", "-c"])
    assert not os.path.exists(os.path.join("implementation", "sample_target", "tmr", "output", "sampleTMR.v"))

def test_impl_clean(tmake, sample_target):
    """Checks the 'clean implementation directory' functionality
    It is expected that only the outputs of tmr-impl are removed, not the ones of tmr
    """
    assert not tmake.run(["sample_target-tmr-impl"])
    assert os.path.exists(os.path.join("implementation", "sample_target", "tmr", "output", "sampleTMR.v"))
    assert os.path.exists(os.path.join("implementation", "sample_target", "tmr-impl", "output", "sampleTMR.v"))
    assert not tmake.run(["sample_target-tmr-impl", "-c"])
    assert os.path.exists(os.path.join("implementation", "sample_target", "tmr", "output", "sampleTMR.v"))
    assert not os.path.exists(os.path.join("implementation", "sample_target", "tmr-impl", "output", "sampleTMR.v"))

@pytest.fixture
def hier_target_files(tmp_run_dir, dummy_flows):
    """Create RTL files for a simple hierarchical test design"""
    with open("block.v", "w") as verilog:
        verilog.write(
            """
            `timescale 1ns/1ps

            module block();
            endmodule
            """
        )

    with open("top.v", "w") as verilog:
        verilog.write(
            """
            `timescale 1ns/1ps

            module top();
                block block();
            endmodule
            """
        )

@pytest.fixture
def hier_target_include_list(tmp_run_dir, hier_target_files, dummy_flows):
    """Manifest for hierarchical test design - include targets as 'list'.
    Supported for API compatibility (defaults to RTL version of all includes)."""
    with open("manifest", "w") as manifest:
        manifest.write(
            """
from tmake import load, use, target

load("dummy_flows")
use("tmrg")
use("dummy_impl")
use("dummy_vrf")

target(
    name="block",
    top="block",
    rtl_files=["block.v"],
)

target(
    name="top",
    top="top",
    includes=["block"],
    rtl_files=["top.v"],
)
            """
        )

def test_include_list(tmake, hier_target_include_list):
    """Checks manifests with a "list" in the include field are parsed correctly."""
    assert not tmake.run([])

@pytest.fixture
def hier_target_include_string(tmp_run_dir, hier_target_files, dummy_flows):
    """Manifest for hierarchical test design - type confusion in 'include' field.
    Used to exercise type checking"""
    with open("manifest", "w") as manifest:
        manifest.write(
            """
from tmake import load, use, target

load("dummy_flows")
use("tmrg")
use("dummy_impl")
use("dummy_vrf")

target(
    name="block",
    top="block",
    rtl_files=["block.v"],
)

target(
    name="top",
    top="top",
    includes="block",  # type confusion here
    rtl_files=["top.v"],
)
            """
        )

def test_include_string(tmake, capfd, hier_target_include_string):
    """Checks manifests with a "string" as the include field are correctly rejected."""
    assert tmake.run([])
    expect_in_stderr(capfd, "Target includes must be dict.")

@pytest.fixture
def hier_target_include_dict(tmp_run_dir, hier_target_files, dummy_flows):
    """Manifest for hierarchical test design - using dict to specify includes"""
    with open("manifest", "w") as manifest:
        manifest.write(
            """
from tmake import load, use, target

load("dummy_flows")
use("tmrg")
use("dummy_impl")
use("dummy_vrf")

target(
    name="block",
    top="block",
    rtl_files=["block.v"],
)

target(
    name="top",
    top="top",
    includes={"block": "rtl"},
    rtl_files=["top.v"],
)
            """
        )

def test_include_dict(tmake, hier_target_include_dict):
    """Checks manifests with a "dict" as the include field are correctly parsed."""
    assert not tmake.run([])

@pytest.fixture
def hier_target_include_dict_invalid(hier_target_include_dict):
    """Append invalid target definition to base manifest"""
    with open("manifest", "a") as manifest:
        manifest.write(
            """
target(
    name="top2",
    top="top",
    includes={"block": "invalid"},
    rtl_files=["top.v"],
)
            """
        )

def test_include_dict_invalid(tmake, capfd, hier_target_include_dict_invalid):
    """Invalid stage specification in includes dict should fail to parse"""
    assert tmake.run([])
    expect_in_stderr(capfd, "Unsupported stage")

@pytest.fixture
def hier_target_include_dict_impl(hier_target_include_dict):
    """Append impl target definition to base manifest"""
    with open("manifest", "a") as manifest:
        manifest.write(
            """
target(
    name="top2",
    top="top",
    includes={"block": "impl"},
    rtl_files=["top.v"],
)
            """
        )

def test_include_dict_impl(tmake, capfd, hier_target_include_dict_impl):
    """Expect post-implementation results for 'block' - should fail (not existing)"""
    assert tmake.run([])
    expect_in_stderr(capfd, "Unable to create impl library")

@pytest.fixture
def hier_target_include_dict_impl_skip(hier_target_include_dict):
    """Append impl target definition to base manifest"""
    with open("manifest", "a") as manifest:
        manifest.write(
            """
target(
    name="top2",
    top="top",
    includes={"block": "impl"},
    rtl_files=["top.v"],
    skip_on_include_errors=True,
)
            """
        )

def test_include_dict_impl_skip(tmake, capfd, hier_target_include_dict_impl_skip):
    """Expect post-implementation results for 'block'"""
    assert not tmake.run([])  # just parse manifest
    expect_in_stderr(capfd, "Cannot register target top2")
    assert not tmake.run(["block-impl"])  # run implementation flow
    expect_in_stderr(capfd, "Cannot register target top2")
    assert not tmake.run([])  # parse manifest - all targets should be registered now
    expect_not_in_stderr(capfd, "Cannot register target top2")

@pytest.fixture
def hier_target_include_dict_tmr_impl_skip(hier_target_include_dict):
    """Append impl target definition to base manifest"""
    with open("manifest", "a") as manifest:
        manifest.write(
            """
target(
    name="top2",
    top="top",
    includes={"block": "tmr-impl"},
    rtl_files=["top.v"],
    skip_on_include_errors=True,
)
            """
        )

def test_include_dict_tmr_impl_skip(tmake, capfd, hier_target_include_dict_tmr_impl_skip):
    """Expect post-implementation results for 'block'"""
    assert not tmake.run([])  # just parse manifest
    expect_in_stderr(capfd, "Cannot register target top2")
    assert not tmake.run(["block-tmr-impl"])  # run implementation flow
    expect_in_stderr(capfd, "Cannot register target top2")
    assert not tmake.run([])  # parse manifest - all targets should be registered now
    expect_not_in_stderr(capfd, "Cannot register target top2")
