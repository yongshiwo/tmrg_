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
**  2023/10/10 Piotr Dorosz    : Created                                       *
**                                                                             *
********************************************************************************/
`timescale 1ps / 1ps

module powerup_manager (
    input clk_i,
    input rst_i,
    input [5:0] lock_gwt_psi_i,
    input [5:0] enable_gwt_psi_i,
    input [143:0] lock_dagg_i,
    input [143:0] enable_channel_dagg_i,
    output enable_watchdog_o,

    // resets
    input [ 5:0] wdg_rst_gwt_psi_i,
    input [35:0] wdg_rst_dagg_4channels_i,
    input [ 5:0] tio_rst_gwt_psi_i,
    input [35:0] tio_rst_dagg_4channels_i,

    output [ 5:0] rst_gwt_analog_o,
    output [ 5:0] rst_gwt_digital_o,
    output [ 5:0] rst_gwt_fifo_o,
    output [35:0] rst_dagg_4channels_o
);

  parameter FSM_RESET_SERIALIZER = 3'b000;
  parameter FSM_WAIT_FOR_SERIALIZER = 3'b001;
  parameter FSM_RESET_DATA_AGGR = 3'b010;
  parameter FSM_WAIT_FOR_DATA_AGGR = 3'b011;
  parameter FSM_READY = 3'b100;
  reg [2:0] state;

  reg [5:0] rst_gwt_analog;
  reg [5:0] rst_gwt_digital;
  reg [5:0] rst_gwt_fifo;
  reg [35:0] rst_dagg_4channels;
  reg enable_watchdog;
  assign enable_watchdog_o = enable_watchdog;
  assign rst_gwt_analog_o = rst_gwt_analog;
  assign rst_gwt_digital_o = rst_gwt_digital;
  assign rst_gwt_fifo_o = rst_gwt_fifo;
  assign rst_dagg_4channels_o = rst_dagg_4channels;

  wire [5:0] lock_enabled_ch_gwt_psi;
  assign lock_enabled_ch_gwt_psi[0] = lock_gwt_psi_i[0] || !enable_gwt_psi_i[0];
  assign lock_enabled_ch_gwt_psi[1] = lock_gwt_psi_i[1] || !enable_gwt_psi_i[1];
  assign lock_enabled_ch_gwt_psi[2] = lock_gwt_psi_i[2] || !enable_gwt_psi_i[2];
  assign lock_enabled_ch_gwt_psi[3] = lock_gwt_psi_i[3] || !enable_gwt_psi_i[3];
  assign lock_enabled_ch_gwt_psi[4] = lock_gwt_psi_i[4] || !enable_gwt_psi_i[4];
  assign lock_enabled_ch_gwt_psi[5] = lock_gwt_psi_i[5] || !enable_gwt_psi_i[5];

  integer i;
  reg [35:0] lock_enabled_4ch_dagg;
  always @* begin
    for (i = 0; i < 36; i = i + 1) begin
      lock_enabled_4ch_dagg[i] <= (lock_dagg_i[i*4] || !enable_channel_dagg_i[i*4]) && (lock_dagg_i[i*4+1] || !enable_channel_dagg_i[i*4+1]) && (lock_dagg_i[i*4+2] || !enable_channel_dagg_i[i*4+2]) && (lock_dagg_i[i*4+3] || !enable_channel_dagg_i[i*4+3]);
    end
  end

  //resets from timeout manager and watchdog
  reg [5:0] rst_gwt_psi;

  always @* begin
    for (i = 0; i < 6; i = i + 1) begin
      rst_gwt_psi[i] <= wdg_rst_gwt_psi_i[i] || tio_rst_gwt_psi_i[i];
    end
    for (i = 0; i < 36; i = i + 1) begin
      rst_dagg_4channels[i] <= wdg_rst_dagg_4channels_i[i] || tio_rst_dagg_4channels_i[i];
    end
  end

  // Power-up state machine
  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      state <= #1 FSM_RESET_SERIALIZER;
      rst_gwt_analog <= #1 6'd0;
      rst_gwt_digital <= #1 6'd0;
      rst_gwt_fifo <= #1 6'd0;
      rst_dagg_4channels <= #1 36'hFFFF_FFFF_F;
    end else begin
      rst_gwt_analog <= #1 6'h3F;
      rst_gwt_digital <= #1 6'h3F;
      rst_gwt_fifo <= #1 6'h3F;
      rst_dagg_4channels <= #1 36'd0;
      enable_watchdog <= #1 0;
      case (state)
        FSM_RESET_SERIALIZER: begin
          state <= #1 FSM_WAIT_FOR_SERIALIZER;
          for (i = 0; i < 6; i = i + 1) begin
            if (!lock_enabled_ch_gwt_psi[i]) begin
              rst_gwt_analog[i] <= #1 0;
              rst_gwt_digital[i] <= #1 0;
              rst_gwt_fifo[i] <= #1 0;
            end
          end
          for (i = 0; i < 36; i = i + 1) begin
            if (!lock_enabled_4ch_dagg[i]) begin
              rst_dagg_4channels[i] <= #1 1;
            end
          end
        end
        FSM_WAIT_FOR_SERIALIZER: begin
          if (lock_enabled_ch_gwt_psi == 6'h3F) state <= #1 FSM_RESET_DATA_AGGR;
          else state <= #1 FSM_WAIT_FOR_SERIALIZER;

          for (i = 0; i < 36; i = i + 1) begin
            if (!lock_enabled_4ch_dagg[i]) begin
              rst_dagg_4channels[i] <= #1 1;
            end
          end
        end
        FSM_RESET_DATA_AGGR: begin
          state <= #1 FSM_WAIT_FOR_DATA_AGGR;

          for (i = 0; i < 36; i = i + 1) begin
            if (!lock_enabled_4ch_dagg[i]) begin
              rst_dagg_4channels[i] <= #1 1;
            end
          end
        end
        FSM_WAIT_FOR_DATA_AGGR: begin
          if (lock_enabled_4ch_dagg == 36'hF_FFFF_FFFF) state <= #1 FSM_READY;
          else state <= #1 FSM_WAIT_FOR_DATA_AGGR;
        end
        FSM_READY: begin
          enable_watchdog <= #1 1;
          if (rst_gwt_psi != 6'd0) state <= #1 FSM_RESET_SERIALIZER;
          else if (rst_dagg_4channels != 36'd0) state <= #1 FSM_RESET_DATA_AGGR;
          else state <= #1 FSM_READY;
        end
        default: begin
          enable_watchdog <= #1 1;
          if (rst_gwt_psi != 6'd0) state <= #1 FSM_RESET_SERIALIZER;
          else if (rst_dagg_4channels != 36'd0) state <= #1 FSM_RESET_DATA_AGGR;
          else state <= #1 FSM_READY;
        end
      endcase
    end

  end
endmodule
