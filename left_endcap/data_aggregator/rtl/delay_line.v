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
**  2023/06/20 Piotr Dorosz    : Created                                       *
**                                                                             *
********************************************************************************/


module delay_line #(
    parameter Width = 28
) (
    input wire delay_line_i,
    input wire sampling_clock_i,
    output wire [14:0] taps_o
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // -------------------------------------------------------------------------- //

  wire [Width-1:0] delay_cell;
  reg [Width/2:0] tap_ff;

  integer j;

  //---- Delay Line ----//
  delay_cell dl_1st_preserve (
      .bit_i(delay_line_i),
      .bit_o(delay_cell[0])
  );

  genvar i;
  generate
    for (i = 1; i < Width; i = i + 1) begin : gen_dl
      delay_cell dl_preserve (
          .bit_i(delay_cell[i-1]),
          .bit_o(delay_cell[i])
      );
    end
  endgenerate

  //---- Sampling delay line ----//
  always @(posedge sampling_clock_i) begin
    tap_ff[0] <= delay_line_i;
    for (j = 0; j < Width / 2; j = j + 1) begin
      tap_ff[j+1] <= delay_cell[2*j+1];
    end
  end

  assign taps_o = tap_ff;

endmodule

`timescale 1ps / 1ps
module delay_cell (
    input  wire bit_i,
    output wire bit_o
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // -------------------------------------------------------------------------- //
  reg bit_tmp;

  always @(*) begin
    bit_tmp = #400ps bit_i;  // delay of the cell ~400 ps
  end

  assign bit_o = bit_tmp;

endmodule
