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
**  2023/08/07 Piotr Dorosz    : Created                                       *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps

module lec (
    output wire [2:0] HSDATATOP_p_o,
    output wire [2:0] HSDATATOP_n_o,
    input wire PMWR_p_i,
    input wire PMWR_n_i,
    output wire PMRD_p_o,
    output wire PMRD_n_o,
    input wire GCLK_p_i,
    input wire GCLK_n_i,
    input wire GRSTB_p_i,
    input wire GRSTB_n_i,
    input wire SYNC_p_i,
    input wire SYNC_n_i,
    input wire SCWR_p_i,
    input wire SCWR_n_i,
    output wire SCRD_p_o,
    output wire SCRD_n_o,
    output wire [2:0] HSDATABOT_p_o,
    output wire [2:0] HSDATABOT_n_o,

    // top mosaix connections
    output wire [ 4:0] t_sbb_addr_p_o,     // static address, all tie-lows
    output wire [ 4:0] t_sbb_addr_n_o,     // static address, all tie-lows
    output wire        t_sbb_clk_p_o,      // 160 MHz clock, differential
    output wire        t_sbb_clk_n_o,      // 160 MHz clock, differential
    output wire        t_sbb_rst_bar_p_o,  // quasi-static, reset bar
    output wire        t_sbb_rst_bar_n_o,  // quasi-static, reset bar
    output wire        t_sbb_sync_p_o,     // very slow clock (>1us), async
    output wire        t_sbb_sync_n_o,     // very slow clock (>1us), async
    output wire        t_sbb_scclk_p_o,    // slow control clock, 2.5 MHz
    output wire        t_sbb_scclk_n_o,    // slow control clock, 2.5 MHz
    output wire        t_sbb_scwr_p_o,     // slow control write, 2.5 Mbps
    output wire        t_sbb_scwr_n_o,     // slow control write, 2.5 Mbps
    input  wire        t_sbb_scrd_p_i,     // slow control write
    input  wire        t_sbb_scrd_n_i,     // slow control write
    input  wire [71:0] t_sbb_tx_data_p_i,  // 72 160Mbps link
    input  wire [71:0] t_sbb_tx_data_n_i,  // 72 160Mbps link
    output wire [ 4:0] t_sbb_pmaddr_p_o,   // static address, all tie-lows
    output wire [ 4:0] t_sbb_pmaddr_n_o,   // static address, all tie-lows
    output wire        t_sbb_pmclk_p_o,    // 2.5 MHz clock
    output wire        t_sbb_pmclk_n_o,    // 2.5 MHz clock
    output wire        t_sbb_pmrstb_p_o,   // quasi-static, reset bar
    output wire        t_sbb_pmrstb_n_o,   // quasi-static, reset bar
    output wire        t_sbb_pmwr_p_o,     // slow control write, 2.5 Mbps
    output wire        t_sbb_pmwr_n_o,     // slow control write, 2.5 Mbps
    input  wire        t_sbb_pmrd_p_i,     // slow control read, 2.5 Mbps
    input  wire        t_sbb_pmrd_n_i,     // slow control read, 2.5 Mbps

    // bottom mosaix connections
    output wire [ 4:0] b_sbb_addr_p_o,     // static address, all tie-lows
    output wire [ 4:0] b_sbb_addr_n_o,     // static address, all tie-lows
    output wire        b_sbb_clk_p_o,      // 160 MHz clock, differential
    output wire        b_sbb_clk_n_o,      // 160 MHz clock, differential
    output wire        b_sbb_rst_bar_p_o,  // quasi-static, reset bar
    output wire        b_sbb_rst_bar_n_o,  // quasi-static, reset bar
    output wire        b_sbb_sync_p_o,     // very slow clock (>1us), async
    output wire        b_sbb_sync_n_o,     // very slow clock (>1us), async
    output wire        b_sbb_scclk_p_o,    // slow control clock, 2.5 MHz
    output wire        b_sbb_scclk_n_o,    // slow control clock, 2.5 MHz
    output wire        b_sbb_scwr_p_o,     // slow control write, 2.5 Mbps
    output wire        b_sbb_scwr_n_o,     // slow control write, 2.5 Mbps
    input  wire        b_sbb_scrd_p_i,     // slow control write
    input  wire        b_sbb_scrd_n_i,     // slow control write
    input  wire [71:0] b_sbb_tx_data_p_i,  // 72 160Mbps link
    input  wire [71:0] b_sbb_tx_data_n_i,  // 72 160Mbps link
    output wire [ 4:0] b_sbb_pmaddr_p_o,   // static address, all tie-lows
    output wire [ 4:0] b_sbb_pmaddr_n_o,   // static address, all tie-lows
    output wire        b_sbb_pmclk_p_o,    // 2.5 MHz clock
    output wire        b_sbb_pmclk_n_o,    // 2.5 MHz clock
    output wire        b_sbb_pmrstb_p_o,   // quasi-static, reset bar
    output wire        b_sbb_pmrstb_n_o,   // quasi-static, reset bar
    output wire        b_sbb_pmwr_p_o,     // slow control write, 2.5 Mbps
    output wire        b_sbb_pmwr_n_o,     // slow control write, 2.5 Mbps
    input  wire        b_sbb_pmrd_p_i,     // slow control read, 2.5 Mbps
    input  wire        b_sbb_pmrd_n_i      // slow control read, 2.5 Mbps
);

  // DIFF_TO_SINGLE_END
  wire PMWR;
  wire GCLK;
  wire GRSTB;
  wire SYNC;
  wire SCWR;
  wire t_sbb_scrd;
  wire t_sbb_pmrd;
  wire [23:0] t_sbb_tx_data[3];
  wire b_sbb_scrd;
  wire b_sbb_pmrd;
  wire [23:0] b_sbb_tx_data[3];

  assign PMWR = PMWR_p_i;  // to be replaced by proper buffer
  assign GCLK = GCLK_p_i;  // to be replaced by proper buffer
  assign GRSTB = GRSTB_p_i;  // to be replaced by proper buffer
  assign SYNC = SYNC_p_i;  // to be replaced by proper buffer
  assign SCWR = SCWR_p_i;  // to be replaced by proper buffer

  assign t_sbb_scrd = t_sbb_scrd_p_i;  // to be replaced by proper buffer
  assign t_sbb_pmrd = t_sbb_pmrd_p_i;  // to be replaced by proper buffer
  assign t_sbb_tx_data[2] = t_sbb_tx_data_p_i[71:48];  // to be replaced by proper buffer
  assign t_sbb_tx_data[1] = t_sbb_tx_data_p_i[47:24];  // to be replaced by proper buffer
  assign t_sbb_tx_data[0] = t_sbb_tx_data_p_i[23:0];  // to be replaced by proper buffer
  assign b_sbb_scrd = b_sbb_scrd_p_i;  // to be replaced by proper buffer
  assign b_sbb_pmrd = b_sbb_pmrd_p_i;  // to be replaced by proper buffer
  assign b_sbb_tx_data[2] = b_sbb_tx_data_p_i[71:48];  // to be replaced by proper buffer
  assign b_sbb_tx_data[1] = b_sbb_tx_data_p_i[47:24];  // to be replaced by proper buffer
  assign b_sbb_tx_data[0] = b_sbb_tx_data_p_i[23:0];  // to be replaced by proper buffer

  // SINGLE_END_TO_DIFF
  wire PMRD;
  wire SCRD;
  wire [4:0] t_sbb_addr;
  wire t_sbb_clk;
  wire t_sbb_rst_bar;
  wire t_sbb_sync;
  wire t_sbb_scclk;
  wire t_sbb_scwr;
  wire [4:0] t_sbb_pmaddr;
  wire t_sbb_pmclk;
  wire t_sbb_pmrstb;
  wire t_sbb_pmwr;
  wire [4:0] b_sbb_addr;
  wire b_sbb_clk;
  wire b_sbb_rst_bar;
  wire b_sbb_sync;
  wire b_sbb_scclk;
  wire b_sbb_scwr;
  wire [4:0] b_sbb_pmaddr;
  wire b_sbb_pmclk;
  wire b_sbb_pmrstb;
  wire b_sbb_pmwr;

  assign PMRD_p_o = PMRD;  // to be replaced by proper buffer
  assign SCRD_p_o = SCRD;  // to be replaced by proper buffer
  assign t_sbb_addr_p_o = t_sbb_addr;  // to be replaced by proper buffer
  assign t_sbb_clk_p_o = t_sbb_clk;  // to be replaced by proper buffer
  assign t_sbb_rst_bar_p_o = GRSTB;  // to be replaced by proper buffer
  assign t_sbb_sync_p_o = t_sbb_sync;  // to be replaced by proper buffer
  assign t_sbb_scclk_p_o = t_sbb_scclk;  // to be replaced by proper buffer
  assign t_sbb_scwr_p_o = t_sbb_scwr;  // to be replaced by proper buffer
  assign t_sbb_pmaddr_p_o = t_sbb_pmaddr;  // to be replaced by proper buffer
  assign t_sbb_pmclk_p_o = t_sbb_pmclk;  // to be replaced by proper buffer
  assign t_sbb_pmrstb_p_o = GRSTB;  // to be replaced by proper buffer
  assign t_sbb_pmwr_p_o = t_sbb_pmwr;  // to be replaced by proper buffer
  assign b_sbb_addr_p_o = b_sbb_addr;  // to be replaced by proper buffer
  assign b_sbb_clk_p_o = b_sbb_clk;  // to be replaced by proper buffer
  assign b_sbb_rst_bar_p_o = GRSTB;  // to be replaced by proper buffer
  assign b_sbb_sync_p_o = b_sbb_sync;  // to be replaced by proper buffer
  assign b_sbb_scclk_p_o = b_sbb_scclk;  // to be replaced by proper buffer
  assign b_sbb_scwr_p_o = b_sbb_scwr;  // to be replaced by proper buffer
  assign b_sbb_pmaddr_p_o = b_sbb_pmaddr;  // to be replaced by proper buffer
  assign b_sbb_pmclk_p_o = b_sbb_pmclk;  // to be replaced by proper buffer
  assign b_sbb_pmrstb_p_o = GRSTB;  // to be replaced by proper buffer
  assign b_sbb_pmwr_p_o = b_sbb_pmwr;  // to be replaced by proper buffer

  wire TOP_CLK;
  wire TOP_RSTB;
  wire t_rst;
  wire TOP_SYNC;
  wire TOP_PMWR;
  wire TOP_SCWR;
  wire TOP_PMRD;
  wire TOP_SCRD;
  wire BOT_CLK;
  wire BOT_RSTB;
  wire b_rst;
  wire BOT_SYNC;
  wire BOT_PMWR;
  wire BOT_SCWR;
  wire BOT_PMRD;
  wire BOT_SCRD;

  assign TOP_CLK = GCLK;
  assign TOP_RSTB = GRSTB;
  assign TOP_SYNC = SYNC;
  assign TOP_PMWR = PMWR;
  assign TOP_SCWR = SCWR;
  assign BOT_CLK = GCLK;
  assign BOT_RSTB = GRSTB;
  assign BOT_SYNC = SYNC;
  assign BOT_PMWR = PMWR;
  assign BOT_SCWR = SCWR;

  assign PMRD = TOP_PMRD || BOT_PMRD;
  assign SCRD = TOP_SCRD || BOT_SCRD;

  // CONFIGURATION REGISTERS
  wire [2:0] t_sc_watchdog_en;
  wire [4:0] t_sc_wdg_cnt[3];
  wire [2:0] t_sc_timeout_en;
  wire [4:0] t_sc_timeout_count_dll_gwt_psi_set[3];
  wire [4:0] t_sc_timeout_count_dll_gwt_psi_get[3];
  wire [7:0] t_sc_timeout_count_dll_data_agg_set[3];
  wire [7:0] t_sc_timeout_count_dll_data_agg_get[3];
  wire [2:0] t_sc_data_gating_en;
  wire [2:0] t_sc_re_init_en;
  wire [23:0] t_sc_enable_channel[3];
  wire [1:0] t_sc_track_mode_lr0[3];
  wire [1:0] t_sc_track_mode_lr1[3];
  wire [1:0] t_sc_track_mode_lr2[3];
  wire [1:0] t_sc_track_mode_lr3[3];
  wire [1:0] t_sc_track_mode_lr4[3];
  wire [1:0] t_sc_track_mode_lr5[3];
  wire [3:0] t_sc_train_channel_lr0[3];
  wire [3:0] t_sc_train_channel_lr1[3];
  wire [3:0] t_sc_train_channel_lr2[3];
  wire [3:0] t_sc_train_channel_lr3[3];
  wire [3:0] t_sc_train_channel_lr4[3];
  wire [3:0] t_sc_train_channel_lr5[3];
  wire [15:0] t_sc_phase_set_lr0[3];
  wire [15:0] t_sc_phase_set_lr1[3];
  wire [15:0] t_sc_phase_set_lr2[3];
  wire [15:0] t_sc_phase_set_lr3[3];
  wire [15:0] t_sc_phase_set_lr4[3];
  wire [15:0] t_sc_phase_set_lr5[3];
  wire [15:0] t_sc_phase_get_lr0[3];
  wire [15:0] t_sc_phase_get_lr1[3];
  wire [15:0] t_sc_phase_get_lr2[3];
  wire [15:0] t_sc_phase_get_lr3[3];
  wire [15:0] t_sc_phase_get_lr4[3];
  wire [15:0] t_sc_phase_get_lr5[3];
  wire [23:0] t_sc_channel_locked[3];
  wire [2:0] t_sc_uplink_scrambler_bypass;
  wire [2:0] t_sc_uplink_scrambler_rst;
  wire [2:0] t_uplink_scrambler_rst;
  wire [2:0] t_sc_uplink_fec_bypass;
  wire [2:0] t_sc_uplink_interleaver_bypass;
  wire [3:0] t_sc_uplink_test_pattern[3];
  wire [31:0] t_sc_uplink_constant_test_pattern[3];
  wire [2:0] t_sc_gwt_psi_en;
  wire [5:0] t_sc_dll_lock_threshold[3];
  wire [1:0] t_sc_dll_confirm_count_select[3];
  wire [2:0] t_sc_gwt_startup_enable;
  wire [2:0] t_sc_gwt_dll_locked;
  wire [3:0] t_sc_prbs_cnt_lr0[3];
  wire [3:0] t_sc_prbs_cnt_lr1[3];
  wire [3:0] t_sc_prbs_cnt_lr2[3];
  wire [3:0] t_sc_prbs_cnt_lr3[3];
  wire [3:0] t_sc_prbs_cnt_lr4[3];
  wire [3:0] t_sc_prbs_cnt_lr5[3];
  wire [5:0] t_sc_prbs_mode[3];
  wire [23:0] t_sc_prbs_on[3];
  wire [3:0] t_sc_prbs_error_lr0[3];
  wire [3:0] t_sc_prbs_error_lr1[3];
  wire [3:0] t_sc_prbs_error_lr2[3];
  wire [3:0] t_sc_prbs_error_lr3[3];
  wire [3:0] t_sc_prbs_error_lr4[3];
  wire [3:0] t_sc_prbs_error_lr5[3];
  wire [23:0] t_sc_prbs_valid[3];
  wire [2:0] b_sc_watchdog_en;
  wire [4:0] b_sc_wdg_cnt[3];
  wire [2:0] b_sc_timeout_en;
  wire [4:0] b_sc_timeout_count_dll_gwt_psi_set[3];
  wire [4:0] b_sc_timeout_count_dll_gwt_psi_get[3];
  wire [7:0] b_sc_timeout_count_dll_data_agg_set[3];
  wire [7:0] b_sc_timeout_count_dll_data_agg_get[3];
  wire [2:0] b_sc_data_gating_en;
  wire [2:0] b_sc_re_init_en;
  wire [23:0] b_sc_enable_channel[3];
  wire [1:0] b_sc_track_mode_lr0[3];
  wire [1:0] b_sc_track_mode_lr1[3];
  wire [1:0] b_sc_track_mode_lr2[3];
  wire [1:0] b_sc_track_mode_lr3[3];
  wire [1:0] b_sc_track_mode_lr4[3];
  wire [1:0] b_sc_track_mode_lr5[3];
  wire [3:0] b_sc_train_channel_lr0[3];
  wire [3:0] b_sc_train_channel_lr1[3];
  wire [3:0] b_sc_train_channel_lr2[3];
  wire [3:0] b_sc_train_channel_lr3[3];
  wire [3:0] b_sc_train_channel_lr4[3];
  wire [3:0] b_sc_train_channel_lr5[3];
  wire [15:0] b_sc_phase_set_lr0[3];
  wire [15:0] b_sc_phase_set_lr1[3];
  wire [15:0] b_sc_phase_set_lr2[3];
  wire [15:0] b_sc_phase_set_lr3[3];
  wire [15:0] b_sc_phase_set_lr4[3];
  wire [15:0] b_sc_phase_set_lr5[3];
  wire [15:0] b_sc_phase_get_lr0[3];
  wire [15:0] b_sc_phase_get_lr1[3];
  wire [15:0] b_sc_phase_get_lr2[3];
  wire [15:0] b_sc_phase_get_lr3[3];
  wire [15:0] b_sc_phase_get_lr4[3];
  wire [15:0] b_sc_phase_get_lr5[3];
  wire [23:0] b_sc_channel_locked[3];
  wire [2:0] b_sc_uplink_scrambler_bypass;
  wire [2:0] b_sc_uplink_scrambler_rst;
  wire [2:0] b_uplink_scrambler_rst;
  wire [2:0] b_sc_uplink_fec_bypass;
  wire [2:0] b_sc_uplink_interleaver_bypass;
  wire [3:0] b_sc_uplink_test_pattern[3];
  wire [31:0] b_sc_uplink_constant_test_pattern[3];
  wire [2:0] b_sc_gwt_psi_en;
  wire [5:0] b_sc_dll_lock_threshold[3];
  wire [1:0] b_sc_dll_confirm_count_select[3];
  wire [2:0] b_sc_gwt_startup_enable;
  wire [2:0] b_sc_gwt_dll_locked;
  wire [3:0] b_sc_prbs_cnt_lr0[3];
  wire [3:0] b_sc_prbs_cnt_lr1[3];
  wire [3:0] b_sc_prbs_cnt_lr2[3];
  wire [3:0] b_sc_prbs_cnt_lr3[3];
  wire [3:0] b_sc_prbs_cnt_lr4[3];
  wire [3:0] b_sc_prbs_cnt_lr5[3];
  wire [5:0] b_sc_prbs_mode[3];
  wire [23:0] b_sc_prbs_on[3];
  wire [3:0] b_sc_prbs_error_lr0[3];
  wire [3:0] b_sc_prbs_error_lr1[3];
  wire [3:0] b_sc_prbs_error_lr2[3];
  wire [3:0] b_sc_prbs_error_lr3[3];
  wire [3:0] b_sc_prbs_error_lr4[3];
  wire [3:0] b_sc_prbs_error_lr5[3];
  wire [23:0] b_sc_prbs_valid[3];

  assign t_sc_watchdog_en = 3'b111;
  assign t_sc_timeout_en = 3'b111;
  assign t_sc_timeout_count_dll_gwt_psi_set = {3{5'b1_1110}};
  assign t_sc_timeout_count_dll_data_agg_set = {3{8'b1111_1110}};
  assign t_sc_data_gating_en = 3'b111;
  assign t_sc_re_init_en = 3'b111;
  assign t_sc_enable_channel = {3{24'hFF_FFFF}};
  assign t_sc_track_mode_lr0 = {3{2'b01}};
  assign t_sc_track_mode_lr1 = {3{2'b01}};
  assign t_sc_track_mode_lr2 = {3{2'b01}};
  assign t_sc_track_mode_lr3 = {3{2'b01}};
  assign t_sc_track_mode_lr4 = {3{2'b01}};
  assign t_sc_track_mode_lr5 = {3{2'b01}};
  assign t_sc_train_channel_lr0 = {3{4'b0000}};
  assign t_sc_train_channel_lr1 = {3{4'b0000}};
  assign t_sc_train_channel_lr2 = {3{4'b0000}};
  assign t_sc_train_channel_lr3 = {3{4'b0000}};
  assign t_sc_train_channel_lr4 = {3{4'b0000}};
  assign t_sc_train_channel_lr5 = {3{4'b0000}};
  assign t_sc_phase_set_lr0 = {3{16'b0010_0010_0010_0010}};
  assign t_sc_phase_set_lr1 = {3{16'b0010_0010_0010_0010}};
  assign t_sc_phase_set_lr2 = {3{16'b0010_0010_0010_0010}};
  assign t_sc_phase_set_lr3 = {3{16'b0010_0010_0010_0010}};
  assign t_sc_phase_set_lr4 = {3{16'b0010_0010_0010_0010}};
  assign t_sc_phase_set_lr5 = {3{16'b0010_0010_0010_0010}};
  assign t_sc_uplink_scrambler_bypass = 3'b111;
  assign t_sc_uplink_scrambler_rst = 3'b000;
  assign t_uplink_scrambler_rst[0] = t_sc_uplink_scrambler_rst[0] || t_rst;
  assign t_uplink_scrambler_rst[1] = t_sc_uplink_scrambler_rst[1] || t_rst;
  assign t_uplink_scrambler_rst[2] = t_sc_uplink_scrambler_rst[2] || t_rst;
  assign t_sc_uplink_fec_bypass = 3'b111;
  assign t_sc_uplink_interleaver_bypass = 3'b111;
  assign t_sc_uplink_test_pattern = {3{4'b0000}};
  assign t_sc_uplink_constant_test_pattern = {3{32'd1}};
  assign t_sc_gwt_psi_en = 3'b111;
  assign t_sc_dll_lock_threshold = {3{6'd10}};
  assign t_sc_dll_confirm_count_select = {3{2'd1}};
  assign t_sc_gwt_startup_enable = 3'b111;
  assign t_sc_prbs_cnt_lr0 = {3{4'hF}};
  assign t_sc_prbs_cnt_lr1 = {3{4'hF}};
  assign t_sc_prbs_cnt_lr2 = {3{4'hF}};
  assign t_sc_prbs_cnt_lr3 = {3{4'hF}};
  assign t_sc_prbs_cnt_lr4 = {3{4'hF}};
  assign t_sc_prbs_cnt_lr5 = {3{4'hF}};
  assign t_sc_prbs_mode = {3{6'd0}};
  assign t_sc_prbs_on = {3{24'd0}};
  assign b_sc_watchdog_en = 3'b111;
  assign b_sc_timeout_en = 3'b111;
  assign b_sc_timeout_count_dll_gwt_psi_set = {3{5'b1_1110}};
  assign b_sc_timeout_count_dll_data_agg_set = {3{8'b1111_1110}};
  assign b_sc_data_gating_en = 3'b111;
  assign b_sc_re_init_en = 3'b111;
  assign b_sc_enable_channel = {3{24'hFF_FFFF}};
  assign b_sc_track_mode_lr0 = {3{2'b01}};
  assign b_sc_track_mode_lr1 = {3{2'b01}};
  assign b_sc_track_mode_lr2 = {3{2'b01}};
  assign b_sc_track_mode_lr3 = {3{2'b01}};
  assign b_sc_track_mode_lr4 = {3{2'b01}};
  assign b_sc_track_mode_lr5 = {3{2'b01}};
  assign b_sc_train_channel_lr0 = {3{4'b0000}};
  assign b_sc_train_channel_lr1 = {3{4'b0000}};
  assign b_sc_train_channel_lr2 = {3{4'b0000}};
  assign b_sc_train_channel_lr3 = {3{4'b0000}};
  assign b_sc_train_channel_lr4 = {3{4'b0000}};
  assign b_sc_train_channel_lr5 = {3{4'b0000}};
  assign b_sc_phase_set_lr0 = {3{16'b0010_0010_0010_0010}};
  assign b_sc_phase_set_lr1 = {3{16'b0010_0010_0010_0010}};
  assign b_sc_phase_set_lr2 = {3{16'b0010_0010_0010_0010}};
  assign b_sc_phase_set_lr3 = {3{16'b0010_0010_0010_0010}};
  assign b_sc_phase_set_lr4 = {3{16'b0010_0010_0010_0010}};
  assign b_sc_phase_set_lr5 = {3{16'b0010_0010_0010_0010}};
  assign b_sc_uplink_scrambler_bypass = 3'b111;
  assign b_sc_uplink_scrambler_rst = 3'b000;
  assign b_uplink_scrambler_rst[0] = b_sc_uplink_scrambler_rst[0] || b_rst;
  assign b_uplink_scrambler_rst[1] = b_sc_uplink_scrambler_rst[1] || b_rst;
  assign b_uplink_scrambler_rst[2] = b_sc_uplink_scrambler_rst[2] || b_rst;
  assign b_sc_uplink_fec_bypass = 3'b111;
  assign b_sc_uplink_interleaver_bypass = 3'b111;
  assign b_sc_uplink_test_pattern = {3{4'b0000}};
  assign b_sc_uplink_constant_test_pattern = {3{32'd1}};
  assign b_sc_gwt_psi_en = 3'b111;
  assign b_sc_dll_lock_threshold = {3{6'd10}};
  assign b_sc_dll_confirm_count_select = {3{2'd1}};
  assign b_sc_gwt_startup_enable = 3'b111;
  assign b_sc_prbs_cnt_lr0 = {3{4'hF}};
  assign b_sc_prbs_cnt_lr1 = {3{4'hF}};
  assign b_sc_prbs_cnt_lr2 = {3{4'hF}};
  assign b_sc_prbs_cnt_lr3 = {3{4'hF}};
  assign b_sc_prbs_cnt_lr4 = {3{4'hF}};
  assign b_sc_prbs_cnt_lr5 = {3{4'hF}};
  assign b_sc_prbs_mode = {3{6'd0}};
  assign b_sc_prbs_on[2] = 24'd0;
  assign b_sc_prbs_on[1] = 24'd0;
  assign b_sc_prbs_on[0] = {3{24'd0}};

  // CLOCK_DIVIDER
  wire t_clk_pm_sc, t_clk_sc, t_clk40fsm, t_clk40, t_clk80, t_clk160, t_clk320;
  wire b_clk_pm_sc, b_clk_sc, b_clk40fsm, b_clk40, b_clk80, b_clk160, b_clk320;

  reset_sync top_reset_sync (  //async reset sync release
      .clk_i(TOP_CLK),
      .async_reset_b_i(TOP_RSTB),
      .sync_reset_o(t_rst)
  );

  reset_sync bottom_reset_sync (  //async reset sync release
      .clk_i(BOT_CLK),
      .async_reset_b_i(BOT_RSTB),
      .sync_reset_o(b_rst)
  );

  clock_manager top_clock_manager (
      .clk_i(TOP_CLK),
      .rst_i(t_rst),
      .sbb_clk_o(t_sbb_clk),
      .clk_pm_sc_o(t_clk_pm_sc),
      .clk_sc_o(t_clk_sc),
      .clk40fsm_o(t_clk40fsm),
      .clk40_o(t_clk40),
      .clk80_o(t_clk80),
      .clk160_o(t_clk160),
      .clk320_o(t_clk320)
  );

  clock_manager bottom_clock_manager (
      .clk_i(BOT_CLK),
      .rst_i(b_rst),
      .sbb_clk_o(b_sbb_clk),
      .clk_pm_sc_o(b_clk_pm_sc),
      .clk_sc_o(b_clk_sc),
      .clk40fsm_o(b_clk40fsm),
      .clk40_o(b_clk40),
      .clk80_o(b_clk80),
      .clk160_o(b_clk160),
      .clk320_o(b_clk320)
  );

  /*
  pm_slow_control top_pm_slow_control (
      .clk_i(TOP_CLK),
      .rst_i(t_rst),
      .wr_i(TOP_PMWR),
      .rd_o(TOP_PMRD),
      .clk_o(t_sbb_pmclk),
      .wr_o(t_sbb_pmwr),
      .rd_i(t_sbb_pmrd)
  );

  slow_control top_slow_control (
      .clk_i(TOP_CLK),
      .rst_i(t_rst),
      .wr_i(TOP_SCWR),
      .rd_o(TOP_SCRD),
      .clk_o(t_sbb_scclk),
      .wr_o(t_sbb_scwr),
      .rd_i(t_sbb_scrd)
  );

  pm_slow_control bottom_pm_slow_control (
      .clk_i(BOT_CLK),
      .rst_i(b_rst),
      .wr_i(BOT_PMWR),
      .rd_o(BOT_PMRD),
      .clk_o(b_sbb_pmclk),
      .wr_o(b_sbb_pmwr),
      .rd_i(b_sbb_pmrd)
  );

  slow_control bottom_slow_control (
      .clk_i(BOT_CLK),
      .rst_i(b_rst),
      .wr_i(BOT_SCWR),
      .rd_o(BOT_SCRD),
      .clk_o(b_sbb_scclk),
      .wr_o(b_sbb_scwr),
      .rd_i(b_sbb_scrd)
  );
  */

  genvar i;
  generate
    for (i = 0; i < 3; i = i + 1) begin : g_t_hsch
      hi_speed_ch hi_speed_ch (
          .clk_40fsm_i(t_clk40fsm),
          .clk_40_i(t_clk40),
          .clk_80_i(t_clk80),
          .clk_160_i(t_clk160),
          .clk_320_i(t_clk320),
          .rst_i(t_rst),
          .data_i(t_sbb_tx_data[i]),
          .data_o(HSDATATOP_p_o[i]),
          .data_bar_o(HSDATATOP_n_o[i]),
          .sc_watchdog_enable_i(t_sc_watchdog_en[i]),
          .sc_wdg_count_o(t_sc_wdg_cnt[i]),
          .sc_timeout_manager_enable_i(t_sc_timeout_en[i]),
          .sc_timeout_count_dll_gwt_psi_i(t_sc_timeout_count_dll_gwt_psi_set[i]),
          .sc_timeout_count_dll_data_agg_i(t_sc_timeout_count_dll_data_agg_set[i]),
          .sc_timeout_count_gwt_psi_o(t_sc_timeout_count_dll_gwt_psi_get[i]),
          .sc_timeout_count_data_agg_o(t_sc_timeout_count_dll_data_agg_get[i]),
          .sc_data_gating_enable_i(t_sc_data_gating_en[i]),
          .sc_enable_re_init_i(t_sc_re_init_en[i]),
          .sc_enable_channel_i(t_sc_enable_channel[i]),
          .sc_track_mode_lr0_i(t_sc_track_mode_lr0[i]),
          .sc_track_mode_lr1_i(t_sc_track_mode_lr1[i]),
          .sc_track_mode_lr2_i(t_sc_track_mode_lr2[i]),
          .sc_track_mode_lr3_i(t_sc_track_mode_lr3[i]),
          .sc_track_mode_lr4_i(t_sc_track_mode_lr4[i]),
          .sc_track_mode_lr5_i(t_sc_track_mode_lr5[i]),
          .sc_train_channel_lr0_i(t_sc_train_channel_lr0[i]),
          .sc_train_channel_lr1_i(t_sc_train_channel_lr1[i]),
          .sc_train_channel_lr2_i(t_sc_train_channel_lr2[i]),
          .sc_train_channel_lr3_i(t_sc_train_channel_lr3[i]),
          .sc_train_channel_lr4_i(t_sc_train_channel_lr4[i]),
          .sc_train_channel_lr5_i(t_sc_train_channel_lr5[i]),
          .sc_phase_set_lr0_i(t_sc_phase_set_lr0[i]),
          .sc_phase_set_lr1_i(t_sc_phase_set_lr1[i]),
          .sc_phase_set_lr2_i(t_sc_phase_set_lr2[i]),
          .sc_phase_set_lr3_i(t_sc_phase_set_lr3[i]),
          .sc_phase_set_lr4_i(t_sc_phase_set_lr4[i]),
          .sc_phase_set_lr5_i(t_sc_phase_set_lr5[i]),
          .sc_phase_get_lr0_o(t_sc_phase_get_lr0[i]),
          .sc_phase_get_lr1_o(t_sc_phase_get_lr1[i]),
          .sc_phase_get_lr2_o(t_sc_phase_get_lr2[i]),
          .sc_phase_get_lr3_o(t_sc_phase_get_lr3[i]),
          .sc_phase_get_lr4_o(t_sc_phase_get_lr4[i]),
          .sc_phase_get_lr5_o(t_sc_phase_get_lr5[i]),
          .sc_channel_locked_o(t_sc_channel_locked[i]),
          .sc_uplink_scrambler_bypass_i(t_sc_uplink_scrambler_bypass[i]),
          .sc_uplink_scrambler_reset_i(t_uplink_scrambler_rst[i]),
          .sc_uplink_fec_bypass_i(t_sc_uplink_fec_bypass[i]),
          .sc_uplink_interleaver_bypass_i(t_sc_uplink_interleaver_bypass[i]),
          .sc_uplink_test_pattern_i(t_sc_uplink_test_pattern[i]),
          .sc_uplink_constant_test_pattern_i(t_sc_uplink_constant_test_pattern[i]),
          .sc_gwt_psi_enable_i(t_sc_gwt_psi_en[i]),
          .sc_dll_lock_threshold_i(t_sc_dll_lock_threshold[i]),
          .sc_dll_confirm_count_select_i(t_sc_dll_confirm_count_select[i]),
          .sc_startup_enable_i(t_sc_gwt_startup_enable[i]),
          .sc_gwt_dll_locked_o(t_sc_gwt_dll_locked[i]),
          .sc_prbs_cnt_lr0_i(t_sc_prbs_cnt_lr0[i]),
          .sc_prbs_cnt_lr1_i(t_sc_prbs_cnt_lr1[i]),
          .sc_prbs_cnt_lr2_i(t_sc_prbs_cnt_lr2[i]),
          .sc_prbs_cnt_lr3_i(t_sc_prbs_cnt_lr3[i]),
          .sc_prbs_cnt_lr4_i(t_sc_prbs_cnt_lr4[i]),
          .sc_prbs_cnt_lr5_i(t_sc_prbs_cnt_lr5[i]),
          .sc_prbs_mode_i(t_sc_prbs_mode[i]),
          .sc_prbs_on_i(t_sc_prbs_on[i]),
          .sc_prbs_error_lr0_o(t_sc_prbs_error_lr0[i]),
          .sc_prbs_error_lr1_o(t_sc_prbs_error_lr1[i]),
          .sc_prbs_error_lr2_o(t_sc_prbs_error_lr2[i]),
          .sc_prbs_error_lr3_o(t_sc_prbs_error_lr3[i]),
          .sc_prbs_error_lr4_o(t_sc_prbs_error_lr4[i]),
          .sc_prbs_error_lr5_o(t_sc_prbs_error_lr5[i]),
          .sc_prbs_valid_o(t_sc_prbs_valid[i])
      );
    end
  endgenerate

  generate
    for (i = 0; i < 3; i = i + 1) begin : g_b_hsch
      hi_speed_ch hi_speed_ch (
          .clk_40fsm_i(b_clk40fsm),
          .clk_40_i(b_clk40),
          .clk_80_i(b_clk80),
          .clk_160_i(b_clk160),
          .clk_320_i(b_clk320),
          .rst_i(b_rst),
          .data_i(b_sbb_tx_data[i]),
          .data_o(HSDATABOT_p_o[i]),
          .data_bar_o(HSDATABOT_n_o[i]),
          .sc_watchdog_enable_i(b_sc_watchdog_en[i]),
          .sc_wdg_count_o(b_sc_wdg_cnt[i]),
          .sc_timeout_manager_enable_i(b_sc_timeout_en[i]),
          .sc_timeout_count_dll_gwt_psi_i(b_sc_timeout_count_dll_gwt_psi_set[i]),
          .sc_timeout_count_dll_data_agg_i(b_sc_timeout_count_dll_data_agg_set[i]),
          .sc_timeout_count_gwt_psi_o(b_sc_timeout_count_dll_gwt_psi_get[i]),
          .sc_timeout_count_data_agg_o(b_sc_timeout_count_dll_data_agg_get[i]),
          .sc_data_gating_enable_i(b_sc_data_gating_en[i]),
          .sc_enable_re_init_i(b_sc_re_init_en[i]),
          .sc_enable_channel_i(b_sc_enable_channel[i]),
          .sc_track_mode_lr0_i(b_sc_track_mode_lr0[i]),
          .sc_track_mode_lr1_i(b_sc_track_mode_lr1[i]),
          .sc_track_mode_lr2_i(b_sc_track_mode_lr2[i]),
          .sc_track_mode_lr3_i(b_sc_track_mode_lr3[i]),
          .sc_track_mode_lr4_i(b_sc_track_mode_lr4[i]),
          .sc_track_mode_lr5_i(b_sc_track_mode_lr5[i]),
          .sc_train_channel_lr0_i(b_sc_train_channel_lr0[i]),
          .sc_train_channel_lr1_i(b_sc_train_channel_lr1[i]),
          .sc_train_channel_lr2_i(b_sc_train_channel_lr2[i]),
          .sc_train_channel_lr3_i(b_sc_train_channel_lr3[i]),
          .sc_train_channel_lr4_i(b_sc_train_channel_lr4[i]),
          .sc_train_channel_lr5_i(b_sc_train_channel_lr5[i]),
          .sc_phase_set_lr0_i(b_sc_phase_set_lr0[i]),
          .sc_phase_set_lr1_i(b_sc_phase_set_lr1[i]),
          .sc_phase_set_lr2_i(b_sc_phase_set_lr2[i]),
          .sc_phase_set_lr3_i(b_sc_phase_set_lr3[i]),
          .sc_phase_set_lr4_i(b_sc_phase_set_lr4[i]),
          .sc_phase_set_lr5_i(b_sc_phase_set_lr5[i]),
          .sc_phase_get_lr0_o(b_sc_phase_get_lr0[i]),
          .sc_phase_get_lr1_o(b_sc_phase_get_lr1[i]),
          .sc_phase_get_lr2_o(b_sc_phase_get_lr2[i]),
          .sc_phase_get_lr3_o(b_sc_phase_get_lr3[i]),
          .sc_phase_get_lr4_o(b_sc_phase_get_lr4[i]),
          .sc_phase_get_lr5_o(b_sc_phase_get_lr5[i]),
          .sc_channel_locked_o(b_sc_channel_locked[i]),
          .sc_uplink_scrambler_bypass_i(b_sc_uplink_scrambler_bypass[i]),
          .sc_uplink_scrambler_reset_i(b_uplink_scrambler_rst[i]),
          .sc_uplink_fec_bypass_i(b_sc_uplink_fec_bypass[i]),
          .sc_uplink_interleaver_bypass_i(b_sc_uplink_interleaver_bypass[i]),
          .sc_uplink_test_pattern_i(b_sc_uplink_test_pattern[i]),
          .sc_uplink_constant_test_pattern_i(b_sc_uplink_constant_test_pattern[i]),
          .sc_gwt_psi_enable_i(b_sc_gwt_psi_en[i]),
          .sc_dll_lock_threshold_i(b_sc_dll_lock_threshold[i]),
          .sc_dll_confirm_count_select_i(b_sc_dll_confirm_count_select[i]),
          .sc_startup_enable_i(b_sc_gwt_startup_enable[i]),
          .sc_gwt_dll_locked_o(b_sc_gwt_dll_locked[i]),
          .sc_prbs_cnt_lr0_i(b_sc_prbs_cnt_lr0[i]),
          .sc_prbs_cnt_lr1_i(b_sc_prbs_cnt_lr1[i]),
          .sc_prbs_cnt_lr2_i(b_sc_prbs_cnt_lr2[i]),
          .sc_prbs_cnt_lr3_i(b_sc_prbs_cnt_lr3[i]),
          .sc_prbs_cnt_lr4_i(b_sc_prbs_cnt_lr4[i]),
          .sc_prbs_cnt_lr5_i(b_sc_prbs_cnt_lr5[i]),
          .sc_prbs_mode_i(b_sc_prbs_mode[i]),
          .sc_prbs_on_i(b_sc_prbs_on[i]),
          .sc_prbs_error_lr0_o(b_sc_prbs_error_lr0[i]),
          .sc_prbs_error_lr1_o(b_sc_prbs_error_lr1[i]),
          .sc_prbs_error_lr2_o(b_sc_prbs_error_lr2[i]),
          .sc_prbs_error_lr3_o(b_sc_prbs_error_lr3[i]),
          .sc_prbs_error_lr4_o(b_sc_prbs_error_lr4[i]),
          .sc_prbs_error_lr5_o(b_sc_prbs_error_lr5[i]),
          .sc_prbs_valid_o(b_sc_prbs_valid[i])
      );
    end
  endgenerate
endmodule

module reset_sync (  //async reset sync release
    input  wire clk_i,
    input  wire async_reset_b_i,
    output wire sync_reset_o
);

  wire async_reset_voted = async_reset_b_i;
  reg [2:0] sreg;
  wire [2:0] nextsreg;
  wire [2:0] nextsreg_voted = nextsreg;

  assign nextsreg = {sreg[1:0], 1'b0};
  always @(posedge clk_i or negedge async_reset_voted) begin
    if (async_reset_voted == 1'b0) begin
      sreg <= #1 3'b111;
    end else begin
      sreg <= #1 nextsreg_voted;
    end
  end

  wire reset_internal = sreg[2];
  wire reset_internal_voted = reset_internal;
  assign sync_reset_o = reset_internal_voted;
endmodule

module clock_manager (
    input wire clk_i,  // 320 MHz
    input wire rst_i,
    output wire sbb_clk_o,
    output wire clk_pm_sc_o,
    output wire clk_sc_o,
    output wire clk40fsm_o,
    output wire clk40_o,
    output wire clk80_o,
    output wire clk160_o,
    output wire clk320_o
);

  reg [2:0] cnt;
  wire rst_risedge;
  reg rst_resampled;
  reg rst_delay;

  always @(posedge clk_i) begin
    rst_resampled <= #1 rst_i;
    rst_delay <= #1 rst_resampled;
  end

  assign rst_risedge = rst_resampled & ~rst_delay;

  always @(posedge clk_i) begin
    if (rst_risedge) cnt = 0;
    else cnt <= #1 cnt + 1;
  end

  assign clk320_o = !clk_i;
  assign clk160_o = !cnt[0];
  assign clk80_o = !cnt[1];
  assign clk40_o = !cnt[2];
  assign clk40fsm_o = !cnt[2];
  assign clk_pm_sc_o = !cnt[2];
  assign clk_sc_o = !cnt[2];
  assign sbb_clk_o = !cnt[0];
endmodule
