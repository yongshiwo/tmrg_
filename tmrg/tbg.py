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
import re
import sys
from optparse import OptionParser, OptParseError

from .tmrg import TMR
from .toolset import EPILOG, start_documentation, tmrg_version
from .verilog_elaborator import ErrorMessage, LinearExpression, read_file


class TBG(TMR):
    def __init__(self, options, args):
        TMR.__init__(self, options, args)

    def load_voter_definition(self, voterName="majorityVoterTB"):
        vfile = os.path.join(self.script_dir, self.config.get("tmrg", "voter_definition"))
        logging.info("Taking voter declaration from %s", vfile)
        return read_file(vfile).replace("majorityVoter", voterName)

    def generate(self):
        rename_tb = self.options.tbName != "" and len(self.global_namespace.modules)

        logging.debug("")
        tmrerrors = []  # store for formal analysis
        oStr = "`timescale 1 ps / 1 ps\n"
        voterCell = "majorityVoterTB"
        oStr += self.load_voter_definition(voterCell) + "\n"
        for module in self.global_namespace.modules:
            clocks = []
            resets = []
            if rename_tb:
                oStr += f"module {self.options.tbName};\n"
            else:
                oStr += f"module {module}_test;\n"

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
            # initial declaration
            for ioName in sorted(self.global_namespace.modules[module].io):
                io = self.global_namespace.modules[module].io[ioName]
                packed_ranges_str = " ".join([str(k) for k in io.packed])
                unpacked_ranges_str = " ".join([str(k) for k in io.unpacked])

                if io.direction == "input":
                    oStr += f"  reg {packed_ranges_str} {ioName} {unpacked_ranges_str};\n"

                    if ioName.lower().find("clk") >= 0 or ioName.lower().find("clock") >= 0:
                        clocks.append(ioName)
                    if ioName.lower().find("rst") >= 0 or ioName.lower().find("reset") >= 0:
                        resets.append(ioName)

                elif io.direction == "output":
                    oStr += f"  wire {packed_ranges_str} {ioName} {unpacked_ranges_str};\n"

                else:
                    logging.warning("Unsupported IO type: %s", io.direction)

            oStr += "\n// - - - - - - - - - - - - - Device Under Test section - - - - - - - - - - - -\n"
            oStr += "\n`ifdef TMR\n"
            # initial declaration
            for ioName in sorted(self.global_namespace.modules[module].io):
                if not self.global_namespace.modules[module].nets[ioName].triplicate:
                    continue

                io = self.global_namespace.modules[module].io[ioName]
                packed_ranges_str = " ".join([str(k) for k in io.packed])
                unpacked_ranges_str = " ".join([str(k) for k in io.unpacked])

                if io.direction == "input":
                    oStr += f"  // fanout for {ioName}\n"
                    for ext in self.ext:
                        oStr += "  wire %s %s%s %s=%s;\n" % (
                            packed_ranges_str,
                            ioName,
                            ext,
                            unpacked_ranges_str,
                            ioName,
                        )
                elif io.direction == "output":
                    oStr += f"  // voter for {ioName}\n"
                    for ext in self.ext:
                        oStr += f"  wire {packed_ranges_str} {ioName}{ext} {unpacked_ranges_str};\n"
                    oStr += f"  wire {ioName}TmrError;\n"
                    tmrerrors.append(f"{ioName}TmrError")

                    width = ""
                    _len = self.global_namespace.modules[module].io[ioName].voter_size()

                    if _len != "1":
                        width += f"#(.WIDTH({_len})) "

                    indent = "  "
                    for i, unpacked_range in enumerate(io.unpacked):
                        varname = "gen_%s%d" % (ioName, i)
                        oStr += indent + f"genvar {varname};\n"

                        _start = "((%s>%s) ? %s : %s )" % (
                            unpacked_range.left,
                            unpacked_range.right,
                            unpacked_range.right,
                            unpacked_range.left,
                        )
                        _stop = "((%s>%s) ? %s : %s )" % (
                            unpacked_range.left,
                            unpacked_range.right,
                            unpacked_range.left,
                            unpacked_range.right,
                        )
                        _for = "%sfor(%s=%s; %s <= %s; %s=%s+1) begin : %s_fanout\n" % (
                            indent,
                            varname,
                            _start,
                            varname,
                            _stop,
                            varname,
                            varname,
                            varname,
                        )

                        oStr += _for + "\n"
                        indent += "  "

                    if len(io.unpacked):
                        for i, unpacked_range in enumerate(io.unpacked):
                            varname = "gen_%s%d" % (ioName, i)
                            oStr += indent + f"{voterCell} {width}{ioName + 'Voter'} (\n"
                            oStr += indent + f"  .inA({ioName}A[{varname}]),\n"
                            oStr += indent + f"  .inB({ioName}B[{varname}]),\n"
                            oStr += indent + f"  .inC({ioName}C[{varname}]),\n"
                            oStr += indent + f"  .out({ioName} [{varname}]),\n"
                            oStr += indent + f"  .tmrErr({ioName}TmrError)\n"
                            oStr += indent + ");\n"
                    else:
                        oStr += indent + f"{voterCell} {width}{ioName + 'Voter'} (\n"
                        oStr += indent + f"  .inA({ioName}A),\n"
                        oStr += indent + f"  .inB({ioName}B),\n"
                        oStr += indent + f"  .inC({ioName}C),\n"
                        oStr += indent + f"  .out({ioName}),\n"
                        oStr += indent + f"  .tmrErr({ioName}TmrError)\n"
                        oStr += indent + ");\n"

                    for i in range(len(io.unpacked)):
                        indent = indent[:-2]
                        oStr += f"{indent}end\n"

                else:
                    logging.warning("Unsupported IO type: %s", io.direction)

            # dut tmr instantiation
            oStr += f"  {module}TMR{parameters} {self.options.dutName} (\n"
            sep = "    "
            for ioName in sorted(self.global_namespace.modules[module].io):
                if self.global_namespace.modules[module].nets[ioName].triplicate:
                    for ext in self.ext:
                        oStr += f"{sep}.{ioName}{ext}({ioName}{ext})"
                        sep = ",\n    "
                else:
                    oStr += f"{sep}.{ioName}({ioName})"
                    sep = ",\n    "
            oStr += "\n  );\n"
            oStr += "`else\n"
            # dut instantiation
            oStr += f"  {module}{parameters} {self.options.dutName} (\n"
            sep = "    "
            for ioName in sorted(self.global_namespace.modules[module].io):
                oStr += f"{sep}.{ioName}({ioName})"
                sep = ",\n    "
            oStr += "\n  );\n"
            oStr += "`endif\n"

            tmrerr = "tmr_error"
            oStr += "\n// - - - - - - - - - - - - Optional formal SEU injection section - - - - - - - - - - - - -\n"
            oStr += "`ifdef FRMSVA\n"
            oStr += "`ifdef TMR\n"
            oStr += "`ifdef NETLIST\n"
            for terr in tmrerrors:
                oStr += "  ASSERT_ERROUT_%s : assert property ( @(posedge Clk) %s == 1'b0);\n" % (
                    terr.upper().replace("TMRERR", ""),
                    terr,
                )
            oStr += '`include "seu_assert.sv"\n'
            oStr += "`endif\n"
            oStr += "`endif\n"
            oStr += "`endif\n"
            oStr += "\n// - - - - - - - - - - - - Timing annotation section - - - - - - - - - - - - -\n"
            oStr += "`ifdef SDF\n"
            oStr += "`ifndef FRMSVA\n"
            oStr += "  initial\n"
            oStr += f'    $sdf_annotate("r2g.sdf", {self.options.dutName}, ,"sdf.log");\n'
            oStr += "`endif\n"
            oStr += "`endif\n"
            oStr += "\n// - - - - - - - - - - - - - - - VCD section - - - - - - - - - - - - - - - - -\n"
            oStr += "`ifdef VCD\n"
            oStr += "`ifndef FRMSVA\n"
            oStr += "  initial begin\n"
            oStr += f'     $dumpfile("{module}.vcd");\n'
            oStr += f"     $dumpvars(0, {self.options.dutName});\n"
            oStr += "  end\n"
            oStr += "`endif\n"
            oStr += "`endif\n"
            oStr += "\n// - - - - - - - - - - - - Single Event Effect section - - - - - - - - - - - -\n"
            oStr += "`ifdef SEE\n"
            oStr += "`ifndef FRMSVA\n"
            oStr += "  reg     see_enable=0;             // enables SEE generator\n"
            oStr += "  reg     see_active=0;             // high during any SEE event\n"
            oStr += "  integer see_next_time=0;          // time until the next SEE event\n"
            oStr += "  integer see_duration=0;           // duration of the next SEE event\n"
            oStr += "  integer see_wire_id=0;            // wire to be affected by the next SEE event\n"
            oStr += "  integer see_max_wire_id=0;        // number of wires in the design which can be affected by SEE event\n"
            oStr += "  integer see_max_upset_time=1000;  // 1 ns  (change if you are using different timescale)\n"
            oStr += "  integer see_delay=100_000;        // 100 ns (change if you are using different timescale)\n"
            oStr += "  integer see_counter=0;            // number of simulated SEE events\n"
            oStr += "\n"
            oStr += '  `include "see.v"\n'
            oStr += "\n"
            oStr += "  // get number of wires which can be affected by SEE\n"
            oStr += "  initial\n"
            oStr += "    see_max_net (see_max_wire_id);\n"
            oStr += "\n"
            oStr += "\n"
            oStr += "  always\n"
            oStr += "    begin\n"
            oStr += "      if (see_enable)\n"
            oStr += "        begin\n"
            oStr += "          // randomize time, duration, and wire of the next SEE\n"
            oStr += "          see_next_time = #(see_delay/2) {$urandom()} % see_delay;\n"
            oStr += "          see_duration = {$urandom()} % (see_max_upset_time-1) + 1;  // SEE time is from 1 - see_max_upset_time ns\n"
            oStr += "          see_wire_id   = {$urandom()} % see_max_wire_id;\n"
            oStr += "\n"
            oStr += "          // wait for SEE\n"
            oStr += "          #(see_next_time);\n"
            oStr += "\n"
            oStr += "          // SEE happens here! Toggle the selected wire.\n"
            oStr += "          see_counter=see_counter+1;\n"
            oStr += "          see_active=1;\n"
            oStr += "          see_force_net(see_wire_id);\n"
            oStr += "          see_display_net(see_wire_id); // probably you want to comment this line ?\n"
            oStr += "          #(see_duration);\n"
            oStr += "          see_release_net(see_wire_id);\n"
            oStr += "          see_active=0;\n"
            oStr += "        end\n"
            oStr += "      else\n"
            oStr += "        #10;\n"
            oStr += "    end\n"
            oStr += "\n"
            oStr += "`endif\n"
            oStr += "`endif\n"

            # initial
            oStr += "\n// - - - - - - - - - - - - - Actual testbench section  - - - - - - - - - - - -\n"
            oStr += "`ifndef FRMSVA\n"
            oStr += "  initial\n"
            oStr += "    begin\n"
            resetsRelease = ""
            for ioName in sorted(self.global_namespace.modules[module].io):
                io = self.global_namespace.modules[module].io[ioName]
                if io.direction == "input":
                    if ioName in resets:
                        if ioName.find("n") >= 0 or ioName.find("b") >= 0:
                            oStr += f"      {ioName}=0;\n"
                            resetsRelease = f"      {ioName}=1;\n"
                        else:
                            oStr += f"      {ioName}=1;\n"
                            resetsRelease = f"      {ioName}=0;\n"
                    else:
                        if not io.unpacked:
                            oStr += f"      {ioName}=0;\n"
            if len(resetsRelease):
                oStr += "      #10_000\n" + resetsRelease
            oStr += "`ifdef SEE\n"
            oStr += "      // enable SEE after 1ms\n"
            oStr += "      #1000_000 see_enable=1;\n"
            oStr += '      $display("Enabling SEE generation");\n'
            oStr += "`endif\n"
            oStr += "      // finish simulation after 1ms\n"
            oStr += "      #1000_000 $finish;\n"
            oStr += "    end\n"

            oStr += "\n"
            for clock in clocks:

                def guess_clk_freq(clkName):
                    try:
                        return int(1e6 / float(re.search(r"\d+", clock).group()))
                    except (AttributeError, ValueError, ZeroDivisionError):
                        return 1e5

                param_name = "".join(x.capitalize() for x in clock.split("_")) + "Period"
                oStr += "  localparam %s = %d;\n" % (param_name, guess_clk_freq(clock))
                oStr += "  initial\n"
                oStr += "    begin\n"
                oStr += "      #1000;\n"
                oStr += "      forever\n"
                oStr += "        begin\n"
                oStr += f"          {clock} = !{clock};\n"
                oStr += f"          #({param_name}/2);\n"
                oStr += "        end\n"
                oStr += "    end\n"

            oStr += "`endif\n"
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
    parser = OptionParser(version=f"TBG {tmrg_version()}", usage="%prog [options] fileName", epilog=EPILOG)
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
    parser.add_option(
        "",
        "--tb-name",
        dest="tbName",
        default="",
        help="Testbench name. If not provided the the name will be <module>_test",
    )
    parser.add_option("", "--dut-name", dest="dutName", default="dut", help="DUT name in the testbench")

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
        tbg.elaborate(allow_missing_modules=True)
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
