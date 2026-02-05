#!/usr/bin/env python3

import logging
import os
import subprocess
import webbrowser
from string import Template

epilog = """
TMRG toolset:
  tmrg - Triple Modular Redundancy Generator
         (triplicates verilog netlist)
  seeg - Single Event Effects Generator
         (helps in the verification of triplicated netlist)
  plag - Placement Generator
         (helps with placement of triplicated circuit)
  tbg  - Testbench Generator
         (creates template for the testbench)
"""


def generate_from_template(out_fname, template_fname, values):
    with open(template_fname, "r", encoding="utf-8") as f:
        temp = f.read()

    with open(out_fname, "w", encoding="utf-8") as f:
        f.write(Template(temp).substitute(values))


def start_documentation():
    script_dir = os.path.abspath(os.path.dirname(__file__))
    doc_dir = os.path.join(script_dir, "../doc/build/html")
    doc_inx = os.path.abspath(doc_dir + "/index.html")
    webbrowser.open_new(doc_inx)


def run_command(cmd, cwd=None):
    try:
        p = subprocess.Popen(cmd.split(), stdout=subprocess.PIPE, stderr=subprocess.PIPE, cwd=cwd)
        out, err = p.communicate()
    except OSError as exception:
        logging.info("Error running command '%s'", cmd)
        logging.info(str(exception))
        out, err = "", str(exception)
    return out, err


def tmrg_version():
    if tmrg_version.str == "":
        d = os.path.dirname(__file__)
        tmrg_version.str, _errors = run_command("git rev-parse HEAD", cwd=d)
        tmrg_version.str = tmrg_version.str.rstrip().decode("utf-8")
    return tmrg_version.str


tmrg_version.str = ""  # static variable


def version():
    verstr = "$Id$"
    return verstr


def make_sure_dir_exists(path):
    try:
        os.makedirs(path)
    except FileExistsError:
        pass

def findConfigFile(cnfgName):
    import sys
    if sys.version_info >= (3, 12):
        # For Python 3.12+ use importlib.resources from the standard library
        import importlib.resources as res
    else:
        # For Python < 3.12, use importlib-resources backport (at least version 5.0)
        import importlib_resources as res
    resourceCfg = res.files("tmrg.etc").joinpath(cnfgName)
    if resourceCfg.is_file():
        return str(resourceCfg)
    
    raise FileNotFoundError(
         "Could not find '%s' in the package resources (tmrg.etc). Attempted path: '%s'" % (cnfgName, resourceCfg) )
