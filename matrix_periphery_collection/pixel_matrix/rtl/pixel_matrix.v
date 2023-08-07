/* *****************************************************************************
 *  ER2SC                                                                      *
 *  Copyright (C) 2023 ER2SC design team, CERN                                 *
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
 *                                                                             *
 *  History:                                                                   *
 *  2023/04/04 Pedro Leitao    : Created parameterizable pixel_matrix          *
 *                                                                             *
 ******************************************************************************/

`timescale 1ns / 1ps

module pixel_matrix (
    strobe_i,
    clear_i,
    valid_o,
    addr_o
);

  parameter NumberOfPE = 32;
  parameter NumberOfRows = 512;
  localparam AddrBitWidth = 1 +
  `ROWS_TO_BITWIDTH(NumberOfRows);

  input wire [NumberOfPE-1:0] strobe_i;
  input wire [NumberOfPE-1:0] clear_i;
  output wire [NumberOfPE-1:0] valid_o;
  output wire [NumberOfPE-1:0][AddrBitWidth-1:0] addr_o;


  //synopsys translate_off
  //cadence translate_off

  // Double column priority encoder
  genvar idx;
  generate
    for (idx = 0; idx < NumberOfPE; idx = idx + 1) begin : gen_columns
      double_column #(
          .NumberOfRows(NumberOfRows)
      ) double_column (
          .strobe_i(strobe_i[idx]),
          .clear_i (clear_i[idx]),
          .addr_o  (addr_o[idx]),
          .valid_o (valid_o[idx])
      );
    end
  endgenerate

  //synopsys translate_on
  //cadence translate_on

endmodule

module double_column (
    strobe_i,
    clear_i,
    addr_o,
    valid_o
);

  parameter NumberOfRows = 512;
  localparam AddrBitWidth = 1 +
  `ROWS_TO_BITWIDTH(NumberOfRows);
  localparam NrOf32bPEBlocks =
  `ROWS_TO_32B_PE(NumberOfRows * 2);
  localparam PE2PixelBitWidth = 32 * NrOf32bPEBlocks;

  input wire strobe_i;
  input wire clear_i;
  output wire [AddrBitWidth-1:0] addr_o;
  output wire valid_o;

  wire [PE2PixelBitWidth/2-1:0] strobe;
  reg  [  PE2PixelBitWidth-1:0] pix_hit;
  reg  [  PE2PixelBitWidth-1:0] clear;

  reg  [  PE2PixelBitWidth-1:0] pix_hit_latch_0;
  reg  [  PE2PixelBitWidth-1:0] pix_hit_latch_1;
  wire [  PE2PixelBitWidth-1:0] pix_hit_for_pe;

  pe_and_seri_top #(
      .TOT_NUM_BLOCK(NrOf32bPEBlocks)
  ) pe_and_seri_top (
      .strobe_i(strobe_i),
      .strobe_o(strobe),
      .pix_i(pix_hit_for_pe),
      .reset_i(clear_i),
      .addr_o(addr_o),
      .valid_o(valid_o),
      .reset_o(clear)
  );

  // /////////////////////////////////////////////
  // poorsman pixel matrices
  initial begin
    pix_hit = 0;
    pix_hit_latch_0 = 0;
    pix_hit_latch_1 = 0;
  end
  assign pix_hit_for_pe = pix_hit_latch_0 | pix_hit_latch_1;

  // copy at strobe
  always @(strobe_i) begin
    if (strobe_i) begin
      pix_hit_latch_1 = pix_hit;
      pix_hit = 0;
      if ($countones(pix_hit_latch_0)) begin
        $display("lost hits in pix_hit_latch_0!!! '%d'", $countones(pix_hit_latch_0));
      end
      pix_hit_latch_0 = 0;

    end else begin
      pix_hit_latch_0 = pix_hit;
      pix_hit = 0;
      if ($countones(pix_hit_latch_1)) begin
        $display("lost hits in pix_hit_latch_1!!! '%d'", $countones(pix_hit_latch_1));
      end
      pix_hit_latch_1 = 0;
    end
  end

  genvar idx;
  generate
    for (idx = 0; idx < PE2PixelBitWidth; idx = idx + 1) begin : gen_pixels
      always @(negedge clear[idx]) begin
        if (strobe) pix_hit_latch_1[idx] = 1'b0;
        else pix_hit_latch_0[idx] = 1'b0;
      end
    end
  endgenerate
  // /////////////////////////////////////////////

endmodule
