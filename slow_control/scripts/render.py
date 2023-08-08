#!/usr/bin/env python3
"""Generic render script to render mako templates"""
import json
import argparse
from mako.template import Template


def parse_arguments():
    """Parse arguments"""
    parser = argparse.ArgumentParser(
        description="Loads dict from JSON and renders a mako template"
    )
    parser.add_argument("-json", required=True, help="JSON to load variables from")
    parser.add_argument("-mako", required=True, help="Template")
    parser.add_argument("-ofile", required=True, help="Rendered output file")
    return parser.parse_args()


if __name__ == "__main__":
    args = parse_arguments()
    with open(args.json, "r", encoding="utf-8") as json_file:
        json_obj = json.load(json_file)
    with open(args.ofile, "w", encoding="utf-8") as rendered_file:
        with open(args.mako, "r", encoding="utf-8") as template_file:
            tmpl_str = template_file.read()
            rendered_file.write(Template(tmpl_str).render(**json_obj))
