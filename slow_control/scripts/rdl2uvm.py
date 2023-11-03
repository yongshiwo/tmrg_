#!/usr/bin/env python3
"""Based on example in https://github.com/SystemRDL/PeakRDL-uvm/tree/main"""
import argparse
import sys
from systemrdl import RDLCompiler, RDLCompileError
from peakrdl_uvm import UVMExporter


def parse_arguments():
    """Parse arguments"""
    parser = argparse.ArgumentParser(
        description="Reads rdl file and generates UVM regs needed for verification"
    )
    parser.add_argument("-rdl", required=True, help="Input RDL file")
    parser.add_argument("-uvm", required=True, help="Output uvm reg pkg")
    parser.add_argument(
        "-tpl_dir",
        default="",
        help="Directory with user template overrides for peakrdl-uvm",
    )
    return parser.parse_args()


if __name__ == "__main__":

    args = parse_arguments()
    rdlc = RDLCompiler()

    try:
        rdlc.compile_file(args.rdl)
        root = rdlc.elaborate()
    except RDLCompileError:
        sys.exit(1)

    exporter = UVMExporter(user_template_dir=args.tpl_dir)
    exporter.export(root, args.uvm, use_uvm_factory=True)
