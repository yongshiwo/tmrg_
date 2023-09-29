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
**  2023/09/18 Piotr Dorosz    : Created                                       *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps

module half_lec (
    input wire top1_bottom0_i,
    input wire [71:0] data_i,
    output wire [2:0] data_o,
    output wire [2:0] data_o_n,
    input wire clk40fsm_i,
    input wire clk40_i,
    input wire clk80_i,
    input wire clk160_i,
    input wire clk320_i,
    input wire rst_i,
    input wire pm_clk_i,  // no pm_endpoint yet
    input wire pm_wr_i,  // no pm_endpoint yet
    output wire pm_rd_o,  // no pm_endpoint yet
    input wire sc_clk_i,
    input wire sc_wr_i,
    output wire sc_rd_o
);

  reg [3:0] rst_d;
  integer i;
  // this is to keep the reset of hi_speed_channels longer than of clock_manager
  always @(posedge clk40fsm_i) begin
    rst_d[3] <= #1 rst_i;
    for (i = 0; i < 3; i = i + 1) begin
      rst_d[i] <= #1 rst_d[i+1];
    end
  end

  // ////////////////////////////////////////////////////////////////
  // sc_endpoint - carbon copy from mosaix_rtl/slow_control/rtl/gen/sc_lec_endpoint_inst.svh
  `include "sc_lec_endpoint_inst.svh"

  assign sc_lec_address = {4'd13, top1_bottom0_i, 3'b000, 1'b1};
  assign sc_lec_bcast_address = {4'd13, 1'b0, 3'b000, 1'b1};
  assign sc_lec_bcast_enable = 1'b0;
  assign sc_lec_clk = sc_clk_i;
  assign sc_lec_rst = rst_d[0];
  assign sc_lec_wr = sc_wr_i;
  assign sc_rd_o = sc_lec_rd;

  wire [23:0] sbb_tx_data[3];
  assign sbb_tx_data[2] = data_i[71:48];
  assign sbb_tx_data[1] = data_i[47:24];
  assign sbb_tx_data[0] = data_i[23:0];

  wire [2:0] uplink_scrambler_rst;
  assign uplink_scrambler_rst[0] = cfg_rw_hsch1_cfg__uplink_scrambler_rst || rst_d[0];
  assign uplink_scrambler_rst[1] = cfg_rw_hsch2_cfg__uplink_scrambler_rst || rst_d[0];
  assign uplink_scrambler_rst[2] = cfg_rw_hsch3_cfg__uplink_scrambler_rst || rst_d[0];

  hi_speed_ch hi_speed_ch0 (
      .clk_40fsm_i(clk40fsm_i),
      .clk_40_i(clk40_i),
      .clk_80_i(clk80_i),
      .clk_160_i(clk160_i),
      .clk_320_i(clk320_i),
      .rst_i(rst_d[0]),
      .data_i(sbb_tx_data[0]),
      .data_o(data_o[0]),
      .data_bar_o(data_o_n[0]),
      .sc_watchdog_enable_i(cfg_rw_hsch1_start_cfg__watchdog_en),
      .sc_timeout_manager_enable_i(cfg_rw_hsch1_start_cfg__timeout_en),
      .sc_timeout_count_dll_gwt_psi_i(cfg_rw_hsch1_start_cfg__timeout_cnt_lock_gwt),
      .sc_timeout_count_dll_data_agg_i(cfg_rw_hsch1_start_cfg__timeout_cnt_lock_dagg),
      .sc_timeout_count_gwt_psi_o(cfg_ro_hsch1_start_status__timeout_count_gwt_psi),
      .sc_timeout_count_data_agg_o(cfg_ro_hsch1_start_status__timeout_count_data_agg),
      .sc_data_gating_enable_i(cfg_rw_hsch1_cfg__data_gating_en),
      .sc_enable_re_init_i(cfg_rw_hsch1_cfg__re_init_en),
      .sc_enable_channel_i({
        cfg_rw_hsch1_train_lr_6_5_en_24_17__enable_channel, cfg_rw_hsch1_en_16_1__enable_channel
      }),
      .sc_track_mode_lr0_i(cfg_rw_hsch1_lr_mode__track_mode_lr1),
      .sc_track_mode_lr1_i(cfg_rw_hsch1_lr_mode__track_mode_lr2),
      .sc_track_mode_lr2_i(cfg_rw_hsch1_lr_mode__track_mode_lr3),
      .sc_track_mode_lr3_i(cfg_rw_hsch1_lr_mode__track_mode_lr4),
      .sc_track_mode_lr4_i(cfg_rw_hsch1_lr_mode__track_mode_lr5),
      .sc_track_mode_lr5_i(cfg_rw_hsch1_lr_mode__track_mode_lr6),
      .sc_train_channel_lr0_i(cfg_rw_hsch1_train_lr_4_1__train_channel_lr1),
      .sc_train_channel_lr1_i(cfg_rw_hsch1_train_lr_4_1__train_channel_lr2),
      .sc_train_channel_lr2_i(cfg_rw_hsch1_train_lr_4_1__train_channel_lr3),
      .sc_train_channel_lr3_i(cfg_rw_hsch1_train_lr_4_1__train_channel_lr4),
      .sc_train_channel_lr4_i(cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr5),
      .sc_train_channel_lr5_i(cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr6),
      .sc_phase_set_lr0_i(cfg_rw_hsch1_phase_lr1__phase_set_lr1),
      .sc_phase_set_lr1_i(cfg_rw_hsch1_phase_lr2__phase_set_lr2),
      .sc_phase_set_lr2_i(cfg_rw_hsch1_phase_lr3__phase_set_lr3),
      .sc_phase_set_lr3_i(cfg_rw_hsch1_phase_lr4__phase_set_lr4),
      .sc_phase_set_lr4_i(cfg_rw_hsch1_phase_lr5__phase_set_lr5),
      .sc_phase_set_lr5_i(cfg_rw_hsch1_phase_lr6__phase_set_lr6),
      .sc_phase_get_lr0_o(cfg_ro_hsch1_lr1__phase_get_lr),
      .sc_phase_get_lr1_o(cfg_ro_hsch1_lr2__phase_get_lr),
      .sc_phase_get_lr2_o(cfg_ro_hsch1_lr3__phase_get_lr),
      .sc_phase_get_lr3_o(cfg_ro_hsch1_lr4__phase_get_lr),
      .sc_phase_get_lr4_o(cfg_ro_hsch1_lr5__phase_get_lr),
      .sc_phase_get_lr5_o(cfg_ro_hsch1_lr6__phase_get_lr),
      .sc_channel_locked_o({cfg_ro_hsch1_lock_gwt_24_17__lock, cfg_ro_hsch1_lock_16_1__lock}),
      .sc_uplink_scrambler_bypass_i(cfg_rw_hsch1_cfg__uplink_scrambler_bypass),
      .sc_uplink_scrambler_reset_i(uplink_scrambler_rst[0]),
      .sc_uplink_fec_bypass_i(cfg_rw_hsch1_cfg__uplink_fec_bypass),
      .sc_uplink_interleaver_bypass_i(cfg_rw_hsch1_cfg__uplink_interleaver_bypass),
      .sc_uplink_test_pattern_i(cfg_rw_hsch1_cfg__uplink_test_pattern),
      .sc_uplink_constant_test_pattern_i({
        cfg_rw_hsch1_uplink_pattern_hi__constant_test_pattern,
        cfg_rw_hsch1_uplink_pattern_lo__constant_test_pattern
      }),
      .sc_gwt_psi_enable_i(cfg_rw_hsch1_gwt_cfg__gwt_psi_en),
      .sc_dll_lock_threshold_i(cfg_rw_hsch1_gwt_cfg__dll_lock_threshold),
      .sc_dll_confirm_count_select_i(cfg_rw_hsch1_gwt_cfg__dll_confirm_count_select),
      .sc_startup_enable_i(cfg_rw_hsch1_gwt_cfg__gwt_startup_enable),
      .sc_gwt_dll_locked_o(cfg_ro_hsch1_lock_gwt_24_17__lock_gwt),
      .sc_prbs_cnt_i(cfg_rw_hsch1_prbs_cfg__prbs_cnt),
      .sc_prbs_mode_i(cfg_rw_hsch1_prbs_cfg__prbs_mode),
      .sc_prbs_on_i(cfg_rw_hsch1_prbs_cfg__prbs_on),
      .sc_prbs_error_lr0_o(cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr1),
      .sc_prbs_error_lr1_o(cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr2),
      .sc_prbs_error_lr2_o(cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr3),
      .sc_prbs_error_lr3_o(cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr4),
      .sc_prbs_error_lr4_o(cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr5),
      .sc_prbs_error_lr5_o(cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr6),
      .sc_prbs_valid_o({
        cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17,
        cfg_ro_hsch1_prbs_valid_16_1__prbs_valid_ch16_ch1
      })
  );

  hi_speed_ch hi_speed_ch1 (
      .clk_40fsm_i(clk40fsm_i),
      .clk_40_i(clk40_i),
      .clk_80_i(clk80_i),
      .clk_160_i(clk160_i),
      .clk_320_i(clk320_i),
      .rst_i(rst_d[0]),
      .data_i(sbb_tx_data[1]),
      .data_o(data_o[1]),
      .data_bar_o(data_o_n[1]),
      .sc_watchdog_enable_i(cfg_rw_hsch2_start_cfg__watchdog_en),
      .sc_timeout_manager_enable_i(cfg_rw_hsch2_start_cfg__timeout_en),
      .sc_timeout_count_dll_gwt_psi_i(cfg_rw_hsch2_start_cfg__timeout_cnt_lock_gwt),
      .sc_timeout_count_dll_data_agg_i(cfg_rw_hsch2_start_cfg__timeout_cnt_lock_dagg),
      .sc_timeout_count_gwt_psi_o(cfg_ro_hsch2_start_status__timeout_count_gwt_psi),
      .sc_timeout_count_data_agg_o(cfg_ro_hsch2_start_status__timeout_count_data_agg),
      .sc_data_gating_enable_i(cfg_rw_hsch2_cfg__data_gating_en),
      .sc_enable_re_init_i(cfg_rw_hsch2_cfg__re_init_en),
      .sc_enable_channel_i({
        cfg_rw_hsch2_train_lr_6_5_en_24_17__enable_channel, cfg_rw_hsch2_en_16_1__enable_channel
      }),
      .sc_track_mode_lr0_i(cfg_rw_hsch2_lr_mode__track_mode_lr1),
      .sc_track_mode_lr1_i(cfg_rw_hsch2_lr_mode__track_mode_lr2),
      .sc_track_mode_lr2_i(cfg_rw_hsch2_lr_mode__track_mode_lr3),
      .sc_track_mode_lr3_i(cfg_rw_hsch2_lr_mode__track_mode_lr4),
      .sc_track_mode_lr4_i(cfg_rw_hsch2_lr_mode__track_mode_lr5),
      .sc_track_mode_lr5_i(cfg_rw_hsch2_lr_mode__track_mode_lr6),
      .sc_train_channel_lr0_i(cfg_rw_hsch2_train_lr_4_1__train_channel_lr1),
      .sc_train_channel_lr1_i(cfg_rw_hsch2_train_lr_4_1__train_channel_lr2),
      .sc_train_channel_lr2_i(cfg_rw_hsch2_train_lr_4_1__train_channel_lr3),
      .sc_train_channel_lr3_i(cfg_rw_hsch2_train_lr_4_1__train_channel_lr4),
      .sc_train_channel_lr4_i(cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr5),
      .sc_train_channel_lr5_i(cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr6),
      .sc_phase_set_lr0_i(cfg_rw_hsch2_phase_lr1__phase_set_lr1),
      .sc_phase_set_lr1_i(cfg_rw_hsch2_phase_lr2__phase_set_lr2),
      .sc_phase_set_lr2_i(cfg_rw_hsch2_phase_lr3__phase_set_lr3),
      .sc_phase_set_lr3_i(cfg_rw_hsch2_phase_lr4__phase_set_lr4),
      .sc_phase_set_lr4_i(cfg_rw_hsch2_phase_lr5__phase_set_lr5),
      .sc_phase_set_lr5_i(cfg_rw_hsch2_phase_lr6__phase_set_lr6),
      .sc_phase_get_lr0_o(cfg_ro_hsch2_lr1__phase_get_lr),
      .sc_phase_get_lr1_o(cfg_ro_hsch2_lr2__phase_get_lr),
      .sc_phase_get_lr2_o(cfg_ro_hsch2_lr3__phase_get_lr),
      .sc_phase_get_lr3_o(cfg_ro_hsch2_lr4__phase_get_lr),
      .sc_phase_get_lr4_o(cfg_ro_hsch2_lr5__phase_get_lr),
      .sc_phase_get_lr5_o(cfg_ro_hsch2_lr6__phase_get_lr),
      .sc_channel_locked_o({cfg_ro_hsch2_lock_gwt_24_17__lock, cfg_ro_hsch2_lock_16_1__lock}),
      .sc_uplink_scrambler_bypass_i(cfg_rw_hsch2_cfg__uplink_scrambler_bypass),
      .sc_uplink_scrambler_reset_i(uplink_scrambler_rst[1]),
      .sc_uplink_fec_bypass_i(cfg_rw_hsch2_cfg__uplink_fec_bypass),
      .sc_uplink_interleaver_bypass_i(cfg_rw_hsch2_cfg__uplink_interleaver_bypass),
      .sc_uplink_test_pattern_i(cfg_rw_hsch2_cfg__uplink_test_pattern),
      .sc_uplink_constant_test_pattern_i({
        cfg_rw_hsch2_uplink_pattern_hi__constant_test_pattern,
        cfg_rw_hsch2_uplink_pattern_lo__constant_test_pattern
      }),
      .sc_gwt_psi_enable_i(cfg_rw_hsch2_gwt_cfg__gwt_psi_en),
      .sc_dll_lock_threshold_i(cfg_rw_hsch2_gwt_cfg__dll_lock_threshold),
      .sc_dll_confirm_count_select_i(cfg_rw_hsch2_gwt_cfg__dll_confirm_count_select),
      .sc_startup_enable_i(cfg_rw_hsch2_gwt_cfg__gwt_startup_enable),
      .sc_gwt_dll_locked_o(cfg_ro_hsch2_lock_gwt_24_17__lock_gwt),
      .sc_prbs_cnt_i(cfg_rw_hsch2_prbs_cfg__prbs_cnt),
      .sc_prbs_mode_i(cfg_rw_hsch2_prbs_cfg__prbs_mode),
      .sc_prbs_on_i(cfg_rw_hsch2_prbs_cfg__prbs_on),
      .sc_prbs_error_lr0_o(cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr1),
      .sc_prbs_error_lr1_o(cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr2),
      .sc_prbs_error_lr2_o(cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr3),
      .sc_prbs_error_lr3_o(cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr4),
      .sc_prbs_error_lr4_o(cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr5),
      .sc_prbs_error_lr5_o(cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr6),
      .sc_prbs_valid_o({
        cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17,
        cfg_ro_hsch2_prbs_valid_16_1__prbs_valid_ch16_ch1
      })
  );

  hi_speed_ch hi_speed_ch2 (
      .clk_40fsm_i(clk40fsm_i),
      .clk_40_i(clk40_i),
      .clk_80_i(clk80_i),
      .clk_160_i(clk160_i),
      .clk_320_i(clk320_i),
      .rst_i(rst_d[0]),
      .data_i(sbb_tx_data[2]),
      .data_o(data_o[2]),
      .data_bar_o(data_o_n[2]),
      .sc_watchdog_enable_i(cfg_rw_hsch3_start_cfg__watchdog_en),
      .sc_timeout_manager_enable_i(cfg_rw_hsch3_start_cfg__timeout_en),
      .sc_timeout_count_dll_gwt_psi_i(cfg_rw_hsch3_start_cfg__timeout_cnt_lock_gwt),
      .sc_timeout_count_dll_data_agg_i(cfg_rw_hsch3_start_cfg__timeout_cnt_lock_dagg),
      .sc_timeout_count_gwt_psi_o(cfg_ro_hsch3_start_status__timeout_count_gwt_psi),
      .sc_timeout_count_data_agg_o(cfg_ro_hsch3_start_status__timeout_count_data_agg),
      .sc_data_gating_enable_i(cfg_rw_hsch3_cfg__data_gating_en),
      .sc_enable_re_init_i(cfg_rw_hsch3_cfg__re_init_en),
      .sc_enable_channel_i({
        cfg_rw_hsch3_train_lr_6_5_en_24_17__enable_channel, cfg_rw_hsch3_en_16_1__enable_channel
      }),
      .sc_track_mode_lr0_i(cfg_rw_hsch3_lr_mode__track_mode_lr1),
      .sc_track_mode_lr1_i(cfg_rw_hsch3_lr_mode__track_mode_lr2),
      .sc_track_mode_lr2_i(cfg_rw_hsch3_lr_mode__track_mode_lr3),
      .sc_track_mode_lr3_i(cfg_rw_hsch3_lr_mode__track_mode_lr4),
      .sc_track_mode_lr4_i(cfg_rw_hsch3_lr_mode__track_mode_lr5),
      .sc_track_mode_lr5_i(cfg_rw_hsch3_lr_mode__track_mode_lr6),
      .sc_train_channel_lr0_i(cfg_rw_hsch3_train_lr_4_1__train_channel_lr1),
      .sc_train_channel_lr1_i(cfg_rw_hsch3_train_lr_4_1__train_channel_lr2),
      .sc_train_channel_lr2_i(cfg_rw_hsch3_train_lr_4_1__train_channel_lr3),
      .sc_train_channel_lr3_i(cfg_rw_hsch3_train_lr_4_1__train_channel_lr4),
      .sc_train_channel_lr4_i(cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr5),
      .sc_train_channel_lr5_i(cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr6),
      .sc_phase_set_lr0_i(cfg_rw_hsch3_phase_lr1__phase_set_lr1),
      .sc_phase_set_lr1_i(cfg_rw_hsch3_phase_lr2__phase_set_lr2),
      .sc_phase_set_lr2_i(cfg_rw_hsch3_phase_lr3__phase_set_lr3),
      .sc_phase_set_lr3_i(cfg_rw_hsch3_phase_lr4__phase_set_lr4),
      .sc_phase_set_lr4_i(cfg_rw_hsch3_phase_lr5__phase_set_lr5),
      .sc_phase_set_lr5_i(cfg_rw_hsch3_phase_lr6__phase_set_lr6),
      .sc_phase_get_lr0_o(cfg_ro_hsch3_lr1__phase_get_lr),
      .sc_phase_get_lr1_o(cfg_ro_hsch3_lr2__phase_get_lr),
      .sc_phase_get_lr2_o(cfg_ro_hsch3_lr3__phase_get_lr),
      .sc_phase_get_lr3_o(cfg_ro_hsch3_lr4__phase_get_lr),
      .sc_phase_get_lr4_o(cfg_ro_hsch3_lr5__phase_get_lr),
      .sc_phase_get_lr5_o(cfg_ro_hsch3_lr6__phase_get_lr),
      .sc_channel_locked_o({cfg_ro_hsch3_lock_gwt_24_17__lock, cfg_ro_hsch3_lock_16_1__lock}),
      .sc_uplink_scrambler_bypass_i(cfg_rw_hsch3_cfg__uplink_scrambler_bypass),
      .sc_uplink_scrambler_reset_i(uplink_scrambler_rst[2]),
      .sc_uplink_fec_bypass_i(cfg_rw_hsch3_cfg__uplink_fec_bypass),
      .sc_uplink_interleaver_bypass_i(cfg_rw_hsch3_cfg__uplink_interleaver_bypass),
      .sc_uplink_test_pattern_i(cfg_rw_hsch3_cfg__uplink_test_pattern),
      .sc_uplink_constant_test_pattern_i({
        cfg_rw_hsch3_uplink_pattern_hi__constant_test_pattern,
        cfg_rw_hsch3_uplink_pattern_lo__constant_test_pattern
      }),
      .sc_gwt_psi_enable_i(cfg_rw_hsch3_gwt_cfg__gwt_psi_en),
      .sc_dll_lock_threshold_i(cfg_rw_hsch3_gwt_cfg__dll_lock_threshold),
      .sc_dll_confirm_count_select_i(cfg_rw_hsch3_gwt_cfg__dll_confirm_count_select),
      .sc_startup_enable_i(cfg_rw_hsch3_gwt_cfg__gwt_startup_enable),
      .sc_gwt_dll_locked_o(cfg_ro_hsch3_lock_gwt_24_17__lock_gwt),
      .sc_prbs_cnt_i(cfg_rw_hsch3_prbs_cfg__prbs_cnt),
      .sc_prbs_mode_i(cfg_rw_hsch3_prbs_cfg__prbs_mode),
      .sc_prbs_on_i(cfg_rw_hsch3_prbs_cfg__prbs_on),
      .sc_prbs_error_lr0_o(cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr1),
      .sc_prbs_error_lr1_o(cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr2),
      .sc_prbs_error_lr2_o(cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr3),
      .sc_prbs_error_lr3_o(cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr4),
      .sc_prbs_error_lr4_o(cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr5),
      .sc_prbs_error_lr5_o(cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr6),
      .sc_prbs_valid_o({
        cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17,
        cfg_ro_hsch3_prbs_valid_16_1__prbs_valid_ch16_ch1
      })
  );

endmodule
