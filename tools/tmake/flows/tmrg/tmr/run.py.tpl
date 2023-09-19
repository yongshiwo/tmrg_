#!/usr/bin/env python3
"""tmrg run script template"""
# pylint: disable=invalid-name,broad-except

import logging
import os
import sys
import hashlib
import re

import coloredlogs

def generate_tsmc_tmr_tech_lib(fname_in, fname_out):
    """This functions loads a standard TSMC library from fname_in and writes
    a simplified version to fname_out. The simplified version contains
    only input/output declarations and will be passed to tmrg in this form.
    """
    ignore_module = False
    with open(fname_in) as fin, open(fname_out, "w") as fout:
        for line in fin.readlines():
            line_stripped = line.lstrip()
            if line_stripped.startswith("module"):
                ignore_module = bool(line_stripped.find("BHD") > 0)
                if not ignore_module:
                    fout.write(line)
                    # pylint: disable=too-many-boolean-expressions
                    if line_stripped.find(" CKLH") > 0 or \
                       line_stripped.find(" CKLN") > 0 or \
                       line_stripped.find(" DF") > 0 or \
                       line_stripped.find(" EDF") > 0 or \
                       line_stripped.find(" SDF") > 0 or \
                       line_stripped.find(" SEDF") > 0 or \
                       line_stripped.find(" GDF") > 0 or \
                       line_stripped.find(" GSDF") > 0:
                        fout.write("    // tmrg seu_reset CDN\n")
                        fout.write("    // tmrg seu_set   SDN\n")
            elif line_stripped.startswith("input") or \
                 line_stripped.startswith("output") or \
                 line_stripped.startswith("endmodule"):
                if not ignore_module:
                    fout.write(line)
            elif line_stripped.startswith("primitive "):
                break

def generate_tpsc65isc_tmr_tech_lib(fname_in, fname_out):
    """This functions loads a standard TPSC65ISC library from fname_in and writes
    a simplified version to fname_out. The simplified version contains
    only input/output declarations and will be passed to tmrg in this form.
    """
    with open(fname_in) as fin, open(fname_out, "w") as fout:
        for line in fin.readlines():
            line_stripped = line.lstrip()
            if line_stripped.startswith("module"):
                line = re.sub('`ifdef.*`endif','',line,flags=re.DOTALL)
                fout.write(line)
            elif line_stripped.startswith("input") or \
                 line_stripped.startswith("output") or \
                 line_stripped.startswith("endmodule"):
                fout.write(line)
            elif line_stripped.startswith("primitive "):
                break


def generate_implementation_lib(fname_in, fname_out):
    """ This function loads a post-implementation netlist and
        generates a simplified version retaining only port information
        of the top module.
    """
    module_name = os.path.splitext(os.path.basename(fname_in))[0]
    in_module = False
    in_module_header = False
    with open(fname_in) as fin, open(fname_out, "w") as fout:
        for line in fin.readlines():
            line_stripped = line.strip()
            if line_stripped.startswith("module %s" % module_name):
                in_module_header = True
                in_module = True
            if in_module_header:
                fout.write(line)
                if line_stripped.endswith(");"):
                    in_module_header = False
            if in_module and (\
               line_stripped.startswith("input ") or \
               line_stripped.startswith("inout ") or \
               line_stripped.startswith("output ")):
                fout.write(line)
            if in_module and line_stripped.startswith("endmodule"):
                fout.write(line)
                in_module = False

def simplify_lib(library, simplify_method):
    """Creates simplified library copies digestible by tmrg"""
    basename = os.path.basename(library)
    file_name, file_extension = os.path.splitext(basename)
    file_digest = hashlib.md5(library.encode()).hexdigest()[:8]
    basename_simplified = file_name + "_" + file_digest + file_extension
    lib_simplified = os.path.join("libs", basename_simplified)
    if os.path.isfile(lib_simplified):
        logging.info("Simplified version already exitsts (%s)", lib_simplified)
    else:
        logging.info("Generating simplified version (%s)", lib_simplified)
        if not os.path.exists("libs"):
            os.makedirs("libs")
        simplify_method(library, lib_simplified)
    return lib_simplified

