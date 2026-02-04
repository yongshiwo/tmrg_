import os
import subprocess

import pytest


@pytest.fixture(autouse=True)
def tmp_run_dir(monkeypatch, tmp_path):
    """Fixture running each test in an isolated, temporary directory"""
    monkeypatch.chdir(tmp_path)


class CliExecutor:
    def __init__(self, monkeypatch, tool_name, main_function):
        self._monkeypatch = monkeypatch
        self._tool_name = tool_name
        self.main_function = main_function

    def __call__(self, arg_list=[]):
        self._args = [self._tool_name] + arg_list
        self._monkeypatch.setattr("sys.argv", self._args)
        with pytest.raises(SystemExit) as retval:
            self.main_function()
        return retval.value.code


def syntax_check(file_name, cmds=["iverilog", "verible-verilog-syntax"], common=False):
    """Checks the syntax with the cmds.
    By default the tools used are iverilog and verible.
    The tool should return 0 in case of success.
    By default this methods will append a placeholder for filename at the end of the
    command if not already present.
    If common is set, the tool automatically adds the common definitions (voter fanout
    to the list of files to syntax check).

    The method does assert if all the provided tools fail.
    """
    success = [False] * len(cmds)  # Init to failure
    errors = []
    for i, cmd in enumerate(cmds):
        if "%s" not in cmd.split():  # Add filename placeholder if not present
            cmd += " %s"
        if common:
            for cmn in ['../tmrg/common/fanout.v','../tmrg/common/voter.v']:
                cmd += " %s" % file_in_test_dir(cmn)
        p = subprocess.Popen((cmd % file_name).split(), stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        stdout, stderr = p.communicate()
        stdout = stdout.decode("utf8")
        success[i] = (not int(p.returncode)) and (not stdout)
        errors.append(
            "Syntax check failed for file: %s:\n" % file_name
            + "".join("    " + line for line in stdout.splitlines(True))
        )
    assert True in success, "\n\n".join(errors)


def equal_check(file_a, file_b, format_before=True):
    """Runs a diff between the two files a and b"""
    if format_before:
        format_file(file_a)
        format_file(file_b)
    cmd = "diff -b -B %s %s" % (file_a, file_b)
    p = subprocess.Popen(cmd.split(), stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    stdout, stderr = p.communicate()
    stdout = stdout.decode("utf8")
    success = (not int(p.returncode)) and (not stdout)
    errors = []
    errors.append(
        "Diff check failed for files: %s %s:\n" % (file_a, file_b)
        + "".join("    " + line for line in stdout.splitlines(True))
    )
    assert success, "\n\n".join(errors)


def format_file(file_name):
    """Formats the files using verible formatter"""
    cmd = "verible-verilog-format --inplace %s" % file_name
    p = subprocess.Popen(cmd.split(), stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    stdout, stderr = p.communicate()
    stdout = stdout.decode("utf8")
    success = (not int(p.returncode)) and (not stdout)
    errors = []
    errors.append("Failed formatting: %s:\n" % file_name + "".join("    " + line for line in stdout.splitlines(True)))
    assert success, "\n\n".join(errors)


#
# Helper functions
#


def assert_output_streams(
    capture,
    expect_stdout_empty=True,
    expect_stderr_empty=True,
    expect_in_stdout=[],
    expect_in_stderr=[],
    forbid_in_stdout=[],
    forbid_in_stderr=[],
):

    out, err = capture.readouterr()

    assert bool(out) ^ expect_stdout_empty, "stderr_lenght:%d stdout_lenght:%d" % (len(err), len(out))

    assert bool(err) ^ expect_stderr_empty, "stderr_lenght:%d stdout_lenght:%d" % (len(err), len(out)) + err

    for string in expect_in_stdout:
        assert string in out, "%s not in stdout" % (string)

    for string in expect_in_stderr:
        assert string in err, "%s not in stderr" % (string)

    for string in forbid_in_stdout:
        assert string not in out, "%s in stdout" % (string)

    for string in forbid_in_stderr:
        assert string not in err, "%s not in stderr" % (string)


def file_in_test_dir(file_name):
    return os.path.join(os.path.dirname(__file__), file_name)
