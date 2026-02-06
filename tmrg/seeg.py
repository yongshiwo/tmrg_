#!/usr/bin/env python3

# Copyright (c) CERN and the TMRG authors.
#
# This program is free software; you can redistribute it and/or
# modify it under the terms of the GNU General Public License
# as published by the Free Software Foundation; either version 2
# of the License, or (at your option) any later version.

# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.

# You should have received a copy of the GNU General Public License
# along with this program; if not, write to the Free Software
# Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301, USA.

import getpass
import logging
import os
import re
import sys
import time
from optparse import OptionParser, OptParseError

from .toolset import EPILOG, generate_from_template, make_sure_dir_exists, start_documentation, tmrg_version
from .verilog_elaborator import ErrorMessage, VerilogElaborator


class SEE(VerilogElaborator):
    def __init__(self, options, args):
        VerilogElaborator.__init__(self, options, args, cnfg_name="seeg")

    def generate(self):
        logging.debug("")

        def output_set_nets(module, prefix=""):
            res = []
            # we want to affect net only on the bottom of the hierarhy
            if len(self.global_namespace.modules[module].instances) == 0:
                for net in self.global_namespace.modules[module].io:
                    _type = self.global_namespace.modules[module].io[net].direction
                    if _type != "output":
                        continue

                    depths = []
                    for k in self.global_namespace.modules[module].io[net].unpacked:
                        depths.append((k.left, k.right))

                    for k in self.global_namespace.modules[module].io[net].packed:
                        depths.append((k.left, k.right))

                    if not depths:
                        res.append(prefix + net)
                    else:
                        for k in depths:
                            try:
                                for i in range(int(k[0]), int(k[1] + 1)):
                                    res.append(prefix + net + "[%d]" % i)
                            except TypeError:
                                raise ErrorMessage("SEEG doesn't support parameters in ports.")
            else:
                # in other case we loop over hierarchy
                for inst_id, inst in self.global_namespace.modules[module].instances:
                    inst_module = inst.module_name
                    if ("[" in inst_id) or ("-" in inst_id):
                        inst_id = "\\" + inst_id + " "
                    if inst_module in self.global_namespace.modules:
                        res += output_set_nets(inst_module, prefix=prefix + inst_id + ".")
            return res

        def output_seu_nets(module, prefix=""):
            res = []
            # we want to affect nets only on the bottom of the hierarhy
            if len(self.global_namespace.modules[module].instances) == 0:
                if "seu_set" in self.global_namespace.modules[module].constraints:
                    res.append(prefix + self.global_namespace.modules[module].constraints["seu_set"])
                if "seu_reset" in self.global_namespace.modules[module].constraints:
                    res.append(prefix + self.global_namespace.modules[module].constraints["seu_reset"])
            else:
                # in other case we loop over hierarchy
                for inst_id, inst in self.global_namespace.modules[module].instances:
                    inst_module = inst.module_name
                    if ("[" in inst_id) or ("-" in inst_id):
                        inst_id = "\\" + inst_id + " "
                    if inst_module in self.global_namespace.modules:
                        res += output_seu_nets(inst_module, prefix=prefix + inst_id + ".")
            return res

        set_nets = output_set_nets(self.top_module, "DUT.")
        if self.options.inputsSet or self.config.getboolean("seeg", "inputsSet"):
            for net in self.global_namespace.modules[self.top_module]["io"]:
                if self.global_namespace.modules[self.top_module]["io"][net].direction == "input":
                    set_nets.append(f"DUT.{net}")
        logging.info("Found '%s' SET nets in the design", len(set_nets))

        seu_nets = output_seu_nets(self.top_module, "DUT.")
        logging.info("Found '%s' SEU nets in the design", len(seu_nets))

        logging.info("")

        if self.options.exlude != "":
            logging.info("Loading excluded file from from '%s'", self.options.exlude)
            if not os.path.isfile(self.options.exlude):
                logging.warning("File does not exists. Constrains will not be applied.")
            else:
                f = open(self.options.exlude, "r")
                to_exclude = []
                for l in f.readlines():
                    if len(l.strip()) == 0:
                        continue
                    if l[0] == "#":
                        continue
                    to_exclude.append(l.rstrip())
                f.close()
                logging.info("Found %s excluding rules", len(to_exclude))

                def exclude(nets, rules):
                    reduced_nets = []
                    for net in sorted(nets):
                        matched = 0
                        for rule in rules:
                            result = re.match(rule, net)
                            if result:
                                logging.debug("Excluding net '%s' because of rule '%s'", net, rule)
                                matched = 1
                                break
                        if not matched:
                            reduced_nets.append(net)
                    return reduced_nets

                seu_nets = exclude(seu_nets, to_exclude)
                set_nets = exclude(set_nets, to_exclude)

        def verbose_nets(desc, nets):
            logging.debug("%s%s", desc, len(nets))
            l = "  "
            for n in nets:
                l += n + " "
                if len(l) > 100:
                    logging.debug(l)
                    l = "  "
            logging.debug(l)

        verbose_nets("Nets to be affected by SET : ", set_nets)
        verbose_nets("Nets to be affected by SEU : ", seu_nets)

        wireid = 0

        values = {}
        values["see_full_list"] = ""
        values["set_display_net"] = ""
        values["set_force_net"] = ""
        values["set_release_net"] = ""
        for wireid, net in enumerate(set_nets):
            values["set_force_net"] += "    %4d : force %s = ~%s;\n" % (wireid, net, net)
            values["set_release_net"] += "    %4d : release %s;\n" % (wireid, net)
            values["set_display_net"] += '   %4d : $display("%s");\n' % (wireid, net)
            values["see_full_list"] += "// %4d : %s\n" % (wireid, net)

        values["set_max_net"] = f"{len(set_nets)}"
        values["set_force_net"] = values["set_force_net"].rstrip()
        values["set_release_net"] = values["set_release_net"].rstrip()
        values["set_display_net"] = values["set_display_net"].rstrip()

        if len(values["set_force_net"]) == 0:
            logging.warning("No SET wires!")
            values["set_force_net"] = "    // No SET wires found !\n"
            values["set_release_net"] = "    // No SET wires found !\n"
            values["set_display_net"] = "    // No SET wires found !\n"
        else:
            values["set_force_net"] = "    case (wireid)\n" + values["set_force_net"] + "\n    endcase\n"
            values["set_release_net"] = "    case (wireid)\n" + values["set_release_net"] + "\n    endcase\n"
            values["set_display_net"] = "    case (wireid)\n" + values["set_display_net"] + "\n    endcase\n"

        values["seu_display_net"] = ""
        values["seu_force_net"] = ""
        values["seu_release_net"] = ""
        for wireid, net in enumerate(seu_nets):
            values["seu_force_net"] += "    %4d : force %s = ~%s;\n" % (wireid, net, net)
            values["seu_release_net"] += "    %4d : release %s;\n" % (wireid, net)
            values["seu_display_net"] += '   %4d : $display("%s");\n' % (wireid, net)
            values["see_full_list"] += "// %4d : %s\n" % (len(set_nets) + wireid, net)

        values["seu_max_net"] = f"{len(seu_nets)}"
        values["seu_force_net"] = values["seu_force_net"].rstrip()
        values["seu_release_net"] = values["seu_release_net"].rstrip()
        values["seu_display_net"] = values["seu_display_net"].rstrip()

        if len(values["seu_force_net"]) == 0:
            logging.warning("No SEU wires!")
            values["seu_force_net"] = "    // No SEU wires found !\n"
            values["seu_release_net"] = "    // No SEU wires found !\n"
            values["seu_display_net"] = "    // No SEU wires found !\n"
        else:
            values["seu_force_net"] = "    case (wireid)\n" + values["seu_force_net"] + "\n    endcase\n"
            values["seu_release_net"] = "    case (wireid)\n" + values["seu_release_net"] + "\n    endcase\n"
            values["seu_display_net"] = "    case (wireid)\n" + values["seu_display_net"] + "\n    endcase\n"

        values["see_full_list"] += "\n"
        tfile = os.path.join(self.script_dir, self.config.get("seeg", "template"))
        logging.info("Taking template from '%s'", tfile)

        fname = self.options.ofile
        logging.info("SEE file is stored to '%s'", fname)

        generate_from_template(fname, tfile, values)


