#!/usr/bin/env python3
"""Based on https://github.com/SystemRDL/systemrdl-compiler/blob/main/examples/export_json.py"""
import json
import argparse
import sys

from systemrdl import RDLCompiler, RDLCompileError
from systemrdl import node


def parse_arguments():
    """Parse arguments"""
    parser = argparse.ArgumentParser(
        description="Reads rdl file and generates json file needed for next steps"
    )
    parser.add_argument("-rdl", required=True, help="Input RDL file")
    parser.add_argument("-json", default="out.json", help="Output JSON file")
    parser.add_argument("-data_width", default=16, help="Data Width")
    parser.add_argument("-addr_width", default=8, help="Address Width")
    return parser.parse_args()


def convert_field(obj: node.FieldNode) -> dict:
    """Converts a field object to dict element"""
    json_obj = {}
    json_obj["name"] = obj.inst_name
    json_obj["lsb"] = obj.lsb
    json_obj["msb"] = obj.msb
    json_obj["reset"] = obj.get_property("reset")
    json_obj["desc"] = obj.get_property("desc")
    return json_obj


def convert_reg(obj: node.RegNode) -> dict:
    """Convert information about the register"""
    json_obj = {}
    json_obj["name"] = obj.inst_name
    json_obj["addr"] = (
        obj.address_offset >> 1
    )  # MOSAIX registers are word aligned and not byte aligned
    json_obj["width"] = 0  # overridden later
    json_obj["type"] = "rw"  # overridden later
    json_obj["fields"] = []

    # Iterate over all the fields in this reg and convert them
    regwidth = 0
    for field in obj.fields():
        json_field = convert_field(field)
        regwidth = regwidth + (field.msb - field.lsb + 1)
        json_obj["type"] = field.get_property("sw").name
        json_obj["fields"].append(json_field)

    json_obj["width"] = regwidth
    return json_obj


def convert_addrmap(obj: node.AddrmapNode) -> dict:
    """Converts a addressmap object to dict element"""
    json_obj = {}
    json_obj["name"] = obj.inst_name
    json_obj["data_w"] = 16
    json_obj["addr_w"] = 8
    json_obj["registers"] = []
    for child in obj.children():
        if isinstance(child, node.RegNode):
            json_child = convert_reg(child)
        else:
            raise RuntimeError

        json_obj["registers"].append(json_child)

    return json_obj


def convert_to_json(obj: node.RootNode, path: str, addr_width: int, data_width: int):
    """Convert entire register model to primitive datatypes (a dict/list tree)"""
    json_obj = convert_addrmap(obj.top)
    json_obj["data_w"] = data_width
    json_obj["addr_w"] = addr_width

    # Write to a JSON file
    with open(path, "w", encoding="utf-8") as json_file:
        json.dump(json_obj, json_file, indent=2)


# -------------------------------------------------------------------------------

if __name__ == "__main__":

    # Compile and elaborate files provided from the command line
    args = parse_arguments()
    rdlc = RDLCompiler()
    try:
        rdlc.compile_file(args.rdl)
        root = rdlc.elaborate()
    except RDLCompileError:
        sys.exit(1)

    # Dump the register model to a JSON file
    convert_to_json(root, args.json, args.addr_width, args.data_width)
