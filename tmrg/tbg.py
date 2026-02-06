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

    def load_voter_definition(self, voter_name="majorityVoterTB"):
        vfile = os.path.join(self.script_dir, self.config.get("tmrg", "voter_definition"))
        logging.info("Taking voter declaration from %s", vfile)
        return read_file(vfile).replace("majorityVoter", voter_name)

    def generate(self):
        rename_tb = self.options.tbName != "" and len(self.global_namespace.modules)

        logging.debug("")
        tmrerrors = []  # store for formal analysis
        o_str = "`timescale 1 ps / 1 ps\n"
        voterCell = "majorityVoterTB"
        o_str += self.load_voter_definition(voterCell) + "\n"
        for module in self.global_namespace.modules:
            clocks = []
            resets = []
            if rename_tb:
                o_str += f"module {self.options.tbName};\n"
            else:
                o_str += f"module {module}_test;\n"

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
            # initial declaration
            for io_name in sorted(self.global_namespace.modules[module].io):
                io = self.global_namespace.modules[module].io[io_name]
                packed_ranges_str = " ".join([str(k) for k in io.packed])
                unpacked_ranges_str = " ".join([str(k) for k in io.unpacked])

                if io.direction == "input":
                    o_str += f"  reg {packed_ranges_str} {io_name} {unpacked_ranges_str};\n"

                    if io_name.lower().find("clk") >= 0 or io_name.lower().find("clock") >= 0:
                        clocks.append(io_name)
                    if io_name.lower().find("rst") >= 0 or io_name.lower().find("reset") >= 0:
                        resets.append(io_name)

                elif io.direction == "output":
                    o_str += f"  wire {packed_ranges_str} {io_name} {unpacked_ranges_str};\n"

                else:
                    logging.warning("Unsupported IO type: %s", io.direction)

            o_str += "\n// - - - - - - - - - - - - - Device Under Test section - - - - - - - - - - - -\n"
            o_str += "\n`ifdef TMR\n"
            # initial declaration
            for io_name in sorted(self.global_namespace.modules[module].io):
                if not self.global_namespace.modules[module].nets[io_name].triplicate:
                    continue

                io = self.global_namespace.modules[module].io[io_name]
                packed_ranges_str = " ".join([str(k) for k in io.packed])
                unpacked_ranges_str = " ".join([str(k) for k in io.unpacked])

                if io.direction == "input":
                    o_str += f"  // fanout for {io_name}\n"
                    for ext in self.ext:
                        o_str += "  wire %s %s%s %s=%s;\n" % (
                            packed_ranges_str,
                            io_name,
                            ext,
                            unpacked_ranges_str,
                            io_name,
                        )
                elif io.direction == "output":
                    o_str += f"  // voter for {io_name}\n"
                    for ext in self.ext:
                        o_str += f"  wire {packed_ranges_str} {io_name}{ext} {unpacked_ranges_str};\n"
                    o_str += f"  wire {io_name}TmrError;\n"
                    tmrerrors.append(f"{io_name}TmrError")

                    width = ""
                    _len = self.global_namespace.modules[module].io[io_name].voter_size()

                    if _len != "1":
                        width += f"#(.WIDTH({_len})) "

                    indent = "  "
                    for i, unpacked_range in enumerate(io.unpacked):
                        varname = "gen_%s%d" % (io_name, i)
                        o_str += indent + f"genvar {varname};\n"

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

                        o_str += _for + "\n"
                        indent += "  "

                    if len(io.unpacked):
                        for i, unpacked_range in enumerate(io.unpacked):
                            varname = "gen_%s%d" % (io_name, i)
                            o_str += indent + f"{voterCell} {width}{io_name + 'Voter'} (\n"
                            o_str += indent + f"  .inA({io_name}A[{varname}]),\n"
                            o_str += indent + f"  .inB({io_name}B[{varname}]),\n"
                            o_str += indent + f"  .inC({io_name}C[{varname}]),\n"
                            o_str += indent + f"  .out({io_name} [{varname}]),\n"
                            o_str += indent + f"  .tmrErr({io_name}TmrError)\n"
                            o_str += indent + ");\n"
                    else:
                        o_str += indent + f"{voterCell} {width}{io_name + 'Voter'} (\n"
                        o_str += indent + f"  .inA({io_name}A),\n"
                        o_str += indent + f"  .inB({io_name}B),\n"
                        o_str += indent + f"  .inC({io_name}C),\n"
                        o_str += indent + f"  .out({io_name}),\n"
                        o_str += indent + f"  .tmrErr({io_name}TmrError)\n"
                        o_str += indent + ");\n"

                    for i in range(len(io.unpacked)):
                        indent = indent[:-2]
                        o_str += f"{indent}end\n"

                else:
                    logging.warning("Unsupported IO type: %s", io.direction)

            # dut tmr instantiation
            o_str += f"  {module}TMR{parameters} {self.options.dutName} (\n"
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
            o_str += f"  {module}{parameters} {self.options.dutName} (\n"
            sep = "    "
            for io_name in sorted(self.global_namespace.modules[module].io):
                o_str += f"{sep}.{io_name}({io_name})"
                sep = ",\n    "
            o_str += "\n  );\n"
            o_str += "`endif\n"

            tmrerr = "tmr_error"
            o_str += "\n// - - - - - - - - - - - - Optional formal SEU injection section - - - - - - - - - - - - -\n"
            o_str += "`ifdef FRMSVA\n"
            o_str += "`ifdef TMR\n"
            o_str += "`ifdef NETLIST\n"
            for terr in tmrerrors:
                o_str += "  ASSERT_ERROUT_%s : assert property ( @(posedge Clk) %s == 1'b0);\n" % (
                    terr.upper().replace("TMRERR", ""),
                    terr,
                )
            o_str += '`include "seu_assert.sv"\n'
            o_str += "`endif\n"
            o_str += "`endif\n"
            o_str += "`endif\n"
            o_str += "\n// - - - - - - - - - - - - Timing annotation section - - - - - - - - - - - - -\n"
            o_str += "`ifdef SDF\n"
            o_str += "`ifndef FRMSVA\n"
            o_str += "  initial\n"
            o_str += f'    $sdf_annotate("r2g.sdf", {self.options.dutName}, ,"sdf.log");\n'
            o_str += "`endif\n"
            o_str += "`endif\n"
            o_str += "\n// - - - - - - - - - - - - - - - VCD section - - - - - - - - - - - - - - - - -\n"
            o_str += "`ifdef VCD\n"
            o_str += "`ifndef FRMSVA\n"
            o_str += "  initial begin\n"
            o_str += f'     $dumpfile("{module}.vcd");\n'
            o_str += f"     $dumpvars(0, {self.options.dutName});\n"
            o_str += "  end\n"
            o_str += "`endif\n"
            o_str += "`endif\n"
            o_str += "\n// - - - - - - - - - - - - Single Event Effect section - - - - - - - - - - - -\n"
            o_str += "`ifdef SEE\n"
            o_str += "`ifndef FRMSVA\n"
            o_str += "  reg     see_enable=0;             // enables SEE generator\n"
            o_str += "  reg     see_active=0;             // high during any SEE event\n"
            o_str += "  integer see_next_time=0;          // time until the next SEE event\n"
            o_str += "  integer see_duration=0;           // duration of the next SEE event\n"
            o_str += "  integer see_wire_id=0;            // wire to be affected by the next SEE event\n"
            o_str += "  integer see_max_wire_id=0;        // number of wires in the design which can be affected by SEE event\n"
            o_str += "  integer see_max_upset_time=1000;  // 1 ns  (change if you are using different timescale)\n"
            o_str += "  integer see_delay=100_000;        // 100 ns (change if you are using different timescale)\n"
            o_str += "  integer see_counter=0;            // number of simulated SEE events\n"
            o_str += "\n"
            o_str += '  `include "see.v"\n'
            o_str += "\n"
            o_str += "  // get number of wires which can be affected by SEE\n"
            o_str += "  initial\n"
            o_str += "    see_max_net (see_max_wire_id);\n"
            o_str += "\n"
            o_str += "\n"
            o_str += "  always\n"
            o_str += "    begin\n"
            o_str += "      if (see_enable)\n"
            o_str += "        begin\n"
            o_str += "          // randomize time, duration, and wire of the next SEE\n"
            o_str += "          see_next_time = #(see_delay/2) {$urandom()} % see_delay;\n"
            o_str += "          see_duration = {$urandom()} % (see_max_upset_time-1) + 1;  // SEE time is from 1 - see_max_upset_time ns\n"
            o_str += "          see_wire_id   = {$urandom()} % see_max_wire_id;\n"
            o_str += "\n"
            o_str += "          // wait for SEE\n"
            o_str += "          #(see_next_time);\n"
            o_str += "\n"
            o_str += "          // SEE happens here! Toggle the selected wire.\n"
            o_str += "          see_counter=see_counter+1;\n"
            o_str += "          see_active=1;\n"
            o_str += "          see_force_net(see_wire_id);\n"
            o_str += "          see_display_net(see_wire_id); // probably you want to comment this line ?\n"
            o_str += "          #(see_duration);\n"
            o_str += "          see_release_net(see_wire_id);\n"
            o_str += "          see_active=0;\n"
            o_str += "        end\n"
            o_str += "      else\n"
            o_str += "        #10;\n"
            o_str += "    end\n"
            o_str += "\n"
            o_str += "`endif\n"
            o_str += "`endif\n"

            # initial
            o_str += "\n// - - - - - - - - - - - - - Actual testbench section  - - - - - - - - - - - -\n"
            o_str += "`ifndef FRMSVA\n"
            o_str += "  initial\n"
            o_str += "    begin\n"
            resetsRelease = ""
            for io_name in sorted(self.global_namespace.modules[module].io):
                io = self.global_namespace.modules[module].io[io_name]
                if io.direction == "input":
                    if io_name in resets:
                        if io_name.find("n") >= 0 or io_name.find("b") >= 0:
                            o_str += f"      {io_name}=0;\n"
                            resetsRelease = f"      {io_name}=1;\n"
                        else:
                            o_str += f"      {io_name}=1;\n"
                            resetsRelease = f"      {io_name}=0;\n"
                    else:
                        if not io.unpacked:
                            o_str += f"      {io_name}=0;\n"
            if len(resetsRelease):
                o_str += "      #10_000\n" + resetsRelease
            o_str += "`ifdef SEE\n"
            o_str += "      // enable SEE after 1ms\n"
            o_str += "      #1000_000 see_enable=1;\n"
            o_str += '      $display("Enabling SEE generation");\n'
            o_str += "`endif\n"
            o_str += "      // finish simulation after 1ms\n"
            o_str += "      #1000_000 $finish;\n"
            o_str += "    end\n"

            o_str += "\n"
            for clock in clocks:

                def guess_clk_freq(clkName):
                    try:
                        return int(1e6 / float(re.search(r"\d+", clock).group()))
                    except (AttributeError, ValueError, ZeroDivisionError):
                        return 1e5

                param_name = "".join(x.capitalize() for x in clock.split("_")) + "Period"
                o_str += "  localparam %s = %d;\n" % (param_name, guess_clk_freq(clock))
                o_str += "  initial\n"
                o_str += "    begin\n"
                o_str += "      #1000;\n"
                o_str += "      forever\n"
                o_str += "        begin\n"
                o_str += f"          {clock} = !{clock};\n"
                o_str += f"          #({param_name}/2);\n"
                o_str += "        end\n"
                o_str += "    end\n"

            o_str += "`endif\n"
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
