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

import logging
import os
import sys
from optparse import OptionParser, OptParseError

from .tmrg import TMR
from .toolset import EPILOG, start_documentation, tmrg_version
from .verilog_elaborator import ErrorMessage, read_file


class TBG(TMR):
    def __init__(self, options, args):
        TMR.__init__(self, options, args)

    def load_voter_definition(self, voter_name="majorityVoterTB"):
        vfile = os.path.join(self.script_dir, self.config.get("tmrg", "voter_definition"))
        logging.info("Taking voter declaration from %s", vfile)
        return read_file(vfile).replace("majorityVoter", voter_name)

    def generate(self):
        logging.debug("")
        o_str = ""
        for module in self.global_namespace.modules:
            voter_name = module + "Voter"
            o_str += "`ifdef TMR\n" + self.load_voter_definition(voter_name=voter_name) + "`endif\n\n"
            o_str += f"module {module}Wrapper;\n"

            o_str += "\n// - - - - - - - - - - - - - - Parameters section  - - - - - - - - - - - - - -\n"

            parameters = ""
            psep = "\n    "
            for k in self.global_namespace.modules[module].params:
                param = self.global_namespace.modules[module].params[k]
                if param.param_type == "localparam":
                    continue

                o_str += "  " + str(param)
                parameters += f"{psep}.{k}({k})"
                psep = ",\n    "

            if len(parameters):
                parameters = "\n`ifndef NETLIST\n  #(" + parameters + "\n  )\n`endif\n "

            o_str += "\n// - - - - - - - - - - - - - - Input/Output section  - - - - - - - - - - - - -\n"

            for io_name in sorted(self.global_namespace.modules[module].io):
                io = self.global_namespace.modules[module].io[io_name]
                if io.direction == "input":
                    o_str += f"  input {''.join((str(i) for i in io.packed))} {io_name};\n"
                elif io.direction == "output":
                    o_str += f"  output {''.join((str(i) for i in io.packed))} {io_name};\n"
                else:
                    logging.warning("Unsupported IO type: %s", io.direction)

            o_str += "\n// - - - - - - - - - - - - - Device Under Test section - - - - - - - - - - - -\n"
            o_str += "\n`ifdef TMR\n"

            for io_name in sorted(self.global_namespace.modules[module].io):
                if self.global_namespace.modules[module].nets[io_name].triplicate:
                    io = self.global_namespace.modules[module].io[io_name]
                    if io.direction == "input":
                        o_str += f"  // fanout for {io_name}\n"
                        for ext in self.ext:
                            o_str += f"  wire {''.join((str(i) for i in io.packed))} {io_name}{ext}={io_name};\n"
                    elif io.direction == "output":
                        o_str += f"  // voter for {io_name}\n"
                        for ext in self.ext:
                            o_str += f"  wire {''.join((str(i) for i in io.packed))} {io_name}{ext};\n"
                        o_str += f"  wire {io_name}TmrError;\n"

                        _len = self.global_namespace.modules[module].io[io_name].voter_size()
                        width = ""
                        if _len != "1":
                            width += f"#(.WIDTH({_len})) "

                        o_str += f"  {voter_name} {width}{io_name + 'Voter'} (\n"
                        o_str += f"    .inA({io_name}A),\n"
                        o_str += f"    .inB({io_name}B),\n"
                        o_str += f"    .inC({io_name}C),\n"
                        o_str += f"    .out({io_name}),\n"
                        o_str += f"    .tmrErr({io_name}TmrError)\n"
                        o_str += "  );\n"

                    else:
                        logging.warning("Unsupported IO type: %s", io.direction)

            # dut tmr instantiation
            o_str += f"  {module}TMR{parameters} dut (\n"
            sep = "    "
            for io_name in sorted(self.global_namespace.modules[module].io):
                if self.global_namespace.modules[module].nets[io_name].triplicate:
                    for ext in self.ext:
                        o_str += f"{sep}.{io_name}{ext}({io_name}{ext})"
                        sep = ",\n    "
                else:
                    o_str += f"{sep}.{io_name}({io_name})"
                    sep = ",\n    "
            o_str += "\n  );\n"
            o_str += "`else\n"

            # dut instantiation
            o_str += f"  {module}{parameters} dut (\n"
            sep = "    "

            for io_name in sorted(self.global_namespace.modules[module].io):
                o_str += f"{sep}.{io_name}({io_name})"
                sep = ",\n    "
            o_str += "\n  );\n"
            o_str += "`endif\n"

            o_str += "\n// - - - - - - - - - - - - Timing annotation section - - - - - - - - - - - - -\n"
            o_str += f"""`ifdef NETLIST
  initial
`ifdef TMR
    $sdf_annotate("{module}TMR.sdf", dut, ,"sdf.log");
`else
    $sdf_annotate("{module}.sdf", dut, ,"sdf.log");
`endif
`endif
"""

            o_str += "\n// - - - - - - - - - - - - - - - VCD section - - - - - - - - - - - - - - - - -\n"
            o_str += f"""
`ifdef VCD
  initial begin
     $dumpfile("{module}.vcd");
     $dumpvars(0, dut);
  end
`endif
"""

            o_str += "endmodule\n"
        if self.options.outputFname != "":
            logging.info("Writing testbench to %s", self.options.outputFname)
            f = open(self.options.outputFname, "w")
            f.write(o_str)
            f.close()
        else:
            print(o_str)


def main():
    OptionParser.format_epilog = lambda self, formatter: self.epilog
    parser = OptionParser(version=f"WRG {tmrg_version()}", usage="%prog [options] fileName", epilog=EPILOG)
    parser.add_option(
        "-v", "--verbose", dest="verbose", action="count", default=0, help="More verbose output (use: -v, -vv, -vvv..)"
    )
    parser.add_option(
        "", "--doc", dest="doc", action="store_true", default=False, help="Open documentation in web browser"
    )
    parser.add_option("-l", "--lib", dest="libs", action="append", default=[], help="Library")
    parser.add_option("-c", "--config", dest="config", action="append", default=[], help="Load config file")
    parser.add_option("-w", "--constrain", dest="constrain", action="append", default=[], help="Load config file")
    parser.add_option("-o", "--output-file", dest="outputFname", default="", help="Output file name")
    parser.add_option(
        "",
        "--generate-report",
        dest="generateBugReport",
        action="store_true",
        default=False,
        help="Generate bug report",
    )
    parser.add_option("", "--stats", dest="stats", action="store_true", help="Print statistics")
    parser.add_option(
        "", "--include", dest="include", action="store_true", default="false", help="Include include files"
    )
    parser.add_option("", "--inc-dir", dest="inc_dir", action="append", default=[], help="Include directories")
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
            raise OptParseError("You have to specify verilog file name. ")

        tbg = TBG(options, args)
        tbg.parse()
        tbg.elaborate(allow_missing_modules=True)
        tbg.generate()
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
