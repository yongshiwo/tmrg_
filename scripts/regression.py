#!/usr/bin/env python
import logging
from optparse import OptionParser
import time
import os
import getpass
import socket
import errno
from subprocess import Popen, list2cmdline

# pylint: skip-file

# slow_control compilation tests
slow_control_endpoints_compilation_tests = []
for sc_endpoint in [
    f.split(".")[0]
    for f in os.listdir(os.path.join(os.getenv("MOSAIX_GIT_ROOT"), "slow_control/rdl"))
]:
    slow_control_endpoints_compilation_tests.append(
        {
            "dir": "slow_control",
            "cmd": "tmake -t debug_test " + sc_endpoint + "_endpoint-vrf",
            "simulator_options": {"icarus": "-g2012", "questa": "-mfcu"},
            "info": sc_endpoint + "_endpoint compilation test",
        },
    )
    # missing TMR tests, to be added with https://gitlab.cern.ch/mosaix/mosaix_rtl/-/merge_requests/32

tests = {
    "generic": [
        {
            "dir": "counter",
            "cmd": "tmake -t sanity_test counter-tmr-vrf",
            "simulator_options": {"icarus": "-g2012", "questa": "-mfcu"},
            "info": "counter example",
        },
    ],
    "fifo_collection": [
        {
            "dir": "fifos_collection/CW_fifo_s1_sf",
            "cmd": "tmake -t CW_fifo_s1_sf_sanity_check_LVT_12T CW_fifo_s1_sf_LVT_12T-vrf",
            "simulator_options": {"icarus": "-g2012", "questa": "-mfcu"},
            "info": "CW_fifo_s1_sf sanity test",
        },
        {
            "dir": "fifos_collection/scfifo_ff",
            "cmd": "tmake -t ff-based_fifo_test scfifo_ff-vrf",
            "simulator_options": {"icarus": "-g2012", "questa": "-mfcu"},
            "info": "scfifo_ff sanity test",
        },
        {
            "dir": "fifos_collection/scfifo_lat",
            "cmd": "tmake -t lat-based_fifo_test scfifo_lat-vrf",
            "simulator_options": {"icarus": "-g2012", "questa": "-mfcu"},
            "info": "scfifo_lat sanity test",
        },
        # missing tmr test, to the chosen FIFO
    ],
    "lec": [
        {
            "dir": "left_endcap",
            "cmd": "tmake -t sanity_test lec_rtl-vrf",
            "simulator_options": {
                "icarus": "-g2012",
                "questa": "-mfcu",
            },
            "info": "LEC sanity test",
        },
        {
            "dir": "left_endcap/gwt_psi",
            "cmd": "tmake -t sanity_test gwt_psi-vrf",
            "simulator_options": {
                "icarus": "-g2012",
                "questa": "-mfcu",
            },
            "info": "GWT-PSI sanity test test",
        },
        {
            "dir": "left_endcap/high_speed_channel",
            "cmd": "tmake -t compilation_test hsch_rtl-vrf",
            "simulator_options": {
                "icarus": "-g2012",
                "questa": "-mfcu",
            },
            "info": "High-speed-channel compilation test",
        },
        {
            "dir": "left_endcap/lpgbtlink",
            "cmd": "tmake -t compilation_test lpgbtlink_tx-vrf",
            "simulator_options": {
                "icarus": "-g2012",
                "questa": "-mfcu",
            },
            "info": "lpgbtlink-tx compilation test",
        },
        # missing tmr test
    ],
    "rec": [
        {
            "dir": "right_endcap",
            "cmd": "tmake -t compilation_test rec-vrf",
            "simulator_options": {"icarus": "-g2012", "questa": "-mfcu"},
            "info": "REC compilation test",
        },
        # missing tmr test
    ],
    "slow_control": [
        # Add other tests here
    ]
    + slow_control_endpoints_compilation_tests,
    "periphery": [
        {
            "dir": "periphery",
            "cmd": "tmake periphery-tmr-vrf -t physics_data_test.medium",
            "simulator_options": {"icarus": "-g2012", "questa": "-mfcu"},
            "info": "physics test of periphery; medium hit rate; triplicated",
        },
    ],
    "rsu": [
        {
            "dir": "rsu",
            "cmd": "tmake sensor_tile_rtl-vrf -t sanity_test",
            "simulator_options": {"icarus": "-g2012", "questa": "-mfcu"},
            "info": "sensor tile sanity test",
        },
        {
            "dir": "rsu",
            "cmd": "tmake rsu_rtl-vrf -t sanity_test",
            "simulator_options": {"icarus": "-g2012", "questa": "-mfcu"},
            "info": "rsu sanity test",
        },
    ],
    "mosaix": [
        {
            "dir": "mosaix",
            "cmd": "tmake -t sanity_test smosaix_rtl-vrf",
            "simulator_options": {"icarus": "-g2012", "questa": "-mfcu"},
            "info": "smosaix_rtl (1x RSU) sanity_test",
        },
        {
            "dir": "mosaix",
            "cmd": "tmake -t sanity_test mosaix_rtl-vrf",
            "simulator_options": {"icarus": "-g2012", "questa": "-mfcu"},
            "info": "mosaix_rtl (12x RSU) sanity_test",
        },
    ],
    "uvm": [
        {
            "dir": "mosaix",
            "cmd": "tmake -t AliveTest sensor_tile_rtl-vrf",
            "supported_simulators": ["xcelium"],
            "simulator_options": {},
            "info": "Tile AliveTest (UVM) - only checks elaboration of UVM content",
        },
        {
            "dir": "mosaix",
            "cmd": "tmake -t AliveTest lec_rtl-vrf",
            "supported_simulators": ["xcelium"],
            "simulator_options": {},
            "info": "LEC AliveTest (UVM) - only checks elaboration of UVM content",
        },
        {
            "dir": "mosaix",
            "cmd": "tmake -t AliveTest mosaix_rtl-vrf",
            "supported_simulators": ["xcelium"],
            "simulator_options": {},
            "info": "mosaix AliveTest (UVM) - only checks elaboration of UVM content",
        },
        {
            "dir": "mosaix",
            "cmd": "tmake -t ReadoutAliveTest lec_rtl-vrf",
            "supported_simulators": ["xcelium"],
            "simulator_options": {},
            "info": "LEC ReadoutAliveTest (UVM) - checks if LEC uplink BFM can lock",
        },
        # {
        #    "dir": "mosaix",
        #    "cmd": "tmake -t RandRegTest mosaixRtl-vrf",
        #    "supported_simulators": ["xcelium"],
        #    "simulator_options": {},
        #    "info": "MOSS RandRegTest (UVM)",
        # },
    ],
}


