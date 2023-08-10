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
**  2023/06/05 Pedro Leitao    : Created                                       *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps
module rru_sm #(
    parameter RRUAddr = 0,
    parameter FifoDepth = 72,
    parameter NumbersOfDoubleColumns = 32
) (
    input wire clk_i,
    input wire clk_base_fifo_i,
    input wire rst_i,
    input wire frame_pulse_i,
    input wire [7:0] cfg_ro_intg_window_counter_i,  // 7-bit integration window counter
    input wire cfg_rru_mode_i,  // 0 -> frame crop, 1 -> frame drop

    input wire                              any_valid_hit_i,   // any valid hit
    input wire [                      15:0] pixel_addr_16b_i,  // resolved pixel hit addr
    input wire [NumbersOfDoubleColumns-1:0] pe_to_clear_i,     // which PE to clear

    output wire [NumbersOfDoubleColumns-1:0] pe_frame_pulse_o,  // gated frame pulse to the PE
    output wire [NumbersOfDoubleColumns-1:0] pe_pixel_reset_o,  // gated pixel_reset pulse to PE
    output wire [NumbersOfDoubleColumns-1:0] pe_clear_intg_o,  // gated general intg clear
    output wire [NumbersOfDoubleColumns-1:0] pe_clear_ro_o,  // gted generat ro clear

    input wire tx_data_load_word_i,
    output wire tx_data_valid_o,
    output wire [15:0] tx_data_16b_o
);

  // tmrg default triplicate
  // tmrg do_not_triplicate clk_base_fifo_i

  // signals
  reg [3:0] sm_state, next_sm_state;
  wire [3:0] next_sm_stateVoted = next_sm_state;
  reg [15:0] fifo_data_in, next_fifo_data_in;
  wire [15:0] next_fifo_data_inVoted = next_fifo_data_in;
  reg fifo_push, next_fifo_push;
  wire next_fifo_pushVoted = next_fifo_push;
  reg [NumbersOfDoubleColumns-1:0] pe_pixel_reset, next_pe_pixel_reset;
  wire [NumbersOfDoubleColumns-1:0] next_pe_pixel_resetVoted = next_pe_pixel_reset;

  reg [NumbersOfDoubleColumns-1:0] pe_clear_intg, next_pe_clear_intg;
  wire [NumbersOfDoubleColumns-1:0] next_pe_clear_intgVoted = next_pe_clear_intg;
  reg [NumbersOfDoubleColumns-1:0] pe_clear_ro, next_pe_clear_ro;
  wire [NumbersOfDoubleColumns-1:0] next_pe_clear_roVoted = next_pe_clear_ro;
  reg [NumbersOfDoubleColumns-1:0] pe_frame_pulse, next_pe_frame_pulse;
  wire [NumbersOfDoubleColumns-1:0] next_pe_frame_pulseVoted = next_pe_frame_pulse;

  wire fifo_empty;
  wire fifo_almost_empty;
  wire fifo_half_full;
  wire fifo_almost_full;
  wire fifo_full;
  wire fifo_error;
  wire fifo_pop_n;
  assign fifo_pop_n = ~tx_data_load_word_i;
  wire fifo_push_n;
  assign fifo_push_n = ~fifo_push;
  wire [1:0] rru_addr = RRUAddr;

  localparam MSBData = 1'b0;
  localparam MSBRegionHeader = 4'b1000;
  localparam MSBRegionTrailer = 4'b1100;

  localparam Idle = 0;
  localparam WriteRegionHeader = 1;
  localparam WriteData = 2;
  localparam WriteRegionTrailer = 3;

  always @* begin
    next_fifo_data_in = 16'b0;
    next_fifo_push = 1'b0;
    next_pe_pixel_reset = 0;

    // if fifo is (almost) full, hold .... and put start/stop !

    // else, continue SM

    // for now
    next_pe_clear_intg = 0;
    next_pe_clear_ro = 0;
    next_pe_frame_pulse = 0;

    case (sm_state)
      Idle: begin
        if (any_valid_hit_i) begin
          next_sm_state = WriteRegionHeader;
          next_fifo_data_in = {MSBRegionHeader, rru_addr, 2'b00, cfg_ro_intg_window_counter_i};
          next_fifo_push = 1'b1;
        end else begin
          next_sm_state = Idle;
        end
      end

      WriteRegionHeader: begin
        next_sm_state = WriteData;
        next_fifo_data_in = {MSBData, pixel_addr_16b_i[14:0]};
        next_fifo_push = 1'b1;
        next_pe_pixel_reset = pe_to_clear_i;
      end

      WriteData: begin
        if (any_valid_hit_i) begin
          next_sm_state = WriteData;
          next_fifo_data_in = {MSBData, pixel_addr_16b_i[14:0]};
          next_fifo_push = 1'b1;
          next_pe_pixel_reset = pe_to_clear_i;
        end else begin
          next_sm_state = Idle;
          next_fifo_data_in = {MSBRegionTrailer, rru_addr, 2'b00, cfg_ro_intg_window_counter_i};
          next_fifo_push = 1'b1;
        end
      end

      default: next_sm_state = Idle;
    endcase
  end

  always @(posedge clk_i) begin
    if (rst_i) begin
      sm_state <= #1 Idle;
      fifo_data_in <= #1 0;
      fifo_push <= #1 0;
      pe_pixel_reset <= #1 0;
      pe_clear_intg <= #1 0;
      pe_clear_ro <= #1 0;
      pe_frame_pulse <= #1 0;

    end else begin
      sm_state <= #1 next_sm_stateVoted;
      fifo_data_in <= #1 next_fifo_data_inVoted;
      fifo_push <= #1 next_fifo_pushVoted;
      pe_pixel_reset <= #1 next_pe_pixel_resetVoted;
      pe_clear_intg <= #1 next_pe_clear_intgVoted;
      pe_clear_ro <= #1 next_pe_clear_roVoted;
      pe_frame_pulse <= #1 next_pe_frame_pulseVoted;
    end
  end

  // fifo wrapper
  fifo_wrapper #(
      .width(16),
      .depth(FifoDepth)
  ) fifo_wrapper (
      .clk(clk_base_fifo_i),
      .rst_i(rst_i),
      .push_req_n(fifo_push_n),
      .pop_req_n(fifo_pop_n),
      .data_in(fifo_data_in),
      .empty(fifo_empty),
      .almost_empty(fifo_almost_empty),
      .half_full(fifo_half_full),
      .almost_full(fifo_almost_full),
      .full(fifo_full),
      .error(fifo_error),
      .data_out(tx_data_16b_o)
  );

  assign tx_data_valid_o = ~fifo_empty;
  assign pe_pixel_reset_o = clk_i ? pe_pixel_reset : 0;

  assign pe_clear_intg_o = pe_clear_intg;
  assign pe_clear_ro_o = pe_clear_ro;
  assign pe_frame_pulse_o = {NumbersOfDoubleColumns{frame_pulse_i}};  //pe_frame_pulse;

endmodule
