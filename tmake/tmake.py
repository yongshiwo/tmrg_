import logging
import argparse
import sys
from os.path import realpath, dirname, join
import os
import traceback
import coloredlogs

from . import loader
from . import core
from . import rules
from . import exceptions

def main():
    coloredlogs.install(fmt='[tmake] %(levelname)s\t %(message)s')
    logging.info("tmake started")

    parser = TmakeArgumentParser(description="ASIC build and verification framework")
    parser.add_argument("target_rule", nargs='?',
            help="Target/rule combination to be executed")
    parser.add_argument("-m", "--manifest-dir", dest="manifestpaths", metavar="path", default=["."], type=str,
            nargs="*", help="Directories containing manifests to be parsed by tmake")
    parser.add_argument("-f", "--force", dest="force", action="store_true",
            help="Forces execution of the specified target/rule combination")
    parser.add_argument("-c", "--clean", dest="clean", action="store_true",
            help="Removes the working directory for a specified target/rule combination")
    parser.add_argument("-p", "--populate-config", dest="populate", action="store_true",
            help="Only populates configuration directories, does not invoke flow steps.")
    parser.add_argument("-i", "--interactive", dest="interactive", action="store_true",
            help="Instructs flows to run interactively if possible.")
    parser.add_argument("-v", "--verbose", dest="verbose", action="count", default=0,
            help="Increases verbosity for tmake and flow steps.")
    parser.add_argument("-l", "--list-libs", dest="listlibs", action="store_true",
            help="List all known libraries after evaluating manifests.")
    parser.add_argument("-t", "--test", dest="test", metavar="testname",
            help="Selects a test for the given target.")
    parser.add_argument("-s", "--sim", dest="simulator", metavar="simulator", default=None,
            help="Selects a simulator for verification flow stages.")
    parser.add_argument("-d", "--delays", dest="delays", choices={"min", "typ", "max"}, default="",
            help="Selects delays for gate level simulations.")
    parser.add_argument("-D", "--define", dest="vrfdefines", type=str, default=[], action='append',
            help="Defines to pass to verification flows.")
    parser.add_argument("-b", "--branch", dest="branch", metavar="branch", default=None,
            help="Simulation branch name.")
    parser.add_argument("-to", "--tmr-options", dest="tmropt", type=str, default=[], action="append",
            help="User options to be passed to triplication flow stages.")
    parser.add_argument("-io", "--impl-options", dest="implopt", type=str, default=[], action="append",
            help="User options to be passed to implementation flow stages.")
    parser.add_argument("-vo", "--vrf-options", dest="vrfopt", type=str, default=[], action="append",
            help="User options to be passed to verification flow stages.")
    parser.add_argument("-vd", "--vrf-dir", dest="vrfdir", metavar="vrf", default=None,
            help="Verification base directory (defaults to manifest_folder/verification).")
    args = parser.parse_args()
    args.tmropt = " ".join(args.tmropt)
    args.implopt = " ".join(args.implopt)
    args.vrfopt = " ".join(args.vrfopt)

    global_args = {
            "interactive": args.interactive, 
            "simulator": args.simulator,
            "tmr-options": args.tmropt,
            "impl-options": args.implopt,
            "vrf-options": args.vrfopt,
            "vrf-defines": args.vrfdefines,
            "delays": args.delays,
            "verbosity": args.verbose,
            "branch": args.branch,
            "vrfdir": args.vrfdir}

    if args.verbose:
        coloredlogs.set_level(logging.DEBUG)

    # load manifests and create internal data representation
    loader.reset_context()
    core.reset_context()
    builtin_flowpath = join(dirname(realpath(__file__)), "../flows")
    try:
        loader.load(builtin_flowpath)
        for manifestpath in args.manifestpaths:
            loader.load(manifestpath)
    except exceptions.TmakeRuntimeError as e:
        logging.error("Error while loading manifest: %s", str(e))
        for line in str(traceback.format_exc()).split('\n'):
            logging.error(line)
        sys.exit(1)

    # delete unusable targets/environments
    core.cleanup()
    rules.check_available_rules()

    if args.listlibs:
        core.log_libs()
        sys.exit(0)

    if args.target_rule is None:
        logging.info("No target specified.")
        core.log_targets_and_tests()
        rules.log_rules()
        sys.exit(0)

    try:
        core.run(args.target_rule, args.test, args.force, args.clean, args.populate, global_args)
    except exceptions.TmakeRuntimeError as e:
        logging.error("Error during tmake operation: %s", str(e))
        for line in str(traceback.format_exc()).split('\n'):
            logging.error(line)
        sys.exit(1)
    sys.exit(0)
    
# route error messages through the logging framework
class TmakeArgumentParser(argparse.ArgumentParser):
    def error(self, message):
        logging.error(message)
        sys.exit(2)