def cpu_count():
    """Returns the number of CPUs in the system"""
    num = 1
    try:
        num = os.sysconf("SC_NPROCESSORS_ONLN")
    except (ValueError, OSError, AttributeError):
        pass
    return num


def mkdir_p(path):
    try:
        os.makedirs(path)
    except OSError as exc:  # Python >2.5
        if exc.errno == errno.EEXIST and os.path.isdir(path):
            pass
        else:
            raise


def isAnyWarningPresent(fname):
    f = open(fname)
    warning = False
    try:
        for l in f.readlines():
            if l.find("ncelab: *W") >= 0:
                warning = True
                break
            elif l.find("ncvlog: *W") >= 0:
                warning = True
                break
    except UnicodeDecodeError as e:
        logging.warning("%s while parsing '%s'", str(e), fname)
    f.close()
    return warning


def genDirName(workdir, runno, cmd, dirName):
    scmd = cmd.split()
    info_str = ""
    for scmds in scmd:
        info_str = (
            info_str
            + scmds.replace(" ", "_")
            .replace("-", "_")
            .replace('"', "")
            .replace("=", "")
            + "_"
        )
    return os.path.join(workdir, "%03d_%s_%s" % (runno, dirName, info_str))


def executeTests(tests, max_task, multidir=False, zeroWarnings=False):
    if not tests:
        logging.error("Nothing to run")
        return -1  # empty list

    for test in range(len(tests)):
        tests[test]["proc"] = None

    def done(p):
        return p.poll() is not None

    def success(p):
        return p.returncode == 0

    def fail():
        sys.exit(1)

    def active_processes(tests):
        cnt = 0
        for t in range(len(tests)):
            p = tests[t]["proc"]
            if p and not done(p):
                cnt += 1
        return cnt

    def processes_to_run(tests):
        cnt = 0
        for t in range(len(tests)):
            p = tests[t]["proc"]
            if not p and not "error" in tests[t]:
                cnt += 1
        return cnt

    odir = "logs"
    mkdir_p(odir)

    processes = []
    start = time.time()
    wd = "regression"

    while True:
        display_status_bar = False
        while (processes_to_run(tests) > 0) and (active_processes(tests) < max_task):
            for test in range(len(tests)):
                if not tests[test]["proc"] and not "error" in tests[test]:

                    if multidir:
                        _dir = os.path.join(
                            os.path.abspath(os.getcwd()),
                            genDirName(
                                workdir=wd,
                                runno=test,
                                cmd=" ".join(tests[test]["cmd"]),
                                dirName=tests[test]["dir"],
                            ),
                        )
                        mkdir_p(_dir)
                        logging.info("")
                        logging.debug("Creating rundir '%s'" % _dir)
                        manifest = "%s" % os.path.join(
                            os.path.abspath(os.getcwd()), tests[test]["dir"]
                        )
                        _cmd = tests[test]["cmd"]
                        _cmd.append("--vrf-dir")
                        _cmd.append(_dir)
                    else:
                        _dir = os.path.join(
                            os.path.abspath(os.getcwd()), tests[test]["dir"]
                        )
                        _cmd = tests[test]["cmd"]
                    _info = tests[test]["info"]
                    fname = os.path.join(odir, "%02d.txt" % test)
                    logging.info(
                        "[%02d] [ ] Starting %-60s    (%s) "
                        % (test, "'" + " ".join(tests[test]["cmd"]) + "'", _info)
                    )
                    logging.debug("[%02d] dir : %s" % (test, _dir))
                    logging.debug("[%02d] cmd : %s" % (test, " ".join(_cmd)))
                    logging.debug("[%02d] info: %s" % (test, _info))
                    logging.debug("[%02d] log : %s" % (test, fname))
                    logging.debug("")
                    tests[test]["fname"] = fname
                    tests[test]["file"] = open(fname, "w")
                    tests[test]["start"] = time.time()
                    tests[test]["file"].write("# dir : %s\n" % _dir)
                    tests[test]["file"].write("# cmd : %s\n" % (" ".join(_cmd)))
                    tests[test]["file"].write("# info: %s\n" % _info)
                    tests[test]["file"].write("# log : %s\n" % fname)
                    tests[test]["file"].write("\n")
                    tests[test]["file"].flush()
                    try:
                        tests[test]["proc"] = Popen(
                            _cmd,
                            cwd=tests[test]["dir"],
                            stdout=tests[test]["file"],
                            stderr=tests[test]["file"],
                        )
                        display_status_bar = True
                    except OSError as e:
                        tests[test]["error"] = str(e)
                        logging.error("[%02d] %s" % (test, str(e)))
                    break  # for loop

        # end while

        if active_processes(tests) == 0 and processes_to_run(tests) == 0:
            logging.info("Done")
            break
        else:
            time.sleep(0.05)
            for test in range(len(tests)):
                if (
                    tests[test]["proc"]
                    and done(tests[test]["proc"])
                    and tests[test]["file"]
                ):
                    code = tests[test]["proc"].returncode
                    tests[test]["runtime"] = time.time() - tests[test]["start"]
                    status = "OK"
                    if code:
                        status = "FAIL"
                    logging.info(
                        "[%02d] [#] Finished %-60s %s (exit code:%d, runtime:%.2f)"
                        % (
                            test,
                            "'" + " ".join(tests[test]["cmd"]) + "'",
                            status,
                            code,
                            tests[test]["runtime"],
                        )
                    )
                    tests[test]["file"].write(
                        "\n# Run time : %.3f\n" % tests[test]["runtime"]
                    )
                    tests[test]["file"].write("# Exit code: %.3f\n" % code)

                    tests[test]["file"].close()
                    tests[test]["file"] = None
                    display_status_bar = True
            # if done(p):
            # if success(p):
            # logging.info("Return code %d"%p.returncode)
            # processes.remove(p)
            # else:
            # logging.info("Process failed (return code %d)"%p.returncode)

        if display_status_bar:
            s = "["
            for j in range(len(tests)):
                if tests[j]["proc"]:
                    if done(tests[j]["proc"]):
                        code = tests[j]["proc"].returncode
                        if code:
                            s += "x"
                        else:
                            s += "O"
                    else:
                        s += "~"
                else:
                    s += " "
            s += "]"
            logging.info(s)

    logging.debug("")
    logging.debug("Details:")
    for test in range(len(tests)):
        if "error" in tests[test]:
            logging.debug(
                "[%02d] Error '%s'  (cmd:'%s')"
                % (test, tests[test]["error"], tests[test]["cmd"])
            )
        else:
            code = tests[test]["proc"].returncode
            if code:
                fname = os.path.join(odir, "%02d.txt" % test)
                _info = tests[test]["info"]
                logging.debug("[%02d] Details '%s'" % (test, _info))
                f = open(fname)

                lines = f.readlines()
                if len(lines) > 5000:
                    for l in lines[:2500]:
                        logging.debug("[%02d]     %s" % (test, l.rstrip()))
                    logging.debug(
                        "[%02d]     !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!" % (test)
                    )
                    logging.debug(
                        "[%02d]     !! Skipping %d lines " % (test, len(lines) - 5000)
                    )
                    logging.debug(
                        "[%02d]     !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!" % (test)
                    )
                    logging.debug("[%02d]" % (test))
                    for l in lines[-2500:]:
                        logging.debug("[%02d]     %s" % (test, l.rstrip()))
                else:
                    for l in lines:
                        logging.debug("[%02d]     %s" % (test, l.rstrip()))
                logging.debug("")

    logging.info("")
    logging.info("Summary:")
    for test in range(len(tests)):
        runtime = time.time() - tests[test]["start"]
        status = "OK"
        code = 0

        if "error" in tests[test]:
            status = "FAIL"
            logging.error("[%02d] Unable to execute '%s'" % (test, tests[test]["cmd"]))
        else:
            code = tests[test]["proc"].returncode
            warning = isAnyWarningPresent(tests[test]["fname"])
            if code:
                status = "FAIL"
            elif warning:
                status = "WRNG"

            line = "[%02d] Finished %s (exit code:%d, runtime:%.2f)" % (
                test,
                status,
                code,
                tests[test]["runtime"],
            )
            if code or warning:
                logging.error("")
                logging.error(line)
                fname = os.path.join(odir, "%02d.txt" % test)
                _info = tests[test]["info"]
                logging.error("[%02d] Details '%s'" % (test, _info))
                logging.error("[%02d] Log file '%s'" % (test, fname))
                f = open(fname)
                lines = f.readlines()
                if len(lines) > 10000:
                    for l in lines[:5000]:
                        logging.error("[%02d]     %s" % (test, l.rstrip()))
                    logging.error("[%02d]" % (test))
                    logging.error("[%02d]" % (test))
                    logging.error(
                        "[%02d]     !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!" % (test)
                    )
                    logging.error(
                        "[%02d]     !! Skipping %d lines " % (test, len(lines) - 10000)
                    )
                    logging.error(
                        "[%02d]     !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!" % (test)
                    )
                    logging.error("[%02d]" % (test))
                    logging.error("[%02d]" % (test))
                    for l in lines[-5000:]:
                        logging.error("[%02d]     %s" % (test, l.rstrip()))
                else:
                    for l in lines:
                        logging.error("[%02d]     %s" % (test, l.rstrip()))

                logging.error("")

            else:
                logging.info(line)
        logging.debug("[%02d]     dir : %s" % (test, tests[test]["dir"]))
        logging.debug("[%02d]     cmd : %s" % (test, tests[test]["cmd"]))
        logging.debug("[%02d]     info: %s" % (test, tests[test]["info"]))

    logging.info("")
    logging.info("Short Summary:")
    passing = 0
    for test in range(len(tests)):
        runtime = time.time() - tests[test]["start"]
        status = " OK "
        code = 0
        if "error" in tests[test]:
            status = "FAIL"
            logging.error("[%02d] Unable to execute '%s'" % (test, tests[test]["cmd"]))
        else:
            code = tests[test]["proc"].returncode
            warning = isAnyWarningPresent(tests[test]["fname"])
            if code:
                status = "FAIL"
            elif warning:
                status = "WRNG"
                if zeroWarnings:
                    code = 1
                    tests[test]["proc"].returncode = 255

            line = "[%02d] Finished %s  (runtime:%5.1f | cmd:%-60s | info:%s)" % (
                test,
                status,
                tests[test]["runtime"],
                " ".join(tests[test]["cmd"]),
                tests[test]["info"],
            )
            if code:
                logging.error(line)
            else:
                logging.info(line)
                passing += 1

    code = 0
    for test in range(len(tests)):
        if tests[test]["proc"] and done(tests[test]["proc"]):
            code = max((code, tests[test]["proc"].returncode))
    status = "OK"
    if code:
        status = "FAIL"
    logging.info("Passing  : %0d/%0d" % (passing, len(tests)))
    logging.info("Runtime  : %.3f" % (time.time() - start))
    logging.info("Status   : %s" % (status))
    return code


