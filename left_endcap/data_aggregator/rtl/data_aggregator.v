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

module data_aggregator (
    // Clocks inputs:
    input clk_40_i,
    input clk_40fsm_i,
    input clk_80_i,
    input clk_160_i,

    // Slow control:
    input sc_clk_i,
    input sc_rst_i,
    input sc_wr_i,
    output sc_rd_o,
    input [7:0] sc_addr_i,

    // Data:
    input  [23:0] data_i,
    output [95:0] data_aligned_o,

    // Control inputs:
    input  [ 5:0] reset_channels_i,
    output [23:0] channel_locked_o,
    output [23:0] enable_channel_o,
    output [23:0] prbs_valid_o
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default triplicate
  // tmrg do_not_triplicate data_i
  // tmrg do_not_triplicate clk_40_i clk40
  // tmrg do_not_triplicate clk_80_i clk80
  // tmrg do_not_triplicate clk_160_i clk160
  // -------------------------------------------------------------------------- //

  // ////////////////////////////////////////////////////////////////
  // sc_endpoint - carbon copy from mosaix_rtl/slow_control/rtl/gen/sc_lec_endpoint_inst.svh
  `include "sc_lec_data_aggregator_endpoint_inst.svh"

  assign sc_lec_data_aggregator_endpoint_address = sc_addr_i;
  assign sc_lec_data_aggregator_endpoint_bcast_address = {5'b11101, 3'd0};
  assign sc_lec_data_aggregator_endpoint_bcast_address_mask = 8'hFF;
  assign sc_lec_data_aggregator_endpoint_bcast_enable = 1'b1;
  assign sc_lec_data_aggregator_clk = sc_clk_i;
  assign sc_lec_data_aggregator_rst = sc_rst_i;
  assign sc_lec_data_aggregator_wr = sc_wr_i;
  assign sc_rd_o = sc_lec_data_aggregator_rd;

  wire [5:0] clk40;
  wire [5:0] clk40fsm;
  wire [5:0] clk80;
  wire [5:0] clk160;
  assign clk40 = {6{clk_40_i}};
  assign clk40fsm = {6{clk_40fsm_i}};
  assign clk80 = {6{clk_80_i}};
  assign clk160 = {6{clk_160_i}};

  wire [5:0] enable_re_init;
  assign enable_re_init = {6{cfg_rw_control_cfg__re_init_en}};
  wire [5:0] data_gating_enable;
  assign data_gating_enable = {6{cfg_rw_control_cfg__data_gating_en}};

  // verilog_lint: waive-start unpacked-dimensions-range-ordering

  // data signal definitions
  wire [15:0] data_lr_out[5:0];
  assign data_aligned_o[95:80] = data_lr_out[5];
  assign data_aligned_o[79:64] = data_lr_out[4];
  assign data_aligned_o[63:48] = data_lr_out[3];
  assign data_aligned_o[47:32] = data_lr_out[2];
  assign data_aligned_o[31:16] = data_lr_out[1];
  assign data_aligned_o[15:0]  = data_lr_out[0];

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
  assign track_mode[5] = cfg_rw_track_mode_cfg__lr_all[11:10];
  assign track_mode[4] = cfg_rw_track_mode_cfg__lr_all[9:8];
  assign track_mode[3] = cfg_rw_track_mode_cfg__lr_all[7:6];
  assign track_mode[2] = cfg_rw_track_mode_cfg__lr_all[5:4];
  assign track_mode[1] = cfg_rw_track_mode_cfg__lr_all[3:2];
  assign track_mode[0] = cfg_rw_track_mode_cfg__lr_all[1:0];

  wire [3:0] enable_channel[5:0];
  assign enable_channel[5] = cfg_rw_enable_channel_24_17_cfg__ch_24_17[7:4];
  assign enable_channel[4] = cfg_rw_enable_channel_24_17_cfg__ch_24_17[3:0];
  assign enable_channel[3] = cfg_rw_enable_channel_16_1_cfg__ch_16_1[15:12];
  assign enable_channel[2] = cfg_rw_enable_channel_16_1_cfg__ch_16_1[11:8];
  assign enable_channel[1] = cfg_rw_enable_channel_16_1_cfg__ch_16_1[7:4];
  assign enable_channel[0] = cfg_rw_enable_channel_16_1_cfg__ch_16_1[3:0];
  assign enable_channel_o = {
    cfg_rw_enable_channel_24_17_cfg__ch_24_17, cfg_rw_enable_channel_16_1_cfg__ch_16_1
  };

  wire [3:0] train_channel[5:0];
  assign train_channel[5] = cfg_rw_train_channel_6_5_cfg__lr6;
  assign train_channel[4] = cfg_rw_train_channel_6_5_cfg__lr5;
  assign train_channel[3] = cfg_rw_train_channel_4_1_cfg__lr4;
  assign train_channel[2] = cfg_rw_train_channel_4_1_cfg__lr3;
  assign train_channel[1] = cfg_rw_train_channel_4_1_cfg__lr2;
  assign train_channel[0] = cfg_rw_train_channel_4_1_cfg__lr1;

  wire [3:0] init_phase_ch0[5:0];
  assign init_phase_ch0[5] = cfg_rw_phase_set_lr6_cfg__lr6[3:0];
  assign init_phase_ch0[4] = cfg_rw_phase_set_lr5_cfg__lr5[3:0];
  assign init_phase_ch0[3] = cfg_rw_phase_set_lr4_cfg__lr4[3:0];
  assign init_phase_ch0[2] = cfg_rw_phase_set_lr3_cfg__lr3[3:0];
  assign init_phase_ch0[1] = cfg_rw_phase_set_lr2_cfg__lr2[3:0];
  assign init_phase_ch0[0] = cfg_rw_phase_set_lr1_cfg__lr1[3:0];
  wire [3:0] init_phase_ch1[5:0];
  assign init_phase_ch1[5] = cfg_rw_phase_set_lr6_cfg__lr6[7:4];
  assign init_phase_ch1[4] = cfg_rw_phase_set_lr5_cfg__lr5[7:4];
  assign init_phase_ch1[3] = cfg_rw_phase_set_lr4_cfg__lr4[7:4];
  assign init_phase_ch1[2] = cfg_rw_phase_set_lr3_cfg__lr3[7:4];
  assign init_phase_ch1[1] = cfg_rw_phase_set_lr2_cfg__lr2[7:4];
  assign init_phase_ch1[0] = cfg_rw_phase_set_lr1_cfg__lr1[7:4];
  wire [3:0] init_phase_ch2[5:0];
  assign init_phase_ch2[5] = cfg_rw_phase_set_lr6_cfg__lr6[11:8];
  assign init_phase_ch2[4] = cfg_rw_phase_set_lr5_cfg__lr5[11:8];
  assign init_phase_ch2[3] = cfg_rw_phase_set_lr4_cfg__lr4[11:8];
  assign init_phase_ch2[2] = cfg_rw_phase_set_lr3_cfg__lr3[11:8];
  assign init_phase_ch2[1] = cfg_rw_phase_set_lr2_cfg__lr2[11:8];
  assign init_phase_ch2[0] = cfg_rw_phase_set_lr1_cfg__lr1[11:8];
  wire [3:0] init_phase_ch3[5:0];
  assign init_phase_ch3[5] = cfg_rw_phase_set_lr6_cfg__lr6[15:12];
  assign init_phase_ch3[4] = cfg_rw_phase_set_lr5_cfg__lr5[15:12];
  assign init_phase_ch3[3] = cfg_rw_phase_set_lr4_cfg__lr4[15:12];
  assign init_phase_ch3[2] = cfg_rw_phase_set_lr3_cfg__lr3[15:12];
  assign init_phase_ch3[1] = cfg_rw_phase_set_lr2_cfg__lr2[15:12];
  assign init_phase_ch3[0] = cfg_rw_phase_set_lr1_cfg__lr1[15:12];

  wire [3:0] locked_phase_ch0[5:0];
  wire [3:0] locked_phase_ch1[5:0];
  wire [3:0] locked_phase_ch2[5:0];
  wire [3:0] locked_phase_ch3[5:0];
  assign cfg_ro_phase_get_lr1_status__lr6 = {
    locked_phase_ch3[5], locked_phase_ch2[5], locked_phase_ch1[5], locked_phase_ch0[5]
  };
  assign cfg_ro_phase_get_lr1_status__lr5 = {
    locked_phase_ch3[4], locked_phase_ch2[4], locked_phase_ch1[4], locked_phase_ch0[4]
  };
  assign cfg_ro_phase_get_lr1_status__lr4 = {
    locked_phase_ch3[3], locked_phase_ch2[3], locked_phase_ch1[3], locked_phase_ch0[3]
  };
  assign cfg_ro_phase_get_lr1_status__lr3 = {
    locked_phase_ch3[2], locked_phase_ch2[2], locked_phase_ch1[2], locked_phase_ch0[2]
  };
  assign cfg_ro_phase_get_lr1_status__lr2 = {
    locked_phase_ch3[1], locked_phase_ch2[1], locked_phase_ch1[1], locked_phase_ch0[1]
  };
  assign cfg_ro_phase_get_lr1_status__lr1 = {
    locked_phase_ch3[0], locked_phase_ch2[0], locked_phase_ch1[0], locked_phase_ch0[0]
  };

  wire [3:0] channel_locked[5:0];
  assign channel_locked_o[23:20] = channel_locked[5];
  assign channel_locked_o[19:16] = channel_locked[4];
  assign channel_locked_o[15:12] = channel_locked[3];
  assign channel_locked_o[11:8] = channel_locked[2];
  assign channel_locked_o[7:4] = channel_locked[1];
  assign channel_locked_o[3:0] = channel_locked[0];

  assign cfg_ro_lock_24_17_status_status__lock = {channel_locked[5], channel_locked[4]};
  assign cfg_ro_lock_16_1_status__ch_16_1 = {
    channel_locked[3], channel_locked[2], channel_locked[1], channel_locked[0]
  };

  wire [3:0] prbs_error[5:0];
  assign cfg_ro_prbs_error_6_5_status__lr_6_5 = {prbs_error[5], prbs_error[4]};
  assign cfg_ro_prbs_error_4_1_status__lr_4_1 = {
    prbs_error[3], prbs_error[2], prbs_error[1], prbs_error[0]
  };

  wire [3:0] prbs_valid[5:0];
  assign cfg_ro_prbs_valid_24_17_status__ch_24_17 = {prbs_valid[5], prbs_valid[4]};
  assign cfg_ro_prbs_valid_16_1_status__ch_16_1 = {
    prbs_valid[3], prbs_valid[2], prbs_valid[1], prbs_valid[0]
  };
  assign prbs_valid_o = {
    cfg_ro_prbs_valid_24_17_status__ch_24_17, cfg_ro_prbs_valid_16_1_status__ch_16_1
  };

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
          .reset_channels_i(reset_channels_i[i]),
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
          .prbs_cnt_i(cfg_rw_prbs_cfg__prbs_cnt),
          .prbs_mode_i(cfg_rw_prbs_cfg__prbs_mode[i]),
          .prbs_on_i(cfg_rw_prbs_cfg__prbs_on[i]),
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

      // Delay line control
      .enable_lr0_i(enable_channel[0]),
      .enable_lr1_i(enable_channel[1]),
      .enable_lr2_i(enable_channel[2]),
      .enable_lr3_i(enable_channel[3]),
      .enable_lr4_i(enable_channel[4]),
      .enable_lr5_i(enable_channel[5]),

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
      .serial_data_lr0_i(data_i[3:0]),
      .serial_data_lr1_i(data_i[7:4]),
      .serial_data_lr2_i(data_i[11:8]),
      .serial_data_lr3_i(data_i[15:12]),
      .serial_data_lr4_i(data_i[19:16]),
      .serial_data_lr5_i(data_i[23:20]),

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
