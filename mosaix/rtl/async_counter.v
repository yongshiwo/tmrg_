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
**  2023/05/15 Pedro Leitao    : Created                                       *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps

module async_counter #(
    parameter CounterBitWidth   = 8,
    parameter CountRisingEdges  = 0,
    parameter CountFallingEdges = 0,
    parameter CountHigh         = 0,
    parameter CountLow          = 0,
    parameter InsertClockGating = 0
) (
    input wire clock_i,
    input wire reset_i,
    input wire signal_i,
    output wire [CounterBitWidth-1:0] count_o
);

  // tmrg default triplicate

  reg [1:0] signal;
  reg [1:0] next_signal;
  wire [1:0] next_signalVoted = next_signal;
  reg [CounterBitWidth-1:0] count;
  reg [CounterBitWidth-1:0] next_count;
  wire [CounterBitWidth-1:0] next_countVoted = next_count;
  wire next_countTmrError = 1'b0;
  wire count_en;
  wire incr_cnt;
  wire clk_gated;

  always @* begin
    next_signal = {signal[0], signal_i};
  end
  always @(posedge clock_i) begin  // always-on clock
    signal <= #1 next_signalVoted;
  end

  always @* begin
    next_count = count + incr_cnt;
  end
  always @(posedge clk_gated) begin
    if (reset_i) count <= #1{CounterBitWidth{1'b0}};
    else begin
      count <= #1 next_countVoted;
    end
  end

  assign count_en = incr_cnt | reset_i | next_countTmrError;

  generate
    if (InsertClockGating == 1) begin : gen_add_clkg
      S2CGCLRD4 CG_preserve (
          .CK (~clock_i),
          .E  (count_en),
          .GCK(clk_gated)
      );
    end else begin : gen_else_add_clkg
      assign clk_gated = clock_i;
    end
  endgenerate

  generate
    if (CountRisingEdges == 1) begin : gen_count_rising_edges
      assign incr_cnt = ~signal[1] & signal[0];
    end else if (CountFallingEdges == 1) begin : gen_count_falling_edges
      assign incr_cnt = signal[1] & ~signal[0];
    end else if (CountHigh == 1) begin : gen_count_high
      assign incr_cnt = signal[1];
    end else if (CountLow == 1) begin : gen_cout_low
      assign incr_cnt = ~signal[1];
    end
  endgenerate


  // synopsys translate_off
  initial count = $urandom;
  initial signal = $urandom;
  // synopsys translate_on

  assign count_o = count;

endmodule
