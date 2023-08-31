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

module frame_pulse_generator (
    input wire clk_i,
    input wire rst_i,
    input wire sync_i,
    input wire frame_pulse_mode_i,
    input wire [14:0] frame_pulse_threshold_i,
    output wire [15:0] frame_pulse_counter_o,
    output wire frame_pulse_o
);
  // tmrg default triplicate

  // Mode:
  // 1'b0 - Generates frame pulse on `sync_i`'s rising edge
  // 1'b1 - Generates self frame pulse, when `frame_pulse_threshold_i` is reached

  // /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  // clock gating generation
  localparam bit [1:0] TotalModes = 2'b10;
  wire [TotalModes-1:0] clk_mode_en;
  wire [TotalModes-1:0] clk_mode_gated;
  generate
    for (genvar i = 0; i < TotalModes; i = i + 1) begin : gen_clkg_frame_pulser
      assign clk_mode_en[i] = frame_pulse_mode_i == i | rst_i;
      S2CGCLRD4 CG_mode_preserve (
          .CK (clk_i),
          .E  (clk_mode_en[i]),
          .GCK(clk_mode_gated[i])
      );
    end
  endgenerate

  // singal declarations
  reg  [TotalModes-1:0] frame_pulse;
  reg  [TotalModes-1:0] next_frame_pulse;
  wire [TotalModes-1:0] next_frame_pulseVoted = next_frame_pulse;

  // /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  // Mode 0 - sync_i based
  reg [1:0] sync_edge_del, next_sync_edge_del;
  wire [1:0] next_sync_edge_delVoted = next_sync_edge_del;

  always @* begin
    next_sync_edge_del  = {sync_edge_del[0], sync_i};
    next_frame_pulse[0] = (sync_edge_del == 2'b01);
  end

  always @(posedge clk_mode_gated[0]) begin
    if (rst_i) begin
      sync_edge_del  <= #1 2'b00;
      frame_pulse[0] <= #1{TotalModes{1'b0}};
    end else begin
      sync_edge_del  <= #1 next_sync_edge_delVoted;
      frame_pulse[0] <= #1 next_frame_pulseVoted[0];
    end
  end

  // /////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  // Mode 1 - self generated
  reg [14:0] frame_pulse_selfgen_counter, next_frame_pulse_selfgen_counter;
  wire [14:0] next_frame_pulse_selfgen_counterVoted = next_frame_pulse_selfgen_counter;

  always @* begin
    if (frame_pulse_selfgen_counter >= frame_pulse_threshold_i) begin
      next_frame_pulse_selfgen_counter <= #1{15{1'b0}};
      next_frame_pulse[1] <= #1 1'b1;
    end else begin
      next_frame_pulse_selfgen_counter <= #1 frame_pulse_selfgen_counter + 1;
      next_frame_pulse[1] <= #1 1'b0;
    end
  end

  always @(posedge clk_mode_gated[1]) begin
    if (rst_i) begin
      frame_pulse_selfgen_counter <= #1{15{1'b0}};
      frame_pulse[1]              <= #1 1'b0;
    end else begin
      frame_pulse_selfgen_counter <= #1 next_frame_pulse_selfgen_counterVoted;
      frame_pulse[1]              <= #1 next_frame_pulseVoted[1];
    end
  end

  assign frame_pulse_o = frame_pulse[frame_pulse_mode_i];

  // frame pulse counter
  async_counter #(
      .CounterBitWidth  (16),
      .CountRisingEdges (1),
      .InsertClockGating(1)
  ) frame_pulser_counter (
      .clock_i (clk_i),
      .reset_i (rst_i),
      .signal_i(frame_pulse_o),
      .count_o (frame_pulse_counter_o)
  );
endmodule
