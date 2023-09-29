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
 *  file: ePortRxSamplerSlice.v
 *
 *  ePortRxSamplerSlice
 *
 *  History:
 *  2011/09/30 Paulo Moreira : Created
 *  2015/08/19 Szymon Kulis  : Untriplicated and modified for lpGBTX
 *  2020/02/15 Szymon Kulis  : Redesigned (and cleanedup) for lpGBTv1
 *  2023/06/20 Piotr Dorosz  : Adapted for MOSAIX
 *
 **/

`timescale 1 ps / 1 ps

module ePortRxSamplerSlice (
    // Control:
    input [3:0] sample_select_grey,

    // clock:
    input sampling_clock,
    input edge_clock,

    // Input serial data, multiple phases:
    input [14:0] serial_data_phases,

    // Selected sample:
    output reg serial_data_out,

    // Bit boundaries detection:
    output reg [13:1] bit_edge
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // tmrg triplicate sample_select_grey
  // -------------------------------------------------------------------------- //

  reg [15:0] serial_data_phases_ff;
  reg [14:0] bit_edge_ff;
  integer j;
  always @(posedge sampling_clock) begin
    serial_data_phases_ff[14:0] = #1 serial_data_phases;
    serial_data_phases_ff[15]   = #1 serial_data_phases[14];
  end

  always @(posedge edge_clock) begin
    bit_edge_ff = #1 serial_data_phases_ff[14:0];
  end

  wire [15:0] data_grey = {
    serial_data_phases_ff[4'ha],  //0xf
    serial_data_phases_ff[4'hb],  //0xe
    serial_data_phases_ff[4'h9],  //0xd
    serial_data_phases_ff[4'h8],  //0xc
    serial_data_phases_ff[4'hd],  //0xb
    serial_data_phases_ff[4'hc],  //0xa
    serial_data_phases_ff[4'he],  //0x9
    serial_data_phases_ff[4'hf],  //0x8
    serial_data_phases_ff[4'h5],  //0x7
    serial_data_phases_ff[4'h4],  //0x6
    serial_data_phases_ff[4'h6],  //0x5
    serial_data_phases_ff[4'h7],  //0x4
    serial_data_phases_ff[4'h2],  //0x3
    serial_data_phases_ff[4'h3],  //0x2
    serial_data_phases_ff[4'h1],  //0x1
    serial_data_phases_ff[4'h0]  //0x0
  };

  wire [3:0] level0;
  reg [3:0] level0_ff;

  assign level0[0] =
    (!sample_select_grey[1] & !sample_select_grey[0]) ? data_grey[0] :
    (!sample_select_grey[1] & sample_select_grey[0]) ? data_grey[1] :
    (sample_select_grey[1] & !sample_select_grey[0]) ? data_grey[2] : data_grey[3];

  assign level0[1] =
    (!sample_select_grey[1] & !sample_select_grey[0]) ? data_grey[4] :
    (!sample_select_grey[1] & sample_select_grey[0]) ? data_grey[5] :
    (sample_select_grey[1] & !sample_select_grey[0]) ? data_grey[6] : data_grey[7];

  assign level0[2] =
    (!sample_select_grey[1] & !sample_select_grey[0]) ? data_grey[8] :
    (!sample_select_grey[1] & sample_select_grey[0]) ? data_grey[9] :
    (sample_select_grey[1] & !sample_select_grey[0]) ? data_grey[10] : data_grey[11];

  assign level0[3] =
    (!sample_select_grey[1] & !sample_select_grey[0]) ? data_grey[12] :
    (!sample_select_grey[1] & sample_select_grey[0]) ? data_grey[13] :
    (sample_select_grey[1] & !sample_select_grey[0]) ? data_grey[14] : data_grey[15];

  always @(posedge sampling_clock) begin
    level0_ff = level0;
  end

  wire level1;
  assign level1 =
    (!sample_select_grey[3] & !sample_select_grey[2]) ? level0_ff[0] :
    (!sample_select_grey[3] & sample_select_grey[2]) ? level0_ff[1] :
    (sample_select_grey[3] & !sample_select_grey[2]) ? level0_ff[2] : level0_ff[3];

  always @(posedge sampling_clock) begin
    serial_data_out = level1;
  end

  wire [13:1] serial_data_phases_xor;  // = serial_data_phases_ff[14:2] ^ serial_data_phases_ff[12:0];

  genvar i;
  generate
    for (i = 1; i <= 13; i = i + 1) begin : g_bit_edge
      xor_cell xor_preserve (
          .a_i(bit_edge_ff[i-1]),
          .b_i(bit_edge_ff[i+1]),
          .y_o(serial_data_phases_xor[i])
      );

      ff_cell fall_preserve (
          .clk_i(!edge_clock),
          .d_i  (serial_data_phases_xor[i]),
          .q_o  (bit_edge[i])
      );
    end
  endgenerate

  // synopsys translate_off
  initial begin
    force sampling_clock = 1'b0;
    force edge_clock = 1'b0;
    // wait until the reset signal propagates (rise transition here could break FFs)
    #200_000;
    // generate one clock pulse to initialize all FF to random values
    force sampling_clock = 1'b1;
    force edge_clock = 1'b1;
    #1_000;
    // release clocks
    release edge_clock;
    release sampling_clock;
  end
  // synopsys translate_on

endmodule

module xor_cell (
    input  wire a_i,
    input  wire b_i,
    output wire y_o
);

  assign y_o = a_i ^ b_i;

endmodule

module ff_cell (
    input  wire clk_i,
    input  wire d_i,
    output wire q_o
);

  reg q_tmp;

  always @(posedge clk_i) begin
    q_tmp = #1 d_i;
  end
  assign q_o = q_tmp;

endmodule
