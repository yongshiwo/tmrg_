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
from .toolset import epilog, start_documentation, tmrg_version
from .verilog_elaborator import ErrorMessage, read_file


class TBG(TMR):
    def __init__(self, options, args):
        TMR.__init__(self, options, args)

    def loadVoterDefinition(self, voterName="majorityVoterTB"):
        vfile = os.path.join(self.scriptDir, self.config.get("tmrg", "voter_definition"))
        logging.info("Taking voter declaration from %s", vfile)
        return read_file(vfile).replace("majorityVoter", voterName)

    def generate(self):
        logging.debug("")
        oStr = ""
        for module in self.global_namespace.modules:
            voterName = module + "Voter"
            oStr += "`ifdef TMR\n" + self.loadVoterDefinition(voterName=voterName) + "`endif\n\n"
            oStr += f"module {module}Wrapper;\n"

            oStr += "\n// - - - - - - - - - - - - - - Parameters section  - - - - - - - - - - - - - -\n"

            parameters = ""
            psep = "\n    "
            for k in self.global_namespace.modules[module].params:
                param = self.global_namespace.modules[module].params[k]
                if param.param_type == "localparam":
                    continue

                oStr += "  " + str(param)
                parameters += f"{psep}.{k}({k})"
                psep = ",\n    "

            if len(parameters):
                parameters = "\n`ifndef NETLIST\n  #(" + parameters + "\n  )\n`endif\n "

            oStr += "\n// - - - - - - - - - - - - - - Input/Output section  - - - - - - - - - - - - -\n"

            for ioName in sorted(self.global_namespace.modules[module].io):
                io = self.global_namespace.modules[module].io[ioName]
                if io.direction == "input":
                    oStr += f"  input {''.join((str(i) for i in io.packed))} {ioName};\n"
                elif io.direction == "output":
                    oStr += f"  output {''.join((str(i) for i in io.packed))} {ioName};\n"
                else:
                    logging.warning("Unsupported IO type: %s", io.direction)

            oStr += "\n// - - - - - - - - - - - - - Device Under Test section - - - - - - - - - - - -\n"
            oStr += "\n`ifdef TMR\n"

            for ioName in sorted(self.global_namespace.modules[module].io):
                if self.global_namespace.modules[module].nets[ioName].triplicate:
                    io = self.global_namespace.modules[module].io[ioName]
                    if io.direction == "input":
                        oStr += f"  // fanout for {ioName}\n"
                        for ext in self.EXT:
                            oStr += f"  wire {''.join((str(i) for i in io.packed))} {ioName}{ext}={ioName};\n"
                    elif io.direction == "output":
                        oStr += f"  // voter for {ioName}\n"
                        for ext in self.EXT:
                            oStr += f"  wire {''.join((str(i) for i in io.packed))} {ioName}{ext};\n"
                        oStr += f"  wire {ioName}TmrError;\n"

                        _len = self.global_namespace.modules[module].io[ioName].voter_size()
                        width = ""
                        if _len != "1":
                            width += f"#(.WIDTH({_len})) "

                        oStr += f"  {voterName} {width}{ioName + 'Voter'} (\n"
                        oStr += f"    .inA({ioName}A),\n"
                        oStr += f"    .inB({ioName}B),\n"
                        oStr += f"    .inC({ioName}C),\n"
                        oStr += f"    .out({ioName}),\n"
                        oStr += f"    .tmrErr({ioName}TmrError)\n"
                        oStr += "  );\n"

                    else:
                        logging.warning("Unsupported IO type: %s", io.direction)

            # dut tmr instantiation
            oStr += f"  {module}TMR{parameters} dut (\n"
            sep = "    "
            for ioName in sorted(self.global_namespace.modules[module].io):
                if self.global_namespace.modules[module].nets[ioName].triplicate:
                    for ext in self.EXT:
                        oStr += f"{sep}.{ioName}{ext}({ioName}{ext})"
                        sep = ",\n    "
                else:
                    oStr += f"{sep}.{ioName}({ioName})"
                    sep = ",\n    "
            oStr += "\n  );\n"
            oStr += "`else\n"

            # dut instantiation
            oStr += f"  {module}{parameters} dut (\n"
            sep = "    "

            for ioName in sorted(self.global_namespace.modules[module].io):
                oStr += f"{sep}.{ioName}({ioName})"
                sep = ",\n    "
            oStr += "\n  );\n"
            oStr += "`endif\n"

            oStr += "\n// - - - - - - - - - - - - Timing annotation section - - - - - - - - - - - - -\n"
            oStr += f"""`ifdef NETLIST
  initial
`ifdef TMR
    $sdf_annotate("{module}TMR.sdf", dut, ,"sdf.log");
`else
    $sdf_annotate("{module}.sdf", dut, ,"sdf.log");
`endif
`endif
"""

            oStr += "\n// - - - - - - - - - - - - - - - VCD section - - - - - - - - - - - - - - - - -\n"
            oStr += f"""
`ifdef VCD
  initial begin
     $dumpfile("{module}.vcd");
     $dumpvars(0, dut);
  end
`endif
"""

            oStr += "endmodule\n"
        if self.options.outputFname != "":
            logging.info("Writing testbench to %s", self.options.outputFname)
            f = open(self.options.outputFname, "w")
            f.write(oStr)
            f.close()
        else:
            print(oStr)


def main():
    OptionParser.format_epilog = lambda self, formatter: self.epilog
    parser = OptionParser(version=f"WRG {tmrg_version()}", usage="%prog [options] fileName", epilog=epilog)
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

    logFormatter = logging.Formatter("[%(levelname)-7s] %(message)s")
    rootLogger = logging.getLogger()
    rootLogger.setLevel(logging.WARNING)
    consoleHandler = logging.StreamHandler()
    consoleHandler.setFormatter(logFormatter)
    rootLogger.addHandler(consoleHandler)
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
        tbg.elaborate(allowMissingModules=True)
        tbg.generate()
    except ErrorMessage as er:
        logging.error(er)
        exit_code = 1
    except OptParseError as er:
        logging.error(er)
        exit_code = 2
    rootLogger.handlers = []
    sys.exit(exit_code)


if __name__ == "__main__":
    main()