def main():
    """Main"""
    epilog = """\nAvailable run sets:
"""
    for test in tests:
        epilog += " * %s\n" % test

    epilog += """\nExamples:

  regression.py -c 4
    | Run basic (sanity) tests on local machine.
    | Limit execution to 4 cores

  regression.py -a -b
    | Run all test in batch mode.

  regression.py -r ePortRxMixedMode -r ePortRx -b
    | Run all test related to ePortRx in batch mode.

  regression.py -r dataPath
    | Run all tests related to the dataPath on local machine .
    | Limit execution to 8 cores.

  regression.py -r netlist -c 4
    | Run all tests for netlist level circuit.
    | Limit execution to 4 cores.
"""

    OptionParser.format_epilog = lambda self, formatter: self.epilog
    parser = OptionParser(
        version="REGRESSION 0.1", usage="%prog [options]", epilog=epilog
    )

    parser.add_option(
        "-v",
        "--verbose",
        dest="verbose",
        action="count",
        default=0,
        help="More verbose output (use: -v, -vv, -vvv..)",
    )
    parser.add_option(
        "-b",
        "--batch",
        dest="batch",
        action="store_true",
        default=False,
        help="Use batch to run jobs",
    )
    parser.add_option(
        "-c",
        "--cpu-count",
        dest="cpu",
        action="store",
        type="int",
        default=0,
        help="Number of CPUs to use (default:auto)",
    )
    parser.add_option(
        "-r",
        "--run",
        dest="runset",
        action="append",
        default=[],
        help="Tests to run (can be used multiple times)",
    )
    parser.add_option(
        "-a",
        "--all",
        dest="runall",
        action="store_true",
        default=False,
        help="Run all tests",
    )
    parser.add_option(
        "-d", "--dry", dest="dry", action="store_true", default=False, help="Dry run"
    )
    parser.add_option(
        "-z",
        "--zero-warnings",
        dest="zeroWarnings",
        action="store_true",
        default=False,
        help="Zero warnings policy",
    )
    parser.add_option(
        "-s",
        "--simulator",
        dest="simulator",
        action="store",
        default="xcelium",
        help="Select simulator",
    )

    (options, args) = parser.parse_args()

    logFormatter = logging.Formatter(
        "[%(levelname)-7s | %(relativeCreated)7d] %(message)s"
    )
    rootLogger = logging.getLogger()
    rootLogger.setLevel(logging.DEBUG)
    consoleHandler = logging.StreamHandler()
    consoleHandler.setFormatter(logFormatter)
    rootLogger.addHandler(consoleHandler)

    if options.verbose == 0:
        consoleHandler.setLevel(logging.INFO)
    elif options.verbose == 1:
        consoleHandler.setLevel(logging.DEBUG)

    maxCPU = cpu_count()
    if options.cpu == 0:
        options.cpu = maxCPU

    if options.cpu > maxCPU:
        logging.warning(
            "Selected '%d' cpus out of '%d' available cpus. Capping at '%d' cpus.",
            options.cpu,
            maxCPU,
            maxCPU,
        )
        options.cpu = maxCPU

    logging.info("user     : %s" % (getpass.getuser()))
    logging.info("host     : %s" % (socket.gethostname()))
    logging.info("date     : %s" % (time.strftime("%d/%m/%Y %H:%M:%S")))
    logging.info("workdir  : %s" % os.getcwd())
    logging.info("CPUs     : %d (to be used: %d)" % (maxCPU, options.cpu))
    logging.info("Simulator: %s", options.simulator)
    logging.info("")
    err = 0
    if options.runall:
        options.runset = []
        for runset in tests:
            options.runset.append(runset)
    elif len(options.runset) == 0:
        logging.info("No run sets specified. Executing generic tests.")
        options.runset.append("generic")

    tests_to_run = []
    for runset in options.runset:
        logging.info("Runset '%s' has %d tests" % (runset, len(tests[runset])))
        tests_to_run += tests[runset]

    logging.info("Tests to execute: %d" % len(tests_to_run))
    logging.info("")
    logging.info("#" * 80)
    logging.info("# Tests")
    logging.info("#" * 80)
    logging.info("")

    tests_to_run_simopt = []
    for test in tests_to_run:
        simulator_options = ""
        test["cmd"] = test["cmd"].split()
        simulator = options.simulator
        if "supported_simulators" in test:
            if options.simulator not in test["supported_simulators"]:
                simulator = test["supported_simulators"][0]
                logging.warning(
                    "Cannot run "
                    + test["info"]
                    + " with "
                    + options.simulator
                    + " simulator. Choosing "
                    + simulator
                    + " instead."
                )
        test["cmd"].append("-s")
        test["cmd"].append(simulator)
        if options.simulator in test["simulator_options"]:
            test["cmd"].append(
                '-vo=""' + test["simulator_options"][options.simulator] + '""'
            )
        tests_to_run_simopt.append(test)

    if not options.dry:
        if options.batch:
            err = executeTestsSEG(tests_to_run_simopt)
        else:
            err = executeTests(
                tests_to_run_simopt,
                max_task=options.cpu,
                multidir=True,
                zeroWarnings=options.zeroWarnings,
            )
    os._exit(err)


if __name__ == "__main__":
    main()