def main():
    OptionParser.format_epilog = lambda self, formatter: self.epilog
    parser = OptionParser(version=f"SEEG {tmrg_version()}", usage="%prog [options] fileName", epilog=EPILOG)
    parser.add_option(
        "-v", "--verbose", dest="verbose", action="count", default=0, help="More verbose output (use: -v, -vv, -vvv..)"
    )
    parser.add_option(
        "", "--doc", dest="doc", action="store_true", default=False, help="Open documentation in web browser"
    )
    parser.add_option("-l", "--lib", dest="libs", action="append", default=[], help="Library")
    parser.add_option("", "--spaces", dest="spaces", default=2, type=int)
    parser.add_option("-e", "--exclude", dest="exlude", default="", help="Exlude nets from output file")
    parser.add_option("-o", "--output-file", dest="ofile", default="see.v", help="Output file name")
    parser.add_option(
        "",
        "--inputs-set",
        dest="inputsSet",
        action="store_true",
        default=False,
        help="Generete SET also on inputs of the module",
    )
    parser.add_option(
        "",
        "--generate-report",
        dest="generateBugReport",
        action="store_true",
        default=False,
        help="Generate bug report",
    )
    parser.add_option("", "--include", dest="include", action="store_true", default=False, help="Include include files")
    parser.add_option(
        "",
        "--inc-dir",
        dest="inc_dir",
        action="append",
        default=[],
        help="Directory where to look for include files (use option --include to actualy include the files during preprocessing)",
    )
    parser.add_option("", "--stats", dest="stats", action="store_true", help="Print statistics")
    parser.add_option("", "--top-module", dest="top_module", action="store", default="", help="Specify top module name")

    log_formatter = logging.Formatter("[%(levelname)-7s] %(message)s")
    root_logger = logging.getLogger()
    root_logger.setLevel(logging.WARNING)
    console_handler = logging.StreamHandler()
    console_handler.setFormatter(log_formatter)
    root_logger.addHandler(console_handler)
    exit_code = 0
    try:
        options, args = parser.parse_args()

        if options.generateBugReport:
            bug_report_dir = "bugReport_%s_%s" % (getpass.getuser(), time.strftime("%d%m%Y_%H%M%S"))
            options.bugReportDir = bug_report_dir
            make_sure_dir_exists(bug_report_dir)
            file_handler_bug = logging.FileHandler(os.path.join(bug_report_dir, "log.txt"))
            file_handler_bug.setFormatter(log_formatter)
            file_handler_bug.setLevel(logging.DEBUG)
            logging.getLogger().addHandler(file_handler_bug)
            logging.info("Creating debug report in location '%s'", bug_report_dir)
            logging.debug("Creating log file '%s'", options.log)

        if options.verbose == 0:
            logging.getLogger().setLevel(logging.WARNING)
        if options.verbose == 1:
            logging.getLogger().setLevel(logging.INFO)
        elif options.verbose == 2:
            logging.getLogger().setLevel(logging.DEBUG)

        if options.doc:
            start_documentation()
            return

        if len(args) != 1:
            raise OptParseError("You have to specify netlist file name. (like r2g.v)")

        if not options.ofile:
            raise OptParseError("You have to specify output file name.")

        seeg = SEE(options, args)
        seeg.parse()
        seeg.elaborate()
        seeg.generate()
    except ErrorMessage as er:
        logging.error(er)
        exit_code = 1
    except OptParseError as er:
        logging.error(er)
        exit_code = 2
    root_logger.handlers = []
    sys.exit(exit_code)


if __name__ == "__main__":
    main()
