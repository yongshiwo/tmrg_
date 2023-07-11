/* **********************************************************************************
 *  MOSAIX                                                                          *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                      *
 *                                                                                  *
 *  History:                                                                        *
 *  2023/06/20 Piotr Dorosz    : Created                            *
 ** ********************************************************************************/

`timescale 1 ps / 1 ps

module delay_line #(
    parameter Width = 28
) (
    input wire delay_line_i,
    input wire sampling_clock_i,
    input wire [29:0] cell_en_i,
    input wire [29:0] ff_en_i,
    output wire [14:0] taps_o
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // -------------------------------------------------------------------------- //

  wire [Width-1:0] delay_cell;
  reg [Width-1:0] delay_cell_tmp;
  reg [Width/2:0] tap;
  reg [Width/2:0] tap_ff;

  integer j;

  //---- Delay Line ----//
  S2CDL02D1 dl_1st_preserve (
      .A(delay_line_i),
      .Y(delay_cell[0])
  );

  genvar i;
  generate
    for (i = 1; i < Width; i = i + 1) begin : gen_dl
      S2CDL02D1 dl_preserve (
          .A(delay_cell_tmp[i-1]),
          .Y(delay_cell[i])
      );
    end
  endgenerate

  always @(*) begin
    delay_cell_tmp = #300 delay_cell; // added to extend the 100ps delay from verilog model of delay cell to ~400 ps
  end

  //---- Assigning taps in data rate modes ----//
  always @(*) begin
    for (j = 0; j < Width / 2; j = j + 1) begin
      tap[j] = delay_cell_tmp[2*j];
    end
  end

  //---- Sampling delay line ----//
  always @(posedge sampling_clock_i) begin
    tap_ff[0] <= delay_line_i;
    for (j = 0; j < Width / 2; j = j + 1) begin
      tap_ff[j+1] <= delay_cell_tmp[2*j+1];
    end
  end

  assign taps_o = tap_ff;

endmodule
