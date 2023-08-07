`timescale 1ns / 1ns
// verilog_lint: waive-start parameter-name-style

module pe_and_seri (
    addr_i,
    pix_i,
    en_i,
    reset_i,
    addr_o,
    valid_o,
    reset_o
);
  parameter ADR_WIDTH = 2;
  parameter NUM_BLOCK = 2;
  parameter TOT_NUM_BLOCK = 16;
  // localparam ADR_WIDTH_BLOCK = `ROWS_TO_BITWIDTH(TOT_NUM_BLOCK);
  localparam ADR_WIDTH_BLOCK =
  `MOSS_VALUE_TO_BITWIDTH(NUM_BLOCK);
  localparam ADR_WIDTH_PREBLOCK =
  `MOSS_VALUE_TO_BITWIDTH(NUM_BLOCK - 1);
  localparam NUM_PIXELS = 1 << ADR_WIDTH;
  input [ADR_WIDTH+ADR_WIDTH_PREBLOCK-1:0] addr_i;
  output [ADR_WIDTH+ADR_WIDTH_BLOCK-1:0] addr_o;

  input [NUM_PIXELS-1:0] pix_i;
  input reset_i;
  input en_i;
  output valid_o;
  output reg [NUM_PIXELS-1:0] reset_o;

  wire valid_int;
  wire reset_int;
  wire [ADR_WIDTH_BLOCK-1:0] addr_block_int;
  reg [ADR_WIDTH-1:0] addr_pe_int;
  wire [ADR_WIDTH+ADR_WIDTH_BLOCK-1:0] addr_preblock_int;

  assign addr_block_int = NUM_BLOCK & {ADR_WIDTH_BLOCK{valid_int}};

  pe_for_seri #(
      .ADR_WIDTH(ADR_WIDTH)
  ) pe_for_seri (
      .pix_i(pix_i),
      .enable_i(~en_i),
      .addr_o(addr_pe_int),
      .valid_o(valid_int),
      .reset_i(reset_int),
      .reset_o(reset_o)
  );

  // assign addr_o = en_i ? addr_i : {addr_block_int, addr_pe_int};
  assign addr_preblock_int = (ADR_WIDTH_PREBLOCK==ADR_WIDTH_BLOCK) ? addr_i : {{(ADR_WIDTH_BLOCK-ADR_WIDTH_PREBLOCK) {1'b0}},addr_i};
  assign addr_o = en_i ? addr_preblock_int : {addr_block_int, addr_pe_int};

  assign reset_int = reset_i & (~en_i);

  assign valid_o = valid_int | en_i;
endmodule  // pe_and_seri
