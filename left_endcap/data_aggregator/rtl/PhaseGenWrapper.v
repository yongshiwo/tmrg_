/** ****************************************************************************
 *  lpGBTX ePortRx                                                             *
 *  Copyright (C) 2011-2016 GBTX Team, CERN                                    *
 *                                                                             *
 *  This IP block is free for HEP experiments and other scientific research    *
 *  purposes. Commercial exploitation of a chip containing the IP is not       *
 *  permitted.  You can not redistribute the IP without written permission     *
 *  from the authors. Any modifications of the IP have to be communicated back *
 *  to the authors. The use of the IP should be acknowledged in publications,  *
 *  public presentations, user manual, and other documents.                    *
 *                                                                             *
 *  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
 *  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
 *  FOR A PARTICULAR PURPOSE.                                                  *
 *                                                                             *
 *******************************************************************************
 *
 *  file: PhaseGenWrapper.v
 *
 *  PhaseGenWrapper
 *
 *  History:
 *  2016/06/08 Szymon Kulis  : Created
 *  2023/06/20 Piotr Dorosz  : Adapted for MOSAIX
 *
 **/

module PhaseGenWrapper (
    // power
    //    input          VDD,
    //    input          VSS,
    // Sampling clock
    input [3:0] sampling_clocks_i,

    // Delay line controll
    input        ch0_bias_enable_i,         // to be assigned
    input        ch1_bias_enable_i,         // to be assigned
    input        ch2_bias_enable_i,         // to be assigned
    input        ch3_bias_enable_i,         // to be assigned
    input [14:0] ch0_cell_enable_i,         // to be assigned
    input [14:0] ch1_cell_enable_i,         // to be assigned
    input [14:0] ch2_cell_enable_i,         // to be assigned
    input [14:0] ch3_cell_enable_i,         // to be assigned
    input [14:0] ch0_cell_buffer_enable_i,  // to be assigned
    input [14:0] ch1_cell_buffer_enable_i,  // to be assigned
    input [14:0] ch2_cell_buffer_enable_i,  // to be assigned
    input [14:0] ch3_cell_buffer_enable_i,  // to be assigned

    // Delay lines inputs:
    input ch0_i,
    input ch1_i,
    input ch2_i,
    input ch3_i,

    // Delay line outputs
    output [14:0] ch0_o,
    output [14:0] ch1_o,
    output [14:0] ch2_o,
    output [14:0] ch3_o
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // -------------------------------------------------------------------------- //

  wire [3:0] ch_all_in;
  assign ch_all_in[3] = ch3_i;
  assign ch_all_in[2] = ch2_i;
  assign ch_all_in[1] = ch1_i;
  assign ch_all_in[0] = ch0_i;
  // verilog_lint: waive-start unpacked-dimensions-range-ordering
  wire [14:0] ch_all_out[3:0];

  genvar i;
  generate
    for (i = 0; i < 4; i = i + 1) begin : g_delay_line
      delay_line #(
          .Width(28)
      ) dl (
          .delay_line_i(ch_all_in[i]),
          .sampling_clock_i(sampling_clocks_i[i]),
          .taps_o(ch_all_out[i])
      );
    end
  endgenerate

  assign ch0_o = ch_all_out[0];
  assign ch1_o = ch_all_out[1];
  assign ch2_o = ch_all_out[2];
  assign ch3_o = ch_all_out[3];

endmodule
