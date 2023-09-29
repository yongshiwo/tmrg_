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
`timescale 1ps / 1ps

module data_aggregator (
    // Clocks inputs:
    input clk_40_i,
    input clk_40fsm_i,
    input clk_80_i,
    input clk_160_i,

    // data inputs:
    input [3:0] data_lr0_i,
    input [3:0] data_lr1_i,
    input [3:0] data_lr2_i,
    input [3:0] data_lr3_i,
    input [3:0] data_lr4_i,
    input [3:0] data_lr5_i,

    // Control inputs:
    input data_gating_enable_i,
    input enable_re_init_i,

    input [1:0] track_mode_lr0_i,
    input [1:0] track_mode_lr1_i,
    input [1:0] track_mode_lr2_i,
    input [1:0] track_mode_lr3_i,
    input [1:0] track_mode_lr4_i,
    input [1:0] track_mode_lr5_i,

    input [3:0] enable_channel_lr0_i,
    input [3:0] enable_channel_lr1_i,
    input [3:0] enable_channel_lr2_i,
    input [3:0] enable_channel_lr3_i,
    input [3:0] enable_channel_lr4_i,
    input [3:0] enable_channel_lr5_i,

    input reset_channels_lr0_i,
    input reset_channels_lr1_i,
    input reset_channels_lr2_i,
    input reset_channels_lr3_i,
    input reset_channels_lr4_i,
    input reset_channels_lr5_i,

    input [3:0] train_channel_lr0_i,
    input [3:0] train_channel_lr1_i,
    input [3:0] train_channel_lr2_i,
    input [3:0] train_channel_lr3_i,
    input [3:0] train_channel_lr4_i,
    input [3:0] train_channel_lr5_i,

    input [15:0] init_phase_lr0_i,
    input [15:0] init_phase_lr1_i,
    input [15:0] init_phase_lr2_i,
    input [15:0] init_phase_lr3_i,
    input [15:0] init_phase_lr4_i,
    input [15:0] init_phase_lr5_i,

    // Data outputs:
    output [15:0] data_lr0_o,
    output [15:0] data_lr1_o,
    output [15:0] data_lr2_o,
    output [15:0] data_lr3_o,
    output [15:0] data_lr4_o,
    output [15:0] data_lr5_o,

    // Control outputs:
    output [15:0] locked_phase_lr0_o,
    output [15:0] locked_phase_lr1_o,
    output [15:0] locked_phase_lr2_o,
    output [15:0] locked_phase_lr3_o,
    output [15:0] locked_phase_lr4_o,
    output [15:0] locked_phase_lr5_o,

    // Status outputs:
    output [23:0] channel_locked_o,

    // prbs config
    input  [ 3:0] prbs_cnt_i,
    input  [ 5:0] prbs_mode_i,
    input  [ 5:0] prbs_on_i,
    output [ 3:0] prbs_error_lr0_o,
    output [ 3:0] prbs_error_lr1_o,
    output [ 3:0] prbs_error_lr2_o,
    output [ 3:0] prbs_error_lr3_o,
    output [ 3:0] prbs_error_lr4_o,
    output [ 3:0] prbs_error_lr5_o,
    output [23:0] prbs_valid_o
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default triplicate
  // tmrg do_not_triplicate data_lr0_i data_lr1_i data_lr2_i data_lr3_i data_lr4_i data_lr5_i
  // tmrg do_not_triplicate clk_40_i clk40
  // tmrg do_not_triplicate clk_80_i clk80
  // tmrg do_not_triplicate clk_160_i clk160
  // -------------------------------------------------------------------------- //


  wire [5:0] clk40;
  wire [5:0] clk40fsm;
  wire [5:0] clk80;
  wire [5:0] clk160;
  assign clk40 = {6{clk_40_i}};
  assign clk40fsm = {6{clk_40fsm_i}};
  assign clk80 = {6{clk_80_i}};
  assign clk160 = {6{clk_160_i}};

  wire [5:0] enable_re_init;
  assign enable_re_init = {6{enable_re_init_i}};
  wire [5:0] data_gating_enable;
  assign data_gating_enable = {6{data_gating_enable_i}};

  // verilog_lint: waive-start unpacked-dimensions-range-ordering


  // data signal definitions

  wire [15:0] data_lr_out[5:0];
  assign data_lr5_o = data_lr_out[5];
  assign data_lr4_o = data_lr_out[4];
  assign data_lr3_o = data_lr_out[3];
  assign data_lr2_o = data_lr_out[2];
  assign data_lr1_o = data_lr_out[1];
  assign data_lr0_o = data_lr_out[0];

  wire [14:0] gen_phase_ch0[5:0];
  wire [14:0] gen_phase_ch1[5:0];
  wire [14:0] gen_phase_ch2[5:0];
  wire [14:0] gen_phase_ch3[5:0];

  // control signal definitions for Phase Generator
  wire [3:0] sampling_clk[5:0];

  wire [14:0] cell_enable_ch0[5:0];
  wire [14:0] cell_enable_ch1[5:0];
  wire [14:0] cell_enable_ch2[5:0];
  wire [14:0] cell_enable_ch3[5:0];
  wire [14:0] cell_buffer_enable_ch0[5:0];
  wire [14:0] cell_buffer_enable_ch1[5:0];
  wire [14:0] cell_buffer_enable_ch2[5:0];
  wire [14:0] cell_buffer_enable_ch3[5:0];

  // control signal definitions for line receivers
  wire [1:0] track_mode[5:0];
  assign track_mode[5] = track_mode_lr5_i;
  assign track_mode[4] = track_mode_lr4_i;
  assign track_mode[3] = track_mode_lr3_i;
  assign track_mode[2] = track_mode_lr2_i;
  assign track_mode[1] = track_mode_lr1_i;
  assign track_mode[0] = track_mode_lr0_i;

  wire [3:0] enable_channel[5:0];
  assign enable_channel[5] = enable_channel_lr5_i;
  assign enable_channel[4] = enable_channel_lr4_i;
  assign enable_channel[3] = enable_channel_lr3_i;
  assign enable_channel[2] = enable_channel_lr2_i;
  assign enable_channel[1] = enable_channel_lr1_i;
  assign enable_channel[0] = enable_channel_lr0_i;

  wire [5:0] reset_channels;
  assign reset_channels[5] = reset_channels_lr5_i;
  assign reset_channels[4] = reset_channels_lr4_i;
  assign reset_channels[3] = reset_channels_lr3_i;
  assign reset_channels[2] = reset_channels_lr2_i;
  assign reset_channels[1] = reset_channels_lr1_i;
  assign reset_channels[0] = reset_channels_lr0_i;

  wire [3:0] train_channel[5:0];
  assign train_channel[5] = train_channel_lr5_i;
  assign train_channel[4] = train_channel_lr4_i;
  assign train_channel[3] = train_channel_lr3_i;
  assign train_channel[2] = train_channel_lr2_i;
  assign train_channel[1] = train_channel_lr1_i;
  assign train_channel[0] = train_channel_lr0_i;

  wire [3:0] init_phase_ch0[5:0];
  assign init_phase_ch0[5] = init_phase_lr5_i[3:0];
  assign init_phase_ch0[4] = init_phase_lr4_i[3:0];
  assign init_phase_ch0[3] = init_phase_lr3_i[3:0];
  assign init_phase_ch0[2] = init_phase_lr2_i[3:0];
  assign init_phase_ch0[1] = init_phase_lr1_i[3:0];
  assign init_phase_ch0[0] = init_phase_lr0_i[3:0];
  wire [3:0] init_phase_ch1[5:0];
  assign init_phase_ch1[5] = init_phase_lr5_i[7:4];
  assign init_phase_ch1[4] = init_phase_lr4_i[7:4];
  assign init_phase_ch1[3] = init_phase_lr3_i[7:4];
  assign init_phase_ch1[2] = init_phase_lr2_i[7:4];
  assign init_phase_ch1[1] = init_phase_lr1_i[7:4];
  assign init_phase_ch1[0] = init_phase_lr0_i[7:4];
  wire [3:0] init_phase_ch2[5:0];
  assign init_phase_ch2[5] = init_phase_lr5_i[11:8];
  assign init_phase_ch2[4] = init_phase_lr4_i[11:8];
  assign init_phase_ch2[3] = init_phase_lr3_i[11:8];
  assign init_phase_ch2[2] = init_phase_lr2_i[11:8];
  assign init_phase_ch2[1] = init_phase_lr1_i[11:8];
  assign init_phase_ch2[0] = init_phase_lr0_i[11:8];
  wire [3:0] init_phase_ch3[5:0];
  assign init_phase_ch3[5] = init_phase_lr5_i[15:12];
  assign init_phase_ch3[4] = init_phase_lr4_i[15:12];
  assign init_phase_ch3[3] = init_phase_lr3_i[15:12];
  assign init_phase_ch3[2] = init_phase_lr2_i[15:12];
  assign init_phase_ch3[1] = init_phase_lr1_i[15:12];
  assign init_phase_ch3[0] = init_phase_lr0_i[15:12];

  wire [3:0] locked_phase_ch0[5:0];
  wire [3:0] locked_phase_ch1[5:0];
  wire [3:0] locked_phase_ch2[5:0];
  wire [3:0] locked_phase_ch3[5:0];
  assign locked_phase_lr5_o = {
    locked_phase_ch3[5], locked_phase_ch2[5], locked_phase_ch1[5], locked_phase_ch0[5]
  };
  assign locked_phase_lr4_o = {
    locked_phase_ch3[4], locked_phase_ch2[4], locked_phase_ch1[4], locked_phase_ch0[4]
  };
  assign locked_phase_lr3_o = {
    locked_phase_ch3[3], locked_phase_ch2[3], locked_phase_ch1[3], locked_phase_ch0[3]
  };
  assign locked_phase_lr2_o = {
    locked_phase_ch3[2], locked_phase_ch2[2], locked_phase_ch1[2], locked_phase_ch0[2]
  };
  assign locked_phase_lr1_o = {
    locked_phase_ch3[1], locked_phase_ch2[1], locked_phase_ch1[1], locked_phase_ch0[1]
  };
  assign locked_phase_lr0_o = {
    locked_phase_ch3[0], locked_phase_ch2[0], locked_phase_ch1[0], locked_phase_ch0[0]
  };

  wire [3:0] channel_locked[5:0];
  assign channel_locked_o[23:20] = channel_locked[5];
  assign channel_locked_o[19:16] = channel_locked[4];
  assign channel_locked_o[15:12] = channel_locked[3];
  assign channel_locked_o[11:8]  = channel_locked[2];
  assign channel_locked_o[7:4]   = channel_locked[1];
  assign channel_locked_o[3:0]   = channel_locked[0];

  wire [3:0] prbs_error[5:0];
  assign prbs_error_lr5_o = prbs_error[5];
  assign prbs_error_lr4_o = prbs_error[4];
  assign prbs_error_lr3_o = prbs_error[3];
  assign prbs_error_lr2_o = prbs_error[2];
  assign prbs_error_lr1_o = prbs_error[1];
  assign prbs_error_lr0_o = prbs_error[0];

  wire [3:0] prbs_valid[5:0];
  assign prbs_valid_o[23:20] = prbs_valid[5];
  assign prbs_valid_o[19:16] = prbs_valid[4];
  assign prbs_valid_o[15:12] = prbs_valid[3];
  assign prbs_valid_o[11:8]  = prbs_valid[2];
  assign prbs_valid_o[7:4]   = prbs_valid[1];
  assign prbs_valid_o[3:0]   = prbs_valid[0];

  genvar i;
  generate
    for (i = 0; i < 6; i = i + 1) begin : gen_lr
      line_receiver line_receiver (
          .clk_40fsm_i(clk40fsm[i]),
          .clk_40_i(clk40[i]),
          .clk_80_i(clk80[i]),
          .clk_160_i(clk160[i]),
          .enable_re_init_i(enable_re_init[i]),
          .track_mode_i(track_mode[i]),
          .enable_channel_i(enable_channel[i]),
          .reset_channels_i(reset_channels[i]),
          .train_channel_i(train_channel[i]),
          .data_gating_enable_i(data_gating_enable[i]),
          .init_phase_ch0_i(init_phase_ch0[i]),
          .init_phase_ch1_i(init_phase_ch1[i]),
          .init_phase_ch2_i(init_phase_ch2[i]),
          .init_phase_ch3_i(init_phase_ch3[i]),
          .data_o(data_lr_out[i]),
          .locked_phase_ch0_o(locked_phase_ch0[i]),
          .locked_phase_ch1_o(locked_phase_ch1[i]),
          .locked_phase_ch2_o(locked_phase_ch2[i]),
          .locked_phase_ch3_o(locked_phase_ch3[i]),
          .channel_locked_o(channel_locked[i]),
          .ch0out_i(gen_phase_ch0[i]),
          .ch1out_i(gen_phase_ch1[i]),
          .ch2out_i(gen_phase_ch2[i]),
          .ch3out_i(gen_phase_ch3[i]),
          .sampling_clocks_o(sampling_clk[i]),
          .cell_enable_ch0_o(cell_enable_ch0[i]),
          .cell_enable_ch1_o(cell_enable_ch1[i]),
          .cell_enable_ch2_o(cell_enable_ch2[i]),
          .cell_enable_ch3_o(cell_enable_ch3[i]),
          .cell_buffer_enable_ch0_o(cell_buffer_enable_ch0[i]),
          .cell_buffer_enable_ch1_o(cell_buffer_enable_ch1[i]),
          .cell_buffer_enable_ch2_o(cell_buffer_enable_ch2[i]),
          .cell_buffer_enable_ch3_o(cell_buffer_enable_ch3[i]),
          .prbs_cnt_i(prbs_cnt_i),
          .prbs_mode_i(prbs_mode_i[i]),
          .prbs_on_i(prbs_on_i[i]),
          .prbs_error_o(prbs_error[i]),
          .prbs_valid_o(prbs_valid[i])
      );
    end
  endgenerate

  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  // Phase Generator ------------------------------------------------------------------------------------------------------------------------------------------ //
  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  PhaseGenWrapper phase_generator (
      // Sampling clocks
      .sampling_clocks_lr0_i(sampling_clk[0]),
      .sampling_clocks_lr1_i(sampling_clk[1]),
      .sampling_clocks_lr2_i(sampling_clk[2]),
      .sampling_clocks_lr3_i(sampling_clk[3]),
      .sampling_clocks_lr4_i(sampling_clk[4]),
      .sampling_clocks_lr5_i(sampling_clk[5]),

      // Delay line controll
      .enable_lr0_i(enable_channel_lr0_i),
      .enable_lr1_i(enable_channel_lr1_i),
      .enable_lr2_i(enable_channel_lr2_i),
      .enable_lr3_i(enable_channel_lr3_i),
      .enable_lr4_i(enable_channel_lr4_i),
      .enable_lr5_i(enable_channel_lr5_i),

      .ch0_cell_enable_lr0_i(cell_enable_ch0[0]),
      .ch1_cell_enable_lr0_i(cell_enable_ch1[0]),
      .ch2_cell_enable_lr0_i(cell_enable_ch2[0]),
      .ch3_cell_enable_lr0_i(cell_enable_ch3[0]),
      .ch0_cell_buffer_enable_lr0_i(cell_buffer_enable_ch0[0]),
      .ch1_cell_buffer_enable_lr0_i(cell_buffer_enable_ch1[0]),
      .ch2_cell_buffer_enable_lr0_i(cell_buffer_enable_ch2[0]),
      .ch3_cell_buffer_enable_lr0_i(cell_buffer_enable_ch3[0]),

      .ch0_cell_enable_lr1_i(cell_enable_ch0[1]),
      .ch1_cell_enable_lr1_i(cell_enable_ch1[1]),
      .ch2_cell_enable_lr1_i(cell_enable_ch2[1]),
      .ch3_cell_enable_lr1_i(cell_enable_ch3[1]),
      .ch0_cell_buffer_enable_lr1_i(cell_buffer_enable_ch0[1]),
      .ch1_cell_buffer_enable_lr1_i(cell_buffer_enable_ch1[1]),
      .ch2_cell_buffer_enable_lr1_i(cell_buffer_enable_ch2[1]),
      .ch3_cell_buffer_enable_lr1_i(cell_buffer_enable_ch3[1]),

      .ch0_cell_enable_lr2_i(cell_enable_ch0[2]),
      .ch1_cell_enable_lr2_i(cell_enable_ch1[2]),
      .ch2_cell_enable_lr2_i(cell_enable_ch2[2]),
      .ch3_cell_enable_lr2_i(cell_enable_ch3[2]),
      .ch0_cell_buffer_enable_lr2_i(cell_buffer_enable_ch0[2]),
      .ch1_cell_buffer_enable_lr2_i(cell_buffer_enable_ch1[2]),
      .ch2_cell_buffer_enable_lr2_i(cell_buffer_enable_ch2[2]),
      .ch3_cell_buffer_enable_lr2_i(cell_buffer_enable_ch3[2]),

      .ch0_cell_enable_lr3_i(cell_enable_ch0[3]),
      .ch1_cell_enable_lr3_i(cell_enable_ch1[3]),
      .ch2_cell_enable_lr3_i(cell_enable_ch2[3]),
      .ch3_cell_enable_lr3_i(cell_enable_ch3[3]),
      .ch0_cell_buffer_enable_lr3_i(cell_buffer_enable_ch0[3]),
      .ch1_cell_buffer_enable_lr3_i(cell_buffer_enable_ch1[3]),
      .ch2_cell_buffer_enable_lr3_i(cell_buffer_enable_ch2[3]),
      .ch3_cell_buffer_enable_lr3_i(cell_buffer_enable_ch3[3]),

      .ch0_cell_enable_lr4_i(cell_enable_ch0[4]),
      .ch1_cell_enable_lr4_i(cell_enable_ch1[4]),
      .ch2_cell_enable_lr4_i(cell_enable_ch2[4]),
      .ch3_cell_enable_lr4_i(cell_enable_ch3[4]),
      .ch0_cell_buffer_enable_lr4_i(cell_buffer_enable_ch0[4]),
      .ch1_cell_buffer_enable_lr4_i(cell_buffer_enable_ch1[4]),
      .ch2_cell_buffer_enable_lr4_i(cell_buffer_enable_ch2[4]),
      .ch3_cell_buffer_enable_lr4_i(cell_buffer_enable_ch3[4]),

      .ch0_cell_enable_lr5_i(cell_enable_ch0[5]),
      .ch1_cell_enable_lr5_i(cell_enable_ch1[5]),
      .ch2_cell_enable_lr5_i(cell_enable_ch2[5]),
      .ch3_cell_enable_lr5_i(cell_enable_ch3[5]),
      .ch0_cell_buffer_enable_lr5_i(cell_buffer_enable_ch0[5]),
      .ch1_cell_buffer_enable_lr5_i(cell_buffer_enable_ch1[5]),
      .ch2_cell_buffer_enable_lr5_i(cell_buffer_enable_ch2[5]),
      .ch3_cell_buffer_enable_lr5_i(cell_buffer_enable_ch3[5]),

      // Delay lines inputs:
      .serial_data_lr0_i(data_lr0_i),
      .serial_data_lr1_i(data_lr0_i),
      .serial_data_lr2_i(data_lr0_i),
      .serial_data_lr3_i(data_lr0_i),
      .serial_data_lr4_i(data_lr0_i),
      .serial_data_lr5_i(data_lr0_i),

      // Delay line outputs
      .gen_phases_ch0_lr0_o(gen_phase_ch0[0]),
      .gen_phases_ch1_lr0_o(gen_phase_ch1[0]),
      .gen_phases_ch2_lr0_o(gen_phase_ch2[0]),
      .gen_phases_ch3_lr0_o(gen_phase_ch3[0]),

      .gen_phases_ch0_lr1_o(gen_phase_ch0[1]),
      .gen_phases_ch1_lr1_o(gen_phase_ch1[1]),
      .gen_phases_ch2_lr1_o(gen_phase_ch2[1]),
      .gen_phases_ch3_lr1_o(gen_phase_ch3[1]),

      .gen_phases_ch0_lr2_o(gen_phase_ch0[2]),
      .gen_phases_ch1_lr2_o(gen_phase_ch1[2]),
      .gen_phases_ch2_lr2_o(gen_phase_ch2[2]),
      .gen_phases_ch3_lr2_o(gen_phase_ch3[2]),

      .gen_phases_ch0_lr3_o(gen_phase_ch0[3]),
      .gen_phases_ch1_lr3_o(gen_phase_ch1[3]),
      .gen_phases_ch2_lr3_o(gen_phase_ch2[3]),
      .gen_phases_ch3_lr3_o(gen_phase_ch3[3]),

      .gen_phases_ch0_lr4_o(gen_phase_ch0[4]),
      .gen_phases_ch1_lr4_o(gen_phase_ch1[4]),
      .gen_phases_ch2_lr4_o(gen_phase_ch2[4]),
      .gen_phases_ch3_lr4_o(gen_phase_ch3[4]),

      .gen_phases_ch0_lr5_o(gen_phase_ch0[5]),
      .gen_phases_ch1_lr5_o(gen_phase_ch1[5]),
      .gen_phases_ch2_lr5_o(gen_phase_ch2[5]),
      .gen_phases_ch3_lr5_o(gen_phase_ch3[5])
  );

endmodule
