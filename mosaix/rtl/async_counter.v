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
**  2023/09/27 Pedro Leitao    : Improved this general counter                 *
**                                                                             *
********************************************************************************/



module async_counter #(
    parameter SyncronizerStages = 0,  // =0 there is no sync stage; >0 there is sync stage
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

  wire clk_gated;

  // ////////////////////////////////////////////////////////
  // synchronizer stage
  wire signal_rs;
  generate
    if (SyncronizerStages > 0) begin : gen_if_add_sync_stage
      async_sync #(
          .SyncronizerStages(SyncronizerStages)
      ) async_sync_inst (
          .clk_i  (clock_i),
          .async_i(signal_i),
          .sync_o (signal_rs)
      );
    end else begin : gen_ifelse_no_sync_stage
      assign signal_rs = signal_i;
    end
  endgenerate

  // ////////////////////////////////////////////////////////
  // counter
  wire incr_cnt;
  reg [CounterBitWidth-1:0] count, next_count;
  wire [CounterBitWidth-1:0] next_countVoted = next_count;
  wire next_countTmrError = 1'b0;

  always @* begin
    next_count = count + incr_cnt;
  end
  always @(posedge clk_gated or posedge reset_i) begin
    if (reset_i) count <= {CounterBitWidth{1'b0}};
    else count <= next_countVoted;
  end

  // Increment scheme


  generate
    if (CountRisingEdges == 1) begin : gen_count_rising_edges
      reg [1:0] signal, next_signal;
      wire [1:0] next_signalVoted = next_signal;
      always @* next_signal = {signal[0], signal_rs};
      always @(posedge clock_i) signal <= next_signalVoted;
      assign incr_cnt = ~signal[1] & signal[0];

    end else if (CountFallingEdges == 1) begin : gen_count_falling_edges
      reg [1:0] signal, next_signal;
      wire [1:0] next_signalVoted = next_signal;
      always @* next_signal = {signal[0], signal_rs};
      always @(posedge clock_i) signal <= next_signalVoted;
      assign incr_cnt = signal[1] & ~signal[0];

    end else if (CountHigh == 1) begin : gen_count_high
      assign incr_cnt = signal_rs;

    end else if (CountLow == 1) begin : gen_cout_low
      assign incr_cnt = ~signal_rs;

    end
  endgenerate

  // ////////////////////////////////////////////////////////
  // clock gating scheme
  wire count_en;
  assign count_en = incr_cnt | next_countTmrError;

  reg counter_en_n;
  always @(negedge clock_i) counter_en_n <= count_en;  // this should ensure good timing

  assign clk_gated = clock_i & counter_en_n;

  // ////////////////////////////////////////////////////////
  // assign outputs
  assign count_o   = count;

endmodule
