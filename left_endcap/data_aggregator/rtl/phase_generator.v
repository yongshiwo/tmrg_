/*******************************************************************************
**  MOSAIX                                                                     *
**  Copyright (C) 2023 MOSAIX design team, CERN                                *
**  www.cern.ch/mosaix                                                         *
**                                                                             *
**  This IP block is free for HEP experiments and other scientific research    *
**  purposes. Commercial exploitation of a chip containing the IP is not       *
**  permitted.  You can not redistribute the IP without written permission     *
**  from the authors. Any modifications of the IP have to be communicated back *
**  to the authors. The use of the IP should be acknowledged in publications,  *
**  public presentations, user manual, and other documents.                    *
**                                                                             *
**  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
**  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
**  FOR A PARTICULAR PURPOSE.                                                  *
**                                                                             *
**                                                                             *
**  History:                                                                   *
**  2023/09/28 Piotr Dorosz    : Created                                       *
**                                                                             *
********************************************************************************/

module phase_generator (
    // power
    //    input          VDD,
    //    input          VSS,
    // Sampling clock
    input [3:0] sampling_clocks_lr0_i,
    input [3:0] sampling_clocks_lr1_i,
    input [3:0] sampling_clocks_lr2_i,
    input [3:0] sampling_clocks_lr3_i,
    input [3:0] sampling_clocks_lr4_i,
    input [3:0] sampling_clocks_lr5_i,

    // Delay line controll
    input [3:0] enable_lr0_i,  // to be assigned
    input [3:0] enable_lr1_i,  // to be assigned
    input [3:0] enable_lr2_i,  // to be assigned
    input [3:0] enable_lr3_i,  // to be assigned
    input [3:0] enable_lr4_i,  // to be assigned
    input [3:0] enable_lr5_i,  // to be assigned

    // Delay line enable signals LR0
    input [14:0] ch0_cell_enable_lr0_i,  // to be assigned
    input [14:0] ch1_cell_enable_lr0_i,  // to be assigned
    input [14:0] ch2_cell_enable_lr0_i,  // to be assigned
    input [14:0] ch3_cell_enable_lr0_i,  // to be assigned
    input [14:0] ch0_cell_buffer_enable_lr0_i,  // to be assigned
    input [14:0] ch1_cell_buffer_enable_lr0_i,  // to be assigned
    input [14:0] ch2_cell_buffer_enable_lr0_i,  // to be assigned
    input [14:0] ch3_cell_buffer_enable_lr0_i,  // to be assigned
    // Delay line enable signals LR1
    input [14:0] ch0_cell_enable_lr1_i,  // to be assigned
    input [14:0] ch1_cell_enable_lr1_i,  // to be assigned
    input [14:0] ch2_cell_enable_lr1_i,  // to be assigned
    input [14:0] ch3_cell_enable_lr1_i,  // to be assigned
    input [14:0] ch0_cell_buffer_enable_lr1_i,  // to be assigned
    input [14:0] ch1_cell_buffer_enable_lr1_i,  // to be assigned
    input [14:0] ch2_cell_buffer_enable_lr1_i,  // to be assigned
    input [14:0] ch3_cell_buffer_enable_lr1_i,  // to be assigned
    // Delay line enable signals LR2
    input [14:0] ch0_cell_enable_lr2_i,  // to be assigned
    input [14:0] ch1_cell_enable_lr2_i,  // to be assigned
    input [14:0] ch2_cell_enable_lr2_i,  // to be assigned
    input [14:0] ch3_cell_enable_lr2_i,  // to be assigned
    input [14:0] ch0_cell_buffer_enable_lr2_i,  // to be assigned
    input [14:0] ch1_cell_buffer_enable_lr2_i,  // to be assigned
    input [14:0] ch2_cell_buffer_enable_lr2_i,  // to be assigned
    input [14:0] ch3_cell_buffer_enable_lr2_i,  // to be assigned
    // Delay line enable signals LR3
    input [14:0] ch0_cell_enable_lr3_i,  // to be assigned
    input [14:0] ch1_cell_enable_lr3_i,  // to be assigned
    input [14:0] ch2_cell_enable_lr3_i,  // to be assigned
    input [14:0] ch3_cell_enable_lr3_i,  // to be assigned
    input [14:0] ch0_cell_buffer_enable_lr3_i,  // to be assigned
    input [14:0] ch1_cell_buffer_enable_lr3_i,  // to be assigned
    input [14:0] ch2_cell_buffer_enable_lr3_i,  // to be assigned
    input [14:0] ch3_cell_buffer_enable_lr3_i,  // to be assigned
    // Delay line enable signals LR4
    input [14:0] ch0_cell_enable_lr4_i,  // to be assigned
    input [14:0] ch1_cell_enable_lr4_i,  // to be assigned
    input [14:0] ch2_cell_enable_lr4_i,  // to be assigned
    input [14:0] ch3_cell_enable_lr4_i,  // to be assigned
    input [14:0] ch0_cell_buffer_enable_lr4_i,  // to be assigned
    input [14:0] ch1_cell_buffer_enable_lr4_i,  // to be assigned
    input [14:0] ch2_cell_buffer_enable_lr4_i,  // to be assigned
    input [14:0] ch3_cell_buffer_enable_lr4_i,  // to be assigned
    // Delay line enable signals LR5
    input [14:0] ch0_cell_enable_lr5_i,  // to be assigned
    input [14:0] ch1_cell_enable_lr5_i,  // to be assigned
    input [14:0] ch2_cell_enable_lr5_i,  // to be assigned
    input [14:0] ch3_cell_enable_lr5_i,  // to be assigned
    input [14:0] ch0_cell_buffer_enable_lr5_i,  // to be assigned
    input [14:0] ch1_cell_buffer_enable_lr5_i,  // to be assigned
    input [14:0] ch2_cell_buffer_enable_lr5_i,  // to be assigned
    input [14:0] ch3_cell_buffer_enable_lr5_i,  // to be assigned

    // Delay lines inputs:
    input [3:0] serial_data_lr0_i,
    input [3:0] serial_data_lr1_i,
    input [3:0] serial_data_lr2_i,
    input [3:0] serial_data_lr3_i,
    input [3:0] serial_data_lr4_i,
    input [3:0] serial_data_lr5_i,

    // Delay line outputs
    output [14:0] gen_phases_ch0_lr0_o,
    output [14:0] gen_phases_ch1_lr0_o,
    output [14:0] gen_phases_ch2_lr0_o,
    output [14:0] gen_phases_ch3_lr0_o,
    output [14:0] gen_phases_ch0_lr1_o,
    output [14:0] gen_phases_ch1_lr1_o,
    output [14:0] gen_phases_ch2_lr1_o,
    output [14:0] gen_phases_ch3_lr1_o,
    output [14:0] gen_phases_ch0_lr2_o,
    output [14:0] gen_phases_ch1_lr2_o,
    output [14:0] gen_phases_ch2_lr2_o,
    output [14:0] gen_phases_ch3_lr2_o,
    output [14:0] gen_phases_ch0_lr3_o,
    output [14:0] gen_phases_ch1_lr3_o,
    output [14:0] gen_phases_ch2_lr3_o,
    output [14:0] gen_phases_ch3_lr3_o,
    output [14:0] gen_phases_ch0_lr4_o,
    output [14:0] gen_phases_ch1_lr4_o,
    output [14:0] gen_phases_ch2_lr4_o,
    output [14:0] gen_phases_ch3_lr4_o,
    output [14:0] gen_phases_ch0_lr5_o,
    output [14:0] gen_phases_ch1_lr5_o,
    output [14:0] gen_phases_ch2_lr5_o,
    output [14:0] gen_phases_ch3_lr5_o
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // -------------------------------------------------------------------------- //

  // verilog_lint: waive-start unpacked-dimensions-range-ordering
  wire [14:0] gen_phases_lr0[3:0];
  assign gen_phases_ch0_lr0_o = gen_phases_lr0[0];
  assign gen_phases_ch1_lr0_o = gen_phases_lr0[1];
  assign gen_phases_ch2_lr0_o = gen_phases_lr0[2];
  assign gen_phases_ch3_lr0_o = gen_phases_lr0[3];
  wire [14:0] gen_phases_lr1[3:0];
  assign gen_phases_ch0_lr1_o = gen_phases_lr1[0];
  assign gen_phases_ch1_lr1_o = gen_phases_lr1[1];
  assign gen_phases_ch2_lr1_o = gen_phases_lr1[2];
  assign gen_phases_ch3_lr1_o = gen_phases_lr1[3];
  wire [14:0] gen_phases_lr2[3:0];
  assign gen_phases_ch0_lr2_o = gen_phases_lr2[0];
  assign gen_phases_ch1_lr2_o = gen_phases_lr2[1];
  assign gen_phases_ch2_lr2_o = gen_phases_lr2[2];
  assign gen_phases_ch3_lr2_o = gen_phases_lr2[3];
  wire [14:0] gen_phases_lr3[3:0];
  assign gen_phases_ch0_lr3_o = gen_phases_lr3[0];
  assign gen_phases_ch1_lr3_o = gen_phases_lr3[1];
  assign gen_phases_ch2_lr3_o = gen_phases_lr3[2];
  assign gen_phases_ch3_lr3_o = gen_phases_lr3[3];
  wire [14:0] gen_phases_lr4[3:0];
  assign gen_phases_ch0_lr4_o = gen_phases_lr4[0];
  assign gen_phases_ch1_lr4_o = gen_phases_lr4[1];
  assign gen_phases_ch2_lr4_o = gen_phases_lr4[2];
  assign gen_phases_ch3_lr4_o = gen_phases_lr4[3];
  wire [14:0] gen_phases_lr5[3:0];
  assign gen_phases_ch0_lr5_o = gen_phases_lr5[0];
  assign gen_phases_ch1_lr5_o = gen_phases_lr5[1];
  assign gen_phases_ch2_lr5_o = gen_phases_lr5[2];
  assign gen_phases_ch3_lr5_o = gen_phases_lr5[3];

  genvar i;
  generate
    for (i = 0; i < 4; i = i + 1) begin : g_delay_line_lr0
      delay_line dl_lr0 (
          .delay_line_i(serial_data_lr0_i[i]),
          .sampling_clock_i(sampling_clocks_lr0_i[i]),
          .taps_o(gen_phases_lr0[i])
      );
    end
  endgenerate

  generate
    for (i = 0; i < 4; i = i + 1) begin : g_delay_line_lr1
      delay_line dl_lr1 (
          .delay_line_i(serial_data_lr1_i[i]),
          .sampling_clock_i(sampling_clocks_lr1_i[i]),
          .taps_o(gen_phases_lr1[i])
      );
    end
  endgenerate

  generate
    for (i = 0; i < 4; i = i + 1) begin : g_delay_line_lr2
      delay_line dl_lr2 (
          .delay_line_i(serial_data_lr2_i[i]),
          .sampling_clock_i(sampling_clocks_lr2_i[i]),
          .taps_o(gen_phases_lr2[i])
      );
    end
  endgenerate

  generate
    for (i = 0; i < 4; i = i + 1) begin : g_delay_line_lr3
      delay_line dl_lr3 (
          .delay_line_i(serial_data_lr3_i[i]),
          .sampling_clock_i(sampling_clocks_lr3_i[i]),
          .taps_o(gen_phases_lr3[i])
      );
    end
  endgenerate

  generate
    for (i = 0; i < 4; i = i + 1) begin : g_delay_line_lr4
      delay_line dl_lr4 (
          .delay_line_i(serial_data_lr4_i[i]),
          .sampling_clock_i(sampling_clocks_lr4_i[i]),
          .taps_o(gen_phases_lr4[i])
      );
    end
  endgenerate

  generate
    for (i = 0; i < 4; i = i + 1) begin : g_delay_line_lr5
      delay_line dl_lr5 (
          .delay_line_i(serial_data_lr5_i[i]),
          .sampling_clock_i(sampling_clocks_lr5_i[i]),
          .taps_o(gen_phases_lr5[i])
      );
    end
  endgenerate

endmodule