def main():
    """tmrg flow implementation for tmake"""
    TMAKE_VERBOSITY = $TMAKE_VERBOSITY
    TMAKE_INCLUDE_DIRS = "$TMAKE_INCLUDE_DIRS".rstrip().split()
    TMAKE_LIB_VERILOG_FILES = "$TMAKE_LIB_VERILOG_FILES".rstrip().split()
    TMAKE_TOP = "$TMAKE_TOP"
    TMAKE_RUN_OPTIONS = "$TMAKE_RUN_OPTIONS"

    tmrg_options = "--include "
    tmrg_options += "--common-cells-postfix=_%s " % TMAKE_TOP
    tmrg_options += TMAKE_RUN_OPTIONS + " "

    for inc_dir in TMAKE_INCLUDE_DIRS:
        tmrg_options += "--inc-dir " + inc_dir + " "

    for library in TMAKE_LIB_VERILOG_FILES:
        simplify_method = None

        # Check for technology libraries
        basename = os.path.basename(library)
        if 'TSMC_DIG_LIBS' in os.environ:
            TSMC_DIG_LIBS = os.environ["TSMC_DIG_LIBS"]
            if library.startswith(TSMC_DIG_LIBS) and basename.startswith("tcb"):
                logging.info("TSMC library detected (%s)", library)
                simplify_method = generate_tsmc_tmr_tech_lib
        elif 'TPS_PDK_TECH' in os.environ:
            tpsco65isc_filenames = [
                "CERN_STD_8T_1P2V_LVT.v",   #8T
                "sc_12T_LVT.v",             #12T_LVT
                "sc_12T_LVT_udp.v",         #12T_LVT
                "sc_12T_SLVT_udp.v",        #12T_SLVT
                "sc_12T_SLVT.v",            #12T_SLVT
                "sc_LVT.v",                 #13T_LVT
                "sc_LVT_primitives.v",      #13T_LVT
                "sc_SLVT.v",                #13T_SLVT
                "sc_SLVT_primitives.v",     #13T_SLVT
                "tps65fs390isc_udp.v",      #22T_HV
                "tps65fs390isc.v",          #22T_HV
                "io_W60_NP_6M2Y_33V.v",     #IO
                "io_W60_NP_6M2Y_33V_udp.v", #IO
                "io_W60_NP_6M2Y_33V_pg.v",  #IO
                "ccs_13T_DFM_LVT_.v",       #13T_DFM
                "ccs_13T_DFM_LVT__udp.v",   #13T_DFM
            ]
            if basename in tpsco65isc_filenames:
                logging.info("TPSCO65ISC library detected (%s)", library)
                simplify_method = generate_tpsc65isc_tmr_tech_lib

        # Check for post-implementation netlists
        with open(library, "r") as fd:
            header = ''.join([fd.readline() for _ in range(3)])
        if "Innovus" in header:
            logging.info("Post-implementation library detected (%s)", library)
            simplify_method = generate_implementation_lib

        # Perform simplification if required
        if simplify_method is not None:
            library = simplify_lib(library, simplify_method)

        if os.path.getsize(library):
            tmrg_options += "--lib=%s "%library
        else:
            logging.info("Library '%s' is empty. Not passing it to tmrg", library)


    if TMAKE_VERBOSITY > 0:
        tmrg_options += "-" + "v"*TMAKE_VERBOSITY + " "

    if not os.path.exists("output"):
        os.makedirs("output")

    logging.info("Running tmrg")
    retval = os.system("tmrg -c config/tmrg.cnf %s" % tmrg_options)
    sys.exit(retval >> 8)

if __name__=="__main__":
    coloredlogs.install(fmt='[tmrg ] %(levelname)s\t %(message)s')
    try:
        main()
        sys.exit(0)
    except Exception as exc:
        logging.error(str(exc))
        sys.exit(1)
