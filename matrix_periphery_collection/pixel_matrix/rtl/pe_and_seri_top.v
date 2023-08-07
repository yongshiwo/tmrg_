`timescale 1ns / 1ns

// verilog_lint: waive-start parameter-name-style
module pe_and_seri_top (
    strobe_i,
    strobe_o,
    pix_i,
    reset_i,
    addr_o,
    valid_o,
    reset_o
);
  parameter ADR_WIDTH = 5;
  parameter TOT_NUM_BLOCK = 32;
  localparam ADR_WIDTH_BLOCK = `ROWS_TO_BITWIDTH(TOT_NUM_BLOCK);
  localparam ADR_WIDTH_TOT = ADR_WIDTH + ADR_WIDTH_BLOCK;
  localparam NUM_PIXELS = 1 << ADR_WIDTH;
  input strobe_i;
  output [ TOT_NUM_BLOCK*NUM_PIXELS/ 2 - 1 : 0] strobe_o;
  output [ADR_WIDTH_TOT-1:0] addr_o;
  input [TOT_NUM_BLOCK*NUM_PIXELS-1:0] pix_i;
  input reset_i;
  output valid_o;
  output reg [TOT_NUM_BLOCK*NUM_PIXELS-1:0] reset_o;

  assign strobe_o = strobe_i ? ~0 : 0;
  // Level 0

  wire [TOT_NUM_BLOCK:0][ADR_WIDTH_TOT-1:0] add_int;

  assign add_int[0][ADR_WIDTH_TOT-1:0] = {ADR_WIDTH_TOT {1'b0}};
  wire [TOT_NUM_BLOCK:0] en_int;
  assign en_int[0] = 1'b0;
  wire [TOT_NUM_BLOCK-1:0] reset_int;
  assign reset_int = {TOT_NUM_BLOCK{reset_i}};


  genvar i;
  generate
      for (i = 0; i < TOT_NUM_BLOCK; i = i+1) begin : gen_block_0
          pe_and_seri #(
             .ADR_WIDTH(ADR_WIDTH),
             .NUM_BLOCK(i),
             .TOT_NUM_BLOCK(TOT_NUM_BLOCK)
          ) pe_and_seri (
             .addr_i(add_int[i][(ADR_WIDTH + `MOSS_VALUE_TO_BITWIDTH(i-1))-1:0]),
             .pix_i(pix_i[i*NUM_PIXELS+NUM_PIXELS-1:i*NUM_PIXELS]),
             .en_i(en_int[i]),
             .reset_i(reset_int[i]),
             .addr_o(add_int[i+1][ADR_WIDTH + `MOSS_VALUE_TO_BITWIDTH(i) -1:0]),
             .valid_o(en_int[i+1]),
             .reset_o(reset_o[i*NUM_PIXELS+NUM_PIXELS-1:i*NUM_PIXELS])
          );
      end
  endgenerate

  assign addr_o = add_int[TOT_NUM_BLOCK][ADR_WIDTH_TOT-1:0];
  assign valid_o = en_int[TOT_NUM_BLOCK];
endmodule
