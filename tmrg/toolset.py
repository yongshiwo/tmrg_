#!/usr/bin/env python3

import webbrowser
from string import Template
import os
import subprocess
import logging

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


def generateFromTemplate(outFname, templateFname, values):
    f = open(templateFname, "r")
    temp = f.read()
    f.close()

    f = open(outFname, "w")
    f.write(Template(temp).substitute(values))
    f.close()


def startDocumentation():
    scriptDir = os.path.abspath(os.path.dirname(__file__))
    docDir = os.path.join(scriptDir, '../doc/build/html')
    docInx = os.path.abspath(docDir+"/index.html")
    webbrowser.open_new(docInx)


def runCommand(cmd, cwd=None):
    try:
        p = subprocess.Popen(cmd.split(), stdout=subprocess.PIPE, stderr=subprocess.PIPE, cwd=cwd)
        out, err = p.communicate()
    except OSError as exception:
        logging.info("Error running command '%s'" % cmd)
        logging.info(str(exception))
        out, err = "", str(exception)
    return out, err


def tmrg_version():
    if tmrg_version.str == "":
        d = os.path.dirname(__file__)
        tmrg_version.str, errors = runCommand('git rev-parse HEAD', cwd=d)
        tmrg_version.str = tmrg_version.str.rstrip().decode("utf-8")
    return tmrg_version.str


tmrg_version.str = ""  # static variable


def version():
    verstr = "$Id$"
    return verstr


def makeSureDirExists(path):
    try:
        os.makedirs(path)
    except FileExistsError as exception:
        pass

def findConfigFile(cnfgName):
    # 1. System location (e.g., /etc/tmrg.cfg)
    systemCfg = "/etc/%s" % cnfgName
    if os.path.exists(systemCfg):
        return systemCfg

    # 2. When installed in editable mode (i.e., pip install -e)
    scriptDir = os.path.abspath(os.path.dirname(__file__))
    editableCfg = os.path.join(scriptDir, "etc/%s" % cnfgName)
    if os.path.exists(editableCfg):
        return editableCfg

    # 3. Package data (requires at least Python 3.6; full support in Python 3.12+)
    import sys
    if sys.version_info >= (3, 6):
        if sys.version_info >= (3, 12):
            import importlib.resources as res
        else:
            # # For Python < 3.12, use importlib-resources backport (at least version 5.0)
            import importlib_resources as res
        resourceCfg = res.files("tmrg.etc").joinpath(cnfgName)
        if resourceCfg.is_file():
            return str(resourceCfg)
    else:
        # Python version too old to support data files via namespace packages
        resourceCfg = None
    
    raise FileNotFoundError(
         "Could not find '%s' in any known location: '%s' , '%s' nor in the package resources ('%s')." % (cnfgName, systemCfg, editableCfg, resourceCfg) )
