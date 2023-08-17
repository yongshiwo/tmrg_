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
    output wire        b_sbb_pmclk_p_o,    // 2.5 MHz clock
    output wire        b_sbb_pmclk_n_o,    // 2.5 MHz clock
    output wire        b_sbb_pmrstb_p_o,   // quasi-static, reset bar
    output wire        b_sbb_pmrstb_n_o,   // quasi-static, reset bar
    output wire        b_sbb_pmwr_p_o,     // slow control write, 2.5 Mbps
    output wire        b_sbb_pmwr_n_o,     // slow control write, 2.5 Mbps
    input  wire        b_sbb_pmrd_p_i,     // slow control read, 2.5 Mbps
    input  wire        b_sbb_pmrd_n_i      // slow control read, 2.5 Mbps
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // tmrg do_not_triplicate HSDATATOP_p_o HSDATATOP_n_o HSDATABOT_p_o HSDATABOT_n_o
  // tmrg do_not_triplicate PMWR_p_i PMWR_n_i PMRD_p_o PMRD_n_o GCLK_p_i GCLK_n_i GRSTB_p_i GRSTB_n_i SYNC_p_i SYNC_n_i SCWR_p_i SCWR_n_i SCRD_p_o SCRD_n_o
  // tmrg do_not_triplicate t_sbb_addr_p_o t_sbb_addr_n_o t_sbb_clk_p_o t_sbb_clk_n_o t_sbb_rst_bar_p_o t_sbb_rst_bar_n_o t_sbb_sync_p_o t_sbb_sync_n_o
  // tmrg do_not_triplicate t_sbb_scclk_p_o t_sbb_scclk_n_o t_sbb_scwr_p_o t_sbb_scwr_n_o t_sbb_scrd_p_i t_sbb_scrd_n_i t_sbb_tx_data_p_i t_sbb_tx_data_n_i
  // tmrg do_not_triplicate t_sbb_pmclk_p_o t_sbb_pmclk_n_o t_sbb_pmrstb_p_o t_sbb_pmrstb_n_o t_sbb_pmwr_p_o t_sbb_pmwr_n_o t_sbb_pmrd_p_i t_sbb_pmrd_n_i
  // tmrg do_not_triplicate b_sbb_addr_p_o b_sbb_addr_n_o b_sbb_clk_p_o b_sbb_clk_n_o b_sbb_rst_bar_p_o b_sbb_rst_bar_n_o b_sbb_sync_p_o b_sbb_sync_n_o
  // tmrg do_not_triplicate b_sbb_scclk_p_o b_sbb_scclk_n_o b_sbb_scwr_p_o b_sbb_scwr_n_o b_sbb_scrd_p_i b_sbb_scrd_n_i b_sbb_tx_data_p_i b_sbb_tx_data_n_i
  // tmrg do_not_triplicate b_sbb_pmclk_p_o b_sbb_pmclk_n_o b_sbb_pmrstb_p_o b_sbb_pmrstb_n_o b_sbb_pmwr_p_o b_sbb_pmwr_n_o b_sbb_pmrd_p_i b_sbb_pmrd_n_i
  // tmrg do_not_triplicate pm_phy sc_phy
  // -------------------------------------------------------------------------- //

  assign t_sbb_addr_p_o    = 5'b0_0000;
  assign t_sbb_addr_n_o    = 5'b1_1111;
  assign t_sbb_sync_p_o = SYNC_p_i;
  assign t_sbb_sync_n_o = SYNC_n_i;
  assign t_sbb_rst_bar_p_o = GRSTB_p_i;
  assign t_sbb_rst_bar_n_o = GRSTB_n_i;
  assign t_sbb_pmrstb_p_o = GRSTB_p_i;
  assign t_sbb_pmrstb_n_o = GRSTB_n_i;

  assign b_sbb_addr_p_o    = 5'b0_0000;
  assign b_sbb_addr_n_o    = 5'b1_1111;
  assign b_sbb_sync_p_o = SYNC_p_i;
  assign b_sbb_sync_n_o = SYNC_n_i;
  assign b_sbb_rst_bar_p_o = GRSTB_p_i;
  assign b_sbb_rst_bar_n_o = GRSTB_n_i;
  assign b_sbb_pmrstb_p_o = GRSTB_p_i;
  assign b_sbb_pmrstb_n_o = GRSTB_n_i;

  // ////////////////////////////////////////////////////////////////
  // LEC interfaces, diff2se and se2diff
  wire PMWR;
  wire PMRD;
  wire GCLK;
  wire GRSTB;
  wire SCWR;
  wire SCRD;

  wire clk160;
  wire lec_scclk;
  wire lec_scwr;
  wire t_sbb_scrd, b_sbb_scrd;
  wire t_scrd, b_scrd, lec_scrd;
  assign lec_scrd = t_sbb_scrd || b_sbb_scrd || t_scrd || b_scrd;
  wire lec_pmclk;
  wire lec_pmwr;
  wire t_sbb_pmrd, b_sbb_pmrd;
  wire t_pmrd, b_pmrd, lec_pmrd;
  assign lec_pmrd = t_sbb_pmrd || b_sbb_pmrd || t_pmrd || b_pmrd;
  wire [71:0] t_sbb_tx_data;
  wire [71:0] b_sbb_tx_data;
  wire [ 2:0] t_hsdata;
  wire [ 2:0] b_hsdata;

  lec_interfaces lec_interfaces (
      //DIFF global pins
      .PMWR_p_i (PMWR_p_i),
      .PMWR_n_i (PMWR_n_i),
      .PMRD_p_o (PMRD_p_o),
      .PMRD_n_o (PMRD_n_o),
      .GCLK_p_i (GCLK_p_i),
      .GCLK_n_i (GCLK_n_i),
      .GRSTB_p_i(GRSTB_p_i),
      .GRSTB_n_i(GRSTB_n_i),
      .SCWR_p_i (SCWR_p_i),
      .SCWR_n_i (SCWR_n_i),
      .SCRD_p_o (SCRD_p_o),
      .SCRD_n_o (SCRD_n_o),

      //DIFF top
      .t_sbb_clk_p_o(t_sbb_clk_p_o),
      .t_sbb_clk_n_o(t_sbb_clk_n_o),
      .t_sbb_tx_data_p_i(t_sbb_tx_data_p_i),
      .t_sbb_tx_data_n_i(t_sbb_tx_data_n_i),
      .t_sbb_scclk_p_o(t_sbb_scclk_p_o),
      .t_sbb_scclk_n_o(t_sbb_scclk_n_o),
      .t_sbb_scwr_p_o(t_sbb_scwr_p_o),
      .t_sbb_scwr_n_o(t_sbb_scwr_n_o),
      .t_sbb_scrd_p_i(t_sbb_scrd_p_i),
      .t_sbb_scrd_n_i(t_sbb_scrd_n_i),
      .t_sbb_pmclk_p_o(t_sbb_pmclk_p_o),
      .t_sbb_pmclk_n_o(t_sbb_pmclk_n_o),
      .t_sbb_pmwr_p_o(t_sbb_pmwr_p_o),
      .t_sbb_pmwr_n_o(t_sbb_pmwr_n_o),
      .t_sbb_pmrd_p_i(t_sbb_pmrd_p_i),
      .t_sbb_pmrd_n_i(t_sbb_pmrd_n_i),

      //DIFF bottom
      .b_sbb_clk_p_o(b_sbb_clk_p_o),
      .b_sbb_clk_n_o(b_sbb_clk_n_o),
      .b_sbb_tx_data_p_i(b_sbb_tx_data_p_i),
      .b_sbb_tx_data_n_i(b_sbb_tx_data_n_i),
      .b_sbb_scclk_p_o(b_sbb_scclk_p_o),
      .b_sbb_scclk_n_o(b_sbb_scclk_n_o),
      .b_sbb_scwr_p_o(b_sbb_scwr_p_o),
      .b_sbb_scwr_n_o(b_sbb_scwr_n_o),
      .b_sbb_scrd_p_i(b_sbb_scrd_p_i),
      .b_sbb_scrd_n_i(b_sbb_scrd_n_i),
      .b_sbb_pmclk_p_o(b_sbb_pmclk_p_o),
      .b_sbb_pmclk_n_o(b_sbb_pmclk_n_o),
      .b_sbb_pmwr_p_o(b_sbb_pmwr_p_o),
      .b_sbb_pmwr_n_o(b_sbb_pmwr_n_o),
      .b_sbb_pmrd_p_i(b_sbb_pmrd_p_i),
      .b_sbb_pmrd_n_i(b_sbb_pmrd_n_i),

      //SE global pins
      .PMWR_o (PMWR),
      .PMRD_i (PMRD),
      .GCLK_o (GCLK),
      .GRSTB_o(GRSTB),
      .SCWR_o (SCWR),
      .SCRD_i (SCRD),

      //SE control signals
      .sbb_clk_i(clk160),

      // SE data
      .t_sbb_tx_data_o(t_sbb_tx_data),
      .b_sbb_tx_data_o(b_sbb_tx_data),

      //SE slow control
      .sbb_scclk_i (lec_scclk),
      .sbb_scwr_i  (lec_scwr),
      .t_sbb_scrd_o(t_sbb_scrd),
      .b_sbb_scrd_o(b_sbb_scrd),
      .sbb_pmclk_i (lec_pmclk),
      .sbb_pmwr_i  (lec_pmwr),
      .t_sbb_pmrd_o(t_sbb_pmrd),
      .b_sbb_pmrd_o(b_sbb_pmrd)
  );

  // ////////////////////////////////////////////////////////////////
  // clock divider and reset synchronizer
  wire rst;
  wire clk40fsm, clk40, clk80, clk320;

  reset_sync reset_sync (  //async reset sync release
      .clk_i(GCLK),
      .async_reset_b_i(GRSTB),
      .sync_reset_o(rst)
  );

  clock_manager clock_manager (
      .clk_i(GCLK),
      .rst_i(rst),
      .clk40fsm_o(clk40fsm),
      .clk40_o(clk40),
      .clk80_o(clk80),
      .clk160_o(clk160),
      .clk320_o(clk320)
  );

  slow_control_phy #(
      .IDLE_SIZE(8)
  ) pm_phy (
      .rst_n(!GRSTB), // signal polarity or the description has to be changed (as of now reset is active high!)
      .clk_i(clk160),
      .wr_i(PMWR),  // manchester encoded input to the ASIC
      .rd_o(PMRD),  // manchester encoded output of the ASIC
      .clk_o(lec_pmclk),  // clock recovered from manchester input data
      .wr_o(lec_pmwr),  // recovered NRZ data
      .rd_i(lec_pmrd)  // NRZ response data from endpoint. this must be manchester encoded
  );

  slow_control_phy #(
      .IDLE_SIZE(8)
  ) sc_phy (
      .rst_n(!GRSTB), // signal polarity or the description has to be changed (as of now reset is active high!)
      .clk_i(clk160),
      .wr_i(SCWR),  // manchester encoded input to the ASIC
      .rd_o(SCRD),  // manchester encoded output of the ASIC
      .clk_o(lec_scclk),  // clock recovered from manchester input data
      .wr_o(lec_scwr),  // recovered NRZ data
      .rd_i(lec_scrd)  // NRZ response data from endpoint. this must be manchester encoded
  );

  half_lec top_lec (
      .top1_bottom0_i(1'b1),
      .data_i(t_sbb_tx_data),
      .data_o(HSDATATOP_p_o),
      .data_o_n(HSDATATOP_n_o),
      .clk40fsm_i(clk40fsm),
      .clk40_i(clk40),
      .clk80_i(clk80),
      .clk160_i(clk160),
      .clk320_i(clk320),
      .rst_i(rst),
      .pm_clk_i(lec_pmclk),
      .pm_wr_i(lec_pmwr),
      .pm_rd_o(t_pmrd),
      .sc_clk_i(lec_scclk),
      .sc_wr_i(lec_scwr),
      .sc_rd_o(t_scrd)
  );

  half_lec bottom_lec (
      .top1_bottom0_i(1'b0),
      .data_i(b_sbb_tx_data),
      .data_o(HSDATABOT_p_o),
      .data_o_n(HSDATABOT_n_o),
      .clk40fsm_i(clk40fsm),
      .clk40_i(clk40),
      .clk80_i(clk80),
      .clk160_i(clk160),
      .clk320_i(clk320),
      .rst_i(rst),
      .pm_clk_i(lec_pmclk),
      .pm_wr_i(lec_pmwr),
      .pm_rd_o(b_pmrd),
      .sc_clk_i(lec_scclk),
      .sc_wr_i(lec_scwr),
      .sc_rd_o(b_scrd)
  );

endmodule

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

  // ////////////////////////////////////////////////////////////////
  // sc_endpoint - carbon copy from mosaix_rtl/slow_control/rtl/gen/sc_lec_endpoint_inst.svh
  //`include "sc_lec_endpoint_inst.svh"

  //This is a generated file START

  logic [8:0] sc_lec_address;
  logic [8:0] sc_lec_bcast_address;
  logic sc_lec_bcast_enable;
  logic sc_lec_clk;
  logic sc_lec_rst;
  logic sc_lec_wr;
  logic sc_lec_rd;
  logic cfg_rw_hsch1_start_cfg__watchdog_en;
  logic cfg_rw_hsch1_start_cfg__timeout_en;
  logic [4:0] cfg_rw_hsch1_start_cfg__timeout_cnt_lock_gwt;
  logic [7:0] cfg_rw_hsch1_start_cfg__timeout_cnt_lock_dagg;
  logic [15:0] cfg_rw_hsch1_en_16_1__enable_channel;
  logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr1;
  logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr2;
  logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr3;
  logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr4;
  logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr5;
  logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr6;
  logic [3:0] cfg_rw_hsch1_train_lr_4_1__train_channel_lr1;
  logic [3:0] cfg_rw_hsch1_train_lr_4_1__train_channel_lr2;
  logic [3:0] cfg_rw_hsch1_train_lr_4_1__train_channel_lr3;
  logic [3:0] cfg_rw_hsch1_train_lr_4_1__train_channel_lr4;
  logic [3:0] cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr5;
  logic [3:0] cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr6;
  logic [7:0] cfg_rw_hsch1_train_lr_6_5_en_24_17__enable_channel;
  logic [15:0] cfg_rw_hsch1_phase_lr1__phase_set_lr1;
  logic [15:0] cfg_rw_hsch1_phase_lr2__phase_set_lr2;
  logic [15:0] cfg_rw_hsch1_phase_lr3__phase_set_lr3;
  logic [15:0] cfg_rw_hsch1_phase_lr4__phase_set_lr4;
  logic [15:0] cfg_rw_hsch1_phase_lr5__phase_set_lr5;
  logic [15:0] cfg_rw_hsch1_phase_lr6__phase_set_lr6;
  logic cfg_rw_hsch1_cfg__data_gating_en;
  logic cfg_rw_hsch1_cfg__re_init_en;
  logic cfg_rw_hsch1_cfg__uplink_scrambler_bypass;
  logic cfg_rw_hsch1_cfg__uplink_scrambler_rst;
  logic cfg_rw_hsch1_cfg__uplink_fec_bypass;
  logic cfg_rw_hsch1_cfg__uplink_interleaver_bypass;
  logic [3:0] cfg_rw_hsch1_cfg__uplink_test_pattern;
  logic [15:0] cfg_rw_hsch1_uplink_pattern_hi__constant_test_pattern;
  logic [15:0] cfg_rw_hsch1_uplink_pattern_lo__constant_test_pattern;
  logic cfg_rw_hsch1_gwt_cfg__gwt_psi_en;
  logic [5:0] cfg_rw_hsch1_gwt_cfg__dll_lock_threshold;
  logic [1:0] cfg_rw_hsch1_gwt_cfg__dll_confirm_count_select;
  logic cfg_rw_hsch1_gwt_cfg__gwt_startup_enable;
  logic [3:0] cfg_rw_hsch1_prbs_cfg__prbs_cnt;
  logic [5:0] cfg_rw_hsch1_prbs_cfg__prbs_mode;
  logic [5:0] cfg_rw_hsch1_prbs_cfg__prbs_on;
  logic [4:0] cfg_ro_hsch1_start_status__timeout_count_gwt_psi;
  logic [7:0] cfg_ro_hsch1_start_status__timeout_count_data_agg;
  logic [15:0] cfg_ro_hsch1_lr1__phase_get_lr;
  logic [15:0] cfg_ro_hsch1_lr2__phase_get_lr;
  logic [15:0] cfg_ro_hsch1_lr3__phase_get_lr;
  logic [15:0] cfg_ro_hsch1_lr4__phase_get_lr;
  logic [15:0] cfg_ro_hsch1_lr5__phase_get_lr;
  logic [15:0] cfg_ro_hsch1_lr6__phase_get_lr;
  logic [15:0] cfg_ro_hsch1_lock_16_1__lock;
  logic cfg_ro_hsch1_lock_gwt_24_17__lock_gwt;
  logic [7:0] cfg_ro_hsch1_lock_gwt_24_17__lock;
  logic [3:0] cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr1;
  logic [3:0] cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr2;
  logic [3:0] cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr3;
  logic [3:0] cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr4;
  logic [3:0] cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr5;
  logic [3:0] cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr6;
  logic [7:0] cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17;
  logic [15:0] cfg_ro_hsch1_prbs_valid_16_1__prbs_valid_ch16_ch1;
  logic cfg_rw_hsch2_start_cfg__watchdog_en;
  logic cfg_rw_hsch2_start_cfg__timeout_en;
  logic [4:0] cfg_rw_hsch2_start_cfg__timeout_cnt_lock_gwt;
  logic [7:0] cfg_rw_hsch2_start_cfg__timeout_cnt_lock_dagg;
  logic [15:0] cfg_rw_hsch2_en_16_1__enable_channel;
  logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr1;
  logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr2;
  logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr3;
  logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr4;
  logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr5;
  logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr6;
  logic [3:0] cfg_rw_hsch2_train_lr_4_1__train_channel_lr1;
  logic [3:0] cfg_rw_hsch2_train_lr_4_1__train_channel_lr2;
  logic [3:0] cfg_rw_hsch2_train_lr_4_1__train_channel_lr3;
  logic [3:0] cfg_rw_hsch2_train_lr_4_1__train_channel_lr4;
  logic [3:0] cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr5;
  logic [3:0] cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr6;
  logic [7:0] cfg_rw_hsch2_train_lr_6_5_en_24_17__enable_channel;
  logic [15:0] cfg_rw_hsch2_phase_lr1__phase_set_lr1;
  logic [15:0] cfg_rw_hsch2_phase_lr2__phase_set_lr2;
  logic [15:0] cfg_rw_hsch2_phase_lr3__phase_set_lr3;
  logic [15:0] cfg_rw_hsch2_phase_lr4__phase_set_lr4;
  logic [15:0] cfg_rw_hsch2_phase_lr5__phase_set_lr5;
  logic [15:0] cfg_rw_hsch2_phase_lr6__phase_set_lr6;
  logic cfg_rw_hsch2_cfg__data_gating_en;
  logic cfg_rw_hsch2_cfg__re_init_en;
  logic cfg_rw_hsch2_cfg__uplink_scrambler_bypass;
  logic cfg_rw_hsch2_cfg__uplink_scrambler_rst;
  logic cfg_rw_hsch2_cfg__uplink_fec_bypass;
  logic cfg_rw_hsch2_cfg__uplink_interleaver_bypass;
  logic [3:0] cfg_rw_hsch2_cfg__uplink_test_pattern;
  logic [15:0] cfg_rw_hsch2_uplink_pattern_hi__constant_test_pattern;
  logic [15:0] cfg_rw_hsch2_uplink_pattern_lo__constant_test_pattern;
  logic cfg_rw_hsch2_gwt_cfg__gwt_psi_en;
  logic [5:0] cfg_rw_hsch2_gwt_cfg__dll_lock_threshold;
  logic [1:0] cfg_rw_hsch2_gwt_cfg__dll_confirm_count_select;
  logic cfg_rw_hsch2_gwt_cfg__gwt_startup_enable;
  logic [3:0] cfg_rw_hsch2_prbs_cfg__prbs_cnt;
  logic [5:0] cfg_rw_hsch2_prbs_cfg__prbs_mode;
  logic [5:0] cfg_rw_hsch2_prbs_cfg__prbs_on;
  logic [4:0] cfg_ro_hsch2_start_status__timeout_count_gwt_psi;
  logic [7:0] cfg_ro_hsch2_start_status__timeout_count_data_agg;
  logic [15:0] cfg_ro_hsch2_lr1__phase_get_lr;
  logic [15:0] cfg_ro_hsch2_lr2__phase_get_lr;
  logic [15:0] cfg_ro_hsch2_lr3__phase_get_lr;
  logic [15:0] cfg_ro_hsch2_lr4__phase_get_lr;
  logic [15:0] cfg_ro_hsch2_lr5__phase_get_lr;
  logic [15:0] cfg_ro_hsch2_lr6__phase_get_lr;
  logic [15:0] cfg_ro_hsch2_lock_16_1__lock;
  logic cfg_ro_hsch2_lock_gwt_24_17__lock_gwt;
  logic [7:0] cfg_ro_hsch2_lock_gwt_24_17__lock;
  logic [3:0] cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr1;
  logic [3:0] cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr2;
  logic [3:0] cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr3;
  logic [3:0] cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr4;
  logic [3:0] cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr5;
  logic [3:0] cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr6;
  logic [7:0] cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17;
  logic [15:0] cfg_ro_hsch2_prbs_valid_16_1__prbs_valid_ch16_ch1;
  logic cfg_rw_hsch3_start_cfg__watchdog_en;
  logic cfg_rw_hsch3_start_cfg__timeout_en;
  logic [4:0] cfg_rw_hsch3_start_cfg__timeout_cnt_lock_gwt;
  logic [7:0] cfg_rw_hsch3_start_cfg__timeout_cnt_lock_dagg;
  logic [15:0] cfg_rw_hsch3_en_16_1__enable_channel;
  logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr1;
  logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr2;
  logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr3;
  logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr4;
  logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr5;
  logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr6;
  logic [3:0] cfg_rw_hsch3_train_lr_4_1__train_channel_lr1;
  logic [3:0] cfg_rw_hsch3_train_lr_4_1__train_channel_lr2;
  logic [3:0] cfg_rw_hsch3_train_lr_4_1__train_channel_lr3;
  logic [3:0] cfg_rw_hsch3_train_lr_4_1__train_channel_lr4;
  logic [3:0] cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr5;
  logic [3:0] cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr6;
  logic [7:0] cfg_rw_hsch3_train_lr_6_5_en_24_17__enable_channel;
  logic [15:0] cfg_rw_hsch3_phase_lr1__phase_set_lr1;
  logic [15:0] cfg_rw_hsch3_phase_lr2__phase_set_lr2;
  logic [15:0] cfg_rw_hsch3_phase_lr3__phase_set_lr3;
  logic [15:0] cfg_rw_hsch3_phase_lr4__phase_set_lr4;
  logic [15:0] cfg_rw_hsch3_phase_lr5__phase_set_lr5;
  logic [15:0] cfg_rw_hsch3_phase_lr6__phase_set_lr6;
  logic cfg_rw_hsch3_cfg__data_gating_en;
  logic cfg_rw_hsch3_cfg__re_init_en;
  logic cfg_rw_hsch3_cfg__uplink_scrambler_bypass;
  logic cfg_rw_hsch3_cfg__uplink_scrambler_rst;
  logic cfg_rw_hsch3_cfg__uplink_fec_bypass;
  logic cfg_rw_hsch3_cfg__uplink_interleaver_bypass;
  logic [3:0] cfg_rw_hsch3_cfg__uplink_test_pattern;
  logic [15:0] cfg_rw_hsch3_uplink_pattern_hi__constant_test_pattern;
  logic [15:0] cfg_rw_hsch3_uplink_pattern_lo__constant_test_pattern;
  logic cfg_rw_hsch3_gwt_cfg__gwt_psi_en;
  logic [5:0] cfg_rw_hsch3_gwt_cfg__dll_lock_threshold;
  logic [1:0] cfg_rw_hsch3_gwt_cfg__dll_confirm_count_select;
  logic cfg_rw_hsch3_gwt_cfg__gwt_startup_enable;
  logic [3:0] cfg_rw_hsch3_prbs_cfg__prbs_cnt;
  logic [5:0] cfg_rw_hsch3_prbs_cfg__prbs_mode;
  logic [5:0] cfg_rw_hsch3_prbs_cfg__prbs_on;
  logic [4:0] cfg_ro_hsch3_start_status__timeout_count_gwt_psi;
  logic [7:0] cfg_ro_hsch3_start_status__timeout_count_data_agg;
  logic [15:0] cfg_ro_hsch3_lr1__phase_get_lr;
  logic [15:0] cfg_ro_hsch3_lr2__phase_get_lr;
  logic [15:0] cfg_ro_hsch3_lr3__phase_get_lr;
  logic [15:0] cfg_ro_hsch3_lr4__phase_get_lr;
  logic [15:0] cfg_ro_hsch3_lr5__phase_get_lr;
  logic [15:0] cfg_ro_hsch3_lr6__phase_get_lr;
  logic [15:0] cfg_ro_hsch3_lock_16_1__lock;
  logic cfg_ro_hsch3_lock_gwt_24_17__lock_gwt;
  logic [7:0] cfg_ro_hsch3_lock_gwt_24_17__lock;
  logic [3:0] cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr1;
  logic [3:0] cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr2;
  logic [3:0] cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr3;
  logic [3:0] cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr4;
  logic [3:0] cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr5;
  logic [3:0] cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr6;
  logic [7:0] cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17;
  logic [15:0] cfg_ro_hsch3_prbs_valid_16_1__prbs_valid_ch16_ch1;

  sc_lec_endpoint sc_lec_endpoint (
      .cfg_rw_hsch1_start_cfg__watchdog_en(cfg_rw_hsch1_start_cfg__watchdog_en),
      .cfg_rw_hsch1_start_cfg__timeout_en(cfg_rw_hsch1_start_cfg__timeout_en),
      .cfg_rw_hsch1_start_cfg__timeout_cnt_lock_gwt(cfg_rw_hsch1_start_cfg__timeout_cnt_lock_gwt),
      .cfg_rw_hsch1_start_cfg__timeout_cnt_lock_dagg(cfg_rw_hsch1_start_cfg__timeout_cnt_lock_dagg),
      .cfg_rw_hsch1_en_16_1__enable_channel(cfg_rw_hsch1_en_16_1__enable_channel),
      .cfg_rw_hsch1_lr_mode__track_mode_lr1(cfg_rw_hsch1_lr_mode__track_mode_lr1),
      .cfg_rw_hsch1_lr_mode__track_mode_lr2(cfg_rw_hsch1_lr_mode__track_mode_lr2),
      .cfg_rw_hsch1_lr_mode__track_mode_lr3(cfg_rw_hsch1_lr_mode__track_mode_lr3),
      .cfg_rw_hsch1_lr_mode__track_mode_lr4(cfg_rw_hsch1_lr_mode__track_mode_lr4),
      .cfg_rw_hsch1_lr_mode__track_mode_lr5(cfg_rw_hsch1_lr_mode__track_mode_lr5),
      .cfg_rw_hsch1_lr_mode__track_mode_lr6(cfg_rw_hsch1_lr_mode__track_mode_lr6),
      .cfg_rw_hsch1_train_lr_4_1__train_channel_lr1(cfg_rw_hsch1_train_lr_4_1__train_channel_lr1),
      .cfg_rw_hsch1_train_lr_4_1__train_channel_lr2(cfg_rw_hsch1_train_lr_4_1__train_channel_lr2),
      .cfg_rw_hsch1_train_lr_4_1__train_channel_lr3(cfg_rw_hsch1_train_lr_4_1__train_channel_lr3),
      .cfg_rw_hsch1_train_lr_4_1__train_channel_lr4(cfg_rw_hsch1_train_lr_4_1__train_channel_lr4),
      .cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr5 (cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr5),
      .cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr6 (cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr6),
      .cfg_rw_hsch1_train_lr_6_5_en_24_17__enable_channel (cfg_rw_hsch1_train_lr_6_5_en_24_17__enable_channel),
      .cfg_rw_hsch1_phase_lr1__phase_set_lr1(cfg_rw_hsch1_phase_lr1__phase_set_lr1),
      .cfg_rw_hsch1_phase_lr2__phase_set_lr2(cfg_rw_hsch1_phase_lr2__phase_set_lr2),
      .cfg_rw_hsch1_phase_lr3__phase_set_lr3(cfg_rw_hsch1_phase_lr3__phase_set_lr3),
      .cfg_rw_hsch1_phase_lr4__phase_set_lr4(cfg_rw_hsch1_phase_lr4__phase_set_lr4),
      .cfg_rw_hsch1_phase_lr5__phase_set_lr5(cfg_rw_hsch1_phase_lr5__phase_set_lr5),
      .cfg_rw_hsch1_phase_lr6__phase_set_lr6(cfg_rw_hsch1_phase_lr6__phase_set_lr6),
      .cfg_rw_hsch1_cfg__data_gating_en(cfg_rw_hsch1_cfg__data_gating_en),
      .cfg_rw_hsch1_cfg__re_init_en(cfg_rw_hsch1_cfg__re_init_en),
      .cfg_rw_hsch1_cfg__uplink_scrambler_bypass(cfg_rw_hsch1_cfg__uplink_scrambler_bypass),
      .cfg_rw_hsch1_cfg__uplink_scrambler_rst(cfg_rw_hsch1_cfg__uplink_scrambler_rst),
      .cfg_rw_hsch1_cfg__uplink_fec_bypass(cfg_rw_hsch1_cfg__uplink_fec_bypass),
      .cfg_rw_hsch1_cfg__uplink_interleaver_bypass(cfg_rw_hsch1_cfg__uplink_interleaver_bypass),
      .cfg_rw_hsch1_cfg__uplink_test_pattern(cfg_rw_hsch1_cfg__uplink_test_pattern),
      .cfg_rw_hsch1_uplink_pattern_hi__constant_test_pattern (cfg_rw_hsch1_uplink_pattern_hi__constant_test_pattern),
      .cfg_rw_hsch1_uplink_pattern_lo__constant_test_pattern (cfg_rw_hsch1_uplink_pattern_lo__constant_test_pattern),
      .cfg_rw_hsch1_gwt_cfg__gwt_psi_en(cfg_rw_hsch1_gwt_cfg__gwt_psi_en),
      .cfg_rw_hsch1_gwt_cfg__dll_lock_threshold(cfg_rw_hsch1_gwt_cfg__dll_lock_threshold),
      .cfg_rw_hsch1_gwt_cfg__dll_confirm_count_select (cfg_rw_hsch1_gwt_cfg__dll_confirm_count_select),
      .cfg_rw_hsch1_gwt_cfg__gwt_startup_enable(cfg_rw_hsch1_gwt_cfg__gwt_startup_enable),
      .cfg_rw_hsch1_prbs_cfg__prbs_cnt(cfg_rw_hsch1_prbs_cfg__prbs_cnt),
      .cfg_rw_hsch1_prbs_cfg__prbs_mode(cfg_rw_hsch1_prbs_cfg__prbs_mode),
      .cfg_rw_hsch1_prbs_cfg__prbs_on(cfg_rw_hsch1_prbs_cfg__prbs_on),
      .cfg_ro_hsch1_start_status__timeout_count_gwt_psi (cfg_ro_hsch1_start_status__timeout_count_gwt_psi),
      .cfg_ro_hsch1_start_status__timeout_count_data_agg (cfg_ro_hsch1_start_status__timeout_count_data_agg),
      .cfg_ro_hsch1_lr1__phase_get_lr(cfg_ro_hsch1_lr1__phase_get_lr),
      .cfg_ro_hsch1_lr2__phase_get_lr(cfg_ro_hsch1_lr2__phase_get_lr),
      .cfg_ro_hsch1_lr3__phase_get_lr(cfg_ro_hsch1_lr3__phase_get_lr),
      .cfg_ro_hsch1_lr4__phase_get_lr(cfg_ro_hsch1_lr4__phase_get_lr),
      .cfg_ro_hsch1_lr5__phase_get_lr(cfg_ro_hsch1_lr5__phase_get_lr),
      .cfg_ro_hsch1_lr6__phase_get_lr(cfg_ro_hsch1_lr6__phase_get_lr),
      .cfg_ro_hsch1_lock_16_1__lock(cfg_ro_hsch1_lock_16_1__lock),
      .cfg_ro_hsch1_lock_gwt_24_17__lock_gwt(cfg_ro_hsch1_lock_gwt_24_17__lock_gwt),
      .cfg_ro_hsch1_lock_gwt_24_17__lock(cfg_ro_hsch1_lock_gwt_24_17__lock),
      .cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr1(cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr1),
      .cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr2(cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr2),
      .cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr3(cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr3),
      .cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr4(cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr4),
      .cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr5 (cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr5),
      .cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr6 (cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr6),
      .cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17 (cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17),
      .cfg_ro_hsch1_prbs_valid_16_1__prbs_valid_ch16_ch1 (cfg_ro_hsch1_prbs_valid_16_1__prbs_valid_ch16_ch1),
      .cfg_rw_hsch2_start_cfg__watchdog_en(cfg_rw_hsch2_start_cfg__watchdog_en),
      .cfg_rw_hsch2_start_cfg__timeout_en(cfg_rw_hsch2_start_cfg__timeout_en),
      .cfg_rw_hsch2_start_cfg__timeout_cnt_lock_gwt(cfg_rw_hsch2_start_cfg__timeout_cnt_lock_gwt),
      .cfg_rw_hsch2_start_cfg__timeout_cnt_lock_dagg(cfg_rw_hsch2_start_cfg__timeout_cnt_lock_dagg),
      .cfg_rw_hsch2_en_16_1__enable_channel(cfg_rw_hsch2_en_16_1__enable_channel),
      .cfg_rw_hsch2_lr_mode__track_mode_lr1(cfg_rw_hsch2_lr_mode__track_mode_lr1),
      .cfg_rw_hsch2_lr_mode__track_mode_lr2(cfg_rw_hsch2_lr_mode__track_mode_lr2),
      .cfg_rw_hsch2_lr_mode__track_mode_lr3(cfg_rw_hsch2_lr_mode__track_mode_lr3),
      .cfg_rw_hsch2_lr_mode__track_mode_lr4(cfg_rw_hsch2_lr_mode__track_mode_lr4),
      .cfg_rw_hsch2_lr_mode__track_mode_lr5(cfg_rw_hsch2_lr_mode__track_mode_lr5),
      .cfg_rw_hsch2_lr_mode__track_mode_lr6(cfg_rw_hsch2_lr_mode__track_mode_lr6),
      .cfg_rw_hsch2_train_lr_4_1__train_channel_lr1(cfg_rw_hsch2_train_lr_4_1__train_channel_lr1),
      .cfg_rw_hsch2_train_lr_4_1__train_channel_lr2(cfg_rw_hsch2_train_lr_4_1__train_channel_lr2),
      .cfg_rw_hsch2_train_lr_4_1__train_channel_lr3(cfg_rw_hsch2_train_lr_4_1__train_channel_lr3),
      .cfg_rw_hsch2_train_lr_4_1__train_channel_lr4(cfg_rw_hsch2_train_lr_4_1__train_channel_lr4),
      .cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr5 (cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr5),
      .cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr6 (cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr6),
      .cfg_rw_hsch2_train_lr_6_5_en_24_17__enable_channel (cfg_rw_hsch2_train_lr_6_5_en_24_17__enable_channel),
      .cfg_rw_hsch2_phase_lr1__phase_set_lr1(cfg_rw_hsch2_phase_lr1__phase_set_lr1),
      .cfg_rw_hsch2_phase_lr2__phase_set_lr2(cfg_rw_hsch2_phase_lr2__phase_set_lr2),
      .cfg_rw_hsch2_phase_lr3__phase_set_lr3(cfg_rw_hsch2_phase_lr3__phase_set_lr3),
      .cfg_rw_hsch2_phase_lr4__phase_set_lr4(cfg_rw_hsch2_phase_lr4__phase_set_lr4),
      .cfg_rw_hsch2_phase_lr5__phase_set_lr5(cfg_rw_hsch2_phase_lr5__phase_set_lr5),
      .cfg_rw_hsch2_phase_lr6__phase_set_lr6(cfg_rw_hsch2_phase_lr6__phase_set_lr6),
      .cfg_rw_hsch2_cfg__data_gating_en(cfg_rw_hsch2_cfg__data_gating_en),
      .cfg_rw_hsch2_cfg__re_init_en(cfg_rw_hsch2_cfg__re_init_en),
      .cfg_rw_hsch2_cfg__uplink_scrambler_bypass(cfg_rw_hsch2_cfg__uplink_scrambler_bypass),
      .cfg_rw_hsch2_cfg__uplink_scrambler_rst(cfg_rw_hsch2_cfg__uplink_scrambler_rst),
      .cfg_rw_hsch2_cfg__uplink_fec_bypass(cfg_rw_hsch2_cfg__uplink_fec_bypass),
      .cfg_rw_hsch2_cfg__uplink_interleaver_bypass(cfg_rw_hsch2_cfg__uplink_interleaver_bypass),
      .cfg_rw_hsch2_cfg__uplink_test_pattern(cfg_rw_hsch2_cfg__uplink_test_pattern),
      .cfg_rw_hsch2_uplink_pattern_hi__constant_test_pattern (cfg_rw_hsch2_uplink_pattern_hi__constant_test_pattern),
      .cfg_rw_hsch2_uplink_pattern_lo__constant_test_pattern (cfg_rw_hsch2_uplink_pattern_lo__constant_test_pattern),
      .cfg_rw_hsch2_gwt_cfg__gwt_psi_en(cfg_rw_hsch2_gwt_cfg__gwt_psi_en),
      .cfg_rw_hsch2_gwt_cfg__dll_lock_threshold(cfg_rw_hsch2_gwt_cfg__dll_lock_threshold),
      .cfg_rw_hsch2_gwt_cfg__dll_confirm_count_select (cfg_rw_hsch2_gwt_cfg__dll_confirm_count_select),
      .cfg_rw_hsch2_gwt_cfg__gwt_startup_enable(cfg_rw_hsch2_gwt_cfg__gwt_startup_enable),
      .cfg_rw_hsch2_prbs_cfg__prbs_cnt(cfg_rw_hsch2_prbs_cfg__prbs_cnt),
      .cfg_rw_hsch2_prbs_cfg__prbs_mode(cfg_rw_hsch2_prbs_cfg__prbs_mode),
      .cfg_rw_hsch2_prbs_cfg__prbs_on(cfg_rw_hsch2_prbs_cfg__prbs_on),
      .cfg_ro_hsch2_start_status__timeout_count_gwt_psi (cfg_ro_hsch2_start_status__timeout_count_gwt_psi),
      .cfg_ro_hsch2_start_status__timeout_count_data_agg (cfg_ro_hsch2_start_status__timeout_count_data_agg),
      .cfg_ro_hsch2_lr1__phase_get_lr(cfg_ro_hsch2_lr1__phase_get_lr),
      .cfg_ro_hsch2_lr2__phase_get_lr(cfg_ro_hsch2_lr2__phase_get_lr),
      .cfg_ro_hsch2_lr3__phase_get_lr(cfg_ro_hsch2_lr3__phase_get_lr),
      .cfg_ro_hsch2_lr4__phase_get_lr(cfg_ro_hsch2_lr4__phase_get_lr),
      .cfg_ro_hsch2_lr5__phase_get_lr(cfg_ro_hsch2_lr5__phase_get_lr),
      .cfg_ro_hsch2_lr6__phase_get_lr(cfg_ro_hsch2_lr6__phase_get_lr),
      .cfg_ro_hsch2_lock_16_1__lock(cfg_ro_hsch2_lock_16_1__lock),
      .cfg_ro_hsch2_lock_gwt_24_17__lock_gwt(cfg_ro_hsch2_lock_gwt_24_17__lock_gwt),
      .cfg_ro_hsch2_lock_gwt_24_17__lock(cfg_ro_hsch2_lock_gwt_24_17__lock),
      .cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr1(cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr1),
      .cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr2(cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr2),
      .cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr3(cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr3),
      .cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr4(cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr4),
      .cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr5 (cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr5),
      .cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr6 (cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr6),
      .cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17 (cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17),
      .cfg_ro_hsch2_prbs_valid_16_1__prbs_valid_ch16_ch1 (cfg_ro_hsch2_prbs_valid_16_1__prbs_valid_ch16_ch1),
      .cfg_rw_hsch3_start_cfg__watchdog_en(cfg_rw_hsch3_start_cfg__watchdog_en),
      .cfg_rw_hsch3_start_cfg__timeout_en(cfg_rw_hsch3_start_cfg__timeout_en),
      .cfg_rw_hsch3_start_cfg__timeout_cnt_lock_gwt(cfg_rw_hsch3_start_cfg__timeout_cnt_lock_gwt),
      .cfg_rw_hsch3_start_cfg__timeout_cnt_lock_dagg(cfg_rw_hsch3_start_cfg__timeout_cnt_lock_dagg),
      .cfg_rw_hsch3_en_16_1__enable_channel(cfg_rw_hsch3_en_16_1__enable_channel),
      .cfg_rw_hsch3_lr_mode__track_mode_lr1(cfg_rw_hsch3_lr_mode__track_mode_lr1),
      .cfg_rw_hsch3_lr_mode__track_mode_lr2(cfg_rw_hsch3_lr_mode__track_mode_lr2),
      .cfg_rw_hsch3_lr_mode__track_mode_lr3(cfg_rw_hsch3_lr_mode__track_mode_lr3),
      .cfg_rw_hsch3_lr_mode__track_mode_lr4(cfg_rw_hsch3_lr_mode__track_mode_lr4),
      .cfg_rw_hsch3_lr_mode__track_mode_lr5(cfg_rw_hsch3_lr_mode__track_mode_lr5),
      .cfg_rw_hsch3_lr_mode__track_mode_lr6(cfg_rw_hsch3_lr_mode__track_mode_lr6),
      .cfg_rw_hsch3_train_lr_4_1__train_channel_lr1(cfg_rw_hsch3_train_lr_4_1__train_channel_lr1),
      .cfg_rw_hsch3_train_lr_4_1__train_channel_lr2(cfg_rw_hsch3_train_lr_4_1__train_channel_lr2),
      .cfg_rw_hsch3_train_lr_4_1__train_channel_lr3(cfg_rw_hsch3_train_lr_4_1__train_channel_lr3),
      .cfg_rw_hsch3_train_lr_4_1__train_channel_lr4(cfg_rw_hsch3_train_lr_4_1__train_channel_lr4),
      .cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr5 (cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr5),
      .cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr6 (cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr6),
      .cfg_rw_hsch3_train_lr_6_5_en_24_17__enable_channel (cfg_rw_hsch3_train_lr_6_5_en_24_17__enable_channel),
      .cfg_rw_hsch3_phase_lr1__phase_set_lr1(cfg_rw_hsch3_phase_lr1__phase_set_lr1),
      .cfg_rw_hsch3_phase_lr2__phase_set_lr2(cfg_rw_hsch3_phase_lr2__phase_set_lr2),
      .cfg_rw_hsch3_phase_lr3__phase_set_lr3(cfg_rw_hsch3_phase_lr3__phase_set_lr3),
      .cfg_rw_hsch3_phase_lr4__phase_set_lr4(cfg_rw_hsch3_phase_lr4__phase_set_lr4),
      .cfg_rw_hsch3_phase_lr5__phase_set_lr5(cfg_rw_hsch3_phase_lr5__phase_set_lr5),
      .cfg_rw_hsch3_phase_lr6__phase_set_lr6(cfg_rw_hsch3_phase_lr6__phase_set_lr6),
      .cfg_rw_hsch3_cfg__data_gating_en(cfg_rw_hsch3_cfg__data_gating_en),
      .cfg_rw_hsch3_cfg__re_init_en(cfg_rw_hsch3_cfg__re_init_en),
      .cfg_rw_hsch3_cfg__uplink_scrambler_bypass(cfg_rw_hsch3_cfg__uplink_scrambler_bypass),
      .cfg_rw_hsch3_cfg__uplink_scrambler_rst(cfg_rw_hsch3_cfg__uplink_scrambler_rst),
      .cfg_rw_hsch3_cfg__uplink_fec_bypass(cfg_rw_hsch3_cfg__uplink_fec_bypass),
      .cfg_rw_hsch3_cfg__uplink_interleaver_bypass(cfg_rw_hsch3_cfg__uplink_interleaver_bypass),
      .cfg_rw_hsch3_cfg__uplink_test_pattern(cfg_rw_hsch3_cfg__uplink_test_pattern),
      .cfg_rw_hsch3_uplink_pattern_hi__constant_test_pattern (cfg_rw_hsch3_uplink_pattern_hi__constant_test_pattern),
      .cfg_rw_hsch3_uplink_pattern_lo__constant_test_pattern (cfg_rw_hsch3_uplink_pattern_lo__constant_test_pattern),
      .cfg_rw_hsch3_gwt_cfg__gwt_psi_en(cfg_rw_hsch3_gwt_cfg__gwt_psi_en),
      .cfg_rw_hsch3_gwt_cfg__dll_lock_threshold(cfg_rw_hsch3_gwt_cfg__dll_lock_threshold),
      .cfg_rw_hsch3_gwt_cfg__dll_confirm_count_select (cfg_rw_hsch3_gwt_cfg__dll_confirm_count_select),
      .cfg_rw_hsch3_gwt_cfg__gwt_startup_enable(cfg_rw_hsch3_gwt_cfg__gwt_startup_enable),
      .cfg_rw_hsch3_prbs_cfg__prbs_cnt(cfg_rw_hsch3_prbs_cfg__prbs_cnt),
      .cfg_rw_hsch3_prbs_cfg__prbs_mode(cfg_rw_hsch3_prbs_cfg__prbs_mode),
      .cfg_rw_hsch3_prbs_cfg__prbs_on(cfg_rw_hsch3_prbs_cfg__prbs_on),
      .cfg_ro_hsch3_start_status__timeout_count_gwt_psi (cfg_ro_hsch3_start_status__timeout_count_gwt_psi),
      .cfg_ro_hsch3_start_status__timeout_count_data_agg (cfg_ro_hsch3_start_status__timeout_count_data_agg),
      .cfg_ro_hsch3_lr1__phase_get_lr(cfg_ro_hsch3_lr1__phase_get_lr),
      .cfg_ro_hsch3_lr2__phase_get_lr(cfg_ro_hsch3_lr2__phase_get_lr),
      .cfg_ro_hsch3_lr3__phase_get_lr(cfg_ro_hsch3_lr3__phase_get_lr),
      .cfg_ro_hsch3_lr4__phase_get_lr(cfg_ro_hsch3_lr4__phase_get_lr),
      .cfg_ro_hsch3_lr5__phase_get_lr(cfg_ro_hsch3_lr5__phase_get_lr),
      .cfg_ro_hsch3_lr6__phase_get_lr(cfg_ro_hsch3_lr6__phase_get_lr),
      .cfg_ro_hsch3_lock_16_1__lock(cfg_ro_hsch3_lock_16_1__lock),
      .cfg_ro_hsch3_lock_gwt_24_17__lock_gwt(cfg_ro_hsch3_lock_gwt_24_17__lock_gwt),
      .cfg_ro_hsch3_lock_gwt_24_17__lock(cfg_ro_hsch3_lock_gwt_24_17__lock),
      .cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr1(cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr1),
      .cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr2(cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr2),
      .cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr3(cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr3),
      .cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr4(cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr4),
      .cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr5 (cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr5),
      .cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr6 (cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr6),
      .cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17 (cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17),
      .cfg_ro_hsch3_prbs_valid_16_1__prbs_valid_ch16_ch1 (cfg_ro_hsch3_prbs_valid_16_1__prbs_valid_ch16_ch1),
      .slow_control_address(sc_lec_address),
      .slow_control_bcast_address(sc_lec_bcast_address),
      .slow_control_bcast_enable(sc_lec_bcast_enable),
      .slow_control_clk(sc_lec_clk),
      .slow_control_rst(sc_lec_rst),
      .slow_control_wr(sc_lec_wr),
      .slow_control_rd(sc_lec_rd)
  );

  //This is a generated file STOP

  assign sc_lec_address = {4'd13, top1_bottom0_i, 3'b000, 1'b1};
  assign sc_lec_bcast_address = {4'd13, 1'b0, 3'b000, 1'b1};
  assign sc_lec_bcast_enable = 1'b0;
  assign sc_lec_clk = sc_clk_i;
  assign sc_lec_rst = rst_i;
  assign sc_lec_wr = sc_wr_i;
  assign sc_rd_o = sc_lec_rd;

  wire [23:0] sbb_tx_data[3];
  assign sbb_tx_data[2] = data_i[71:48];
  assign sbb_tx_data[1] = data_i[47:24];
  assign sbb_tx_data[0] = data_i[23:0];

  wire [2:0] uplink_scrambler_rst;
  assign uplink_scrambler_rst[0] = cfg_rw_hsch1_cfg__uplink_scrambler_rst || rst_i;
  assign uplink_scrambler_rst[1] = cfg_rw_hsch2_cfg__uplink_scrambler_rst || rst_i;
  assign uplink_scrambler_rst[2] = cfg_rw_hsch3_cfg__uplink_scrambler_rst || rst_i;

  hi_speed_ch hi_speed_ch0 (
      .clk_40fsm_i(clk40fsm_i),
      .clk_40_i(clk40_i),
      .clk_80_i(clk80_i),
      .clk_160_i(clk160_i),
      .clk_320_i(clk320_i),
      .rst_i(rst_i),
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
      .rst_i(rst_i),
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
      .rst_i(rst_i),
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

module clock_manager (
    input wire clk_i,  // 320 MHz
    input wire rst_i,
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
    if (rst_risedge) cnt <= #1 3'd0;
    else cnt <= #1 cnt + 3'd1;
  end

  assign clk320_o = !clk_i;
  assign clk160_o = !cnt[0];
  assign clk80_o = !cnt[1];
  assign clk40_o = !cnt[2];
  assign clk40fsm_o = !cnt[2];
endmodule
