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

def findCommonFile(pathFromConfig):
    scriptDir = os.path.abspath(os.path.dirname(__file__))
    # Absolute path
    if os.path.isabs(pathFromConfig):
        return pathFromConfig

    # Old-style ../common/<file> -> redirect to common/<file>
    if pathFromConfig.startswith('../common/'):
        fileName = os.path.basename(pathFromConfig)
        newPath = os.path.abspath(os.path.join(scriptDir, 'common', fileName))
        logging.warn("Deprecation warning: path '%s' uses the old layout. "
                     "Please update your config to 'common/%s'." % (pathFromConfig, fileName))
        return newPath

    # Relative path resolved against scriptDir
    return os.path.abspath(os.path.join(scriptDir, pathFromConfig))
