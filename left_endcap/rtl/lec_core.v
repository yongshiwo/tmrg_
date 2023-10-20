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
**  2023/08/07 Piotr Dorosz    : Created a module from half_lec                *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps

module lec_core (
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
  // tmrg default triplicate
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

  wire lec_pmclk;
  wire lec_pmwr;
  wire t_sbb_pmrd, b_sbb_pmrd;
  wire lec_pmrd;
  assign lec_pmrd = t_sbb_pmrd || b_sbb_pmrd;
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

  reg [3:0] rst_d;
  integer j;
  // this is to keep the reset of control a bit longer than other circuits
  always @(posedge clk40fsm) begin
    rst_d[3] <= #1 rst;
    for (j = 0; j < 3; j = j + 1) begin
      rst_d[j] <= #1 rst_d[j+1];
    end
  end

  clock_manager clock_manager (
      .clk_i(GCLK),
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

  // ////////////////////////////////////////////////////////////////
  // sc_endpoint - carbon copy from mosaix_rtl/slow_control/rtl/gen/sc_lec_endpoint_inst.svh
  `include "sc_lec_endpoint_inst.svh"

  assign sc_lec_address = {4'd13, 1'b1, 3'b000, 1'b1};
  assign sc_lec_bcast_address = {4'd13, 1'b0, 3'b000, 1'b1};
  assign sc_lec_bcast_enable = 1'b0;
  assign sc_lec_clk = lec_scclk;
  assign sc_lec_rst = rst_d[0];
  assign sc_lec_wr = lec_scwr;

  wire [5:0] dagg_scrd;
  assign lec_scrd = t_sbb_scrd || b_sbb_scrd || dagg_scrd;

  // ////////////////////////////////////////////////////////////////
  // data signal definitions
  wire [5:0] hi_speed_data_p;
  wire [5:0] hi_speed_data_n;
  assign HSDATATOP_p_o = hi_speed_data_p[5:3];
  assign HSDATATOP_n_o = hi_speed_data_n[5:3];
  assign HSDATABOT_p_o = hi_speed_data_p[2:0];
  assign HSDATABOT_n_o = hi_speed_data_n[2:0];

  wire [23:0] data_from_tiles[6];
  assign data_from_tiles[0] = b_sbb_tx_data[23:0];
  assign data_from_tiles[1] = b_sbb_tx_data[47:24];
  assign data_from_tiles[2] = b_sbb_tx_data[71:48];
  assign data_from_tiles[3] = t_sbb_tx_data[23:0];
  assign data_from_tiles[4] = t_sbb_tx_data[47:24];
  assign data_from_tiles[5] = t_sbb_tx_data[71:48];

  wire [95:0] data_group[6];
  wire [95:0] data_group_routed[6];

  // ////////////////////////////////////////////////////////////////
  // lock signal definitions
  wire [5:0] gwt_psi_lock;
  wire [23:0] dagg_channel_locked[6];
  wire [143:0] dagg_lock;
  assign dagg_lock[23:0] = dagg_channel_locked[0];
  assign dagg_lock[47:24] = dagg_channel_locked[1];
  assign dagg_lock[71:48] = dagg_channel_locked[2];
  assign dagg_lock[95:72] = dagg_channel_locked[3];
  assign dagg_lock[119:96] = dagg_channel_locked[4];
  assign dagg_lock[143:120] = dagg_channel_locked[5];

  // ////////////////////////////////////////////////////////////////
  // reset signal definitions
  wire [5:0] rst_gwt_psi_from_timeout;
  wire [5:0] rst_gwt_psi_from_watchdog;
  wire [35:0] rst_dagg_from_timeout;
  wire [35:0] rst_dagg_from_watchdog;
  wire [5:0] rst_gwt_analog;
  wire [5:0] rst_gwt_digital;
  wire [5:0] rst_gwt_fifo;
  wire [35:0] rst_dagg_4channels;

  // ////////////////////////////////////////////////////////////////
  // enable signal definitions
  wire enable_watchdog_from_powerup;
  wire enable_watchdog;
  assign enable_watchdog = enable_watchdog_from_powerup && cfg_rw_timeout_wdg_cfg__watchdog_en;

  wire [23:0] enable_ch_dagg[6];

  wire [143:0] enable_ch_dagg_flat;
  assign enable_ch_dagg_flat[143:120] = enable_ch_dagg[5];
  assign enable_ch_dagg_flat[119:96] = enable_ch_dagg[4];
  assign enable_ch_dagg_flat[95:72] = enable_ch_dagg[3];
  assign enable_ch_dagg_flat[71:48] = enable_ch_dagg[2];
  assign enable_ch_dagg_flat[47:24] = enable_ch_dagg[1];
  assign enable_ch_dagg_flat[23:0] = enable_ch_dagg[0];

  wire [5:0] enable_gwt_psi;
  assign enable_gwt_psi[5] = cfg_rw_hsch6_gwt_cfg__gwt_psi_en;
  assign enable_gwt_psi[4] = cfg_rw_hsch5_gwt_cfg__gwt_psi_en;
  assign enable_gwt_psi[3] = cfg_rw_hsch4_gwt_cfg__gwt_psi_en;
  assign enable_gwt_psi[2] = cfg_rw_hsch3_gwt_cfg__gwt_psi_en;
  assign enable_gwt_psi[1] = cfg_rw_hsch2_gwt_cfg__gwt_psi_en;
  assign enable_gwt_psi[0] = cfg_rw_hsch1_gwt_cfg__gwt_psi_en;

  wire [23:0] dagg_prbs_valid[6];

  // ////////////////////////////////////////////////////////////////
  // data aggregator sc_endpoint address
  wire [7:0] dagg_addr[6];
  assign dagg_addr[5] = {4'd13, 1'b1, 3'b110, 1'b1};
  assign dagg_addr[4] = {4'd13, 1'b1, 3'b101, 1'b1};
  assign dagg_addr[3] = {4'd13, 1'b1, 3'b100, 1'b1};
  assign dagg_addr[2] = {4'd13, 1'b1, 3'b011, 1'b1};
  assign dagg_addr[1] = {4'd13, 1'b1, 3'b010, 1'b1};
  assign dagg_addr[0] = {4'd13, 1'b1, 3'b001, 1'b1};

  // ////////////////////////////////////////////////////////////////
  // high speed channel registers
  assign cfg_ro_hsch6_gwt_lock_status__lock_gwt = gwt_psi_lock[5];
  assign cfg_ro_hsch5_gwt_lock_status__lock_gwt = gwt_psi_lock[4];
  assign cfg_ro_hsch4_gwt_lock_status__lock_gwt = gwt_psi_lock[3];
  assign cfg_ro_hsch3_gwt_lock_status__lock_gwt = gwt_psi_lock[2];
  assign cfg_ro_hsch2_gwt_lock_status__lock_gwt = gwt_psi_lock[1];
  assign cfg_ro_hsch1_gwt_lock_status__lock_gwt = gwt_psi_lock[0];

  wire [5:0] hsch_uplink_scrambler_bypass;
  assign hsch_uplink_scrambler_bypass = {
    cfg_rw_hsch6_cfg__uplink_scrambler_bypass,
    cfg_rw_hsch5_cfg__uplink_scrambler_bypass,
    cfg_rw_hsch4_cfg__uplink_scrambler_bypass,
    cfg_rw_hsch3_cfg__uplink_scrambler_bypass,
    cfg_rw_hsch2_cfg__uplink_scrambler_bypass,
    cfg_rw_hsch1_cfg__uplink_scrambler_bypass
  };
  wire [5:0] hsch_uplink_scrambler_rst;
  assign hsch_uplink_scrambler_rst = {
    cfg_rw_hsch6_cfg__uplink_scrambler_rst,
    cfg_rw_hsch5_cfg__uplink_scrambler_rst,
    cfg_rw_hsch4_cfg__uplink_scrambler_rst,
    cfg_rw_hsch3_cfg__uplink_scrambler_rst,
    cfg_rw_hsch2_cfg__uplink_scrambler_rst,
    cfg_rw_hsch1_cfg__uplink_scrambler_rst
  };
  wire [5:0] hsch_uplink_fec_bypass;
  assign hsch_uplink_fec_bypass = {
    cfg_rw_hsch6_cfg__uplink_fec_bypass,
    cfg_rw_hsch5_cfg__uplink_fec_bypass,
    cfg_rw_hsch4_cfg__uplink_fec_bypass,
    cfg_rw_hsch3_cfg__uplink_fec_bypass,
    cfg_rw_hsch2_cfg__uplink_fec_bypass,
    cfg_rw_hsch1_cfg__uplink_fec_bypass
  };
  wire [5:0] hsch_uplink_interleaver_bypass;
  assign hsch_uplink_interleaver_bypass = {
    cfg_rw_hsch6_cfg__uplink_interleaver_bypass,
    cfg_rw_hsch5_cfg__uplink_interleaver_bypass,
    cfg_rw_hsch4_cfg__uplink_interleaver_bypass,
    cfg_rw_hsch3_cfg__uplink_interleaver_bypass,
    cfg_rw_hsch2_cfg__uplink_interleaver_bypass,
    cfg_rw_hsch1_cfg__uplink_interleaver_bypass
  };
  wire [5:0] hsch_gwt_startup_enable;
  assign hsch_gwt_startup_enable = {
    cfg_rw_hsch6_gwt_cfg__gwt_startup_enable,
    cfg_rw_hsch5_gwt_cfg__gwt_startup_enable,
    cfg_rw_hsch4_gwt_cfg__gwt_startup_enable,
    cfg_rw_hsch3_gwt_cfg__gwt_startup_enable,
    cfg_rw_hsch2_gwt_cfg__gwt_startup_enable,
    cfg_rw_hsch1_gwt_cfg__gwt_startup_enable
  };
  wire [3:0] hsch_uplink_test_pattern[6];
  assign hsch_uplink_test_pattern[5] = cfg_rw_hsch6_cfg__uplink_test_pattern;
  assign hsch_uplink_test_pattern[4] = cfg_rw_hsch5_cfg__uplink_test_pattern;
  assign hsch_uplink_test_pattern[3] = cfg_rw_hsch4_cfg__uplink_test_pattern;
  assign hsch_uplink_test_pattern[2] = cfg_rw_hsch3_cfg__uplink_test_pattern;
  assign hsch_uplink_test_pattern[1] = cfg_rw_hsch2_cfg__uplink_test_pattern;
  assign hsch_uplink_test_pattern[0] = cfg_rw_hsch1_cfg__uplink_test_pattern;
  wire [31:0] hsch_constant_test_pattern[6];
  assign hsch_constant_test_pattern[5] = {
    cfg_rw_hsch6_uplink_pattern_hi_cfg__constant_test_pattern,
    cfg_rw_hsch6_uplink_pattern_lo_cfg__constant_test_pattern
  };
  assign hsch_constant_test_pattern[4] = {
    cfg_rw_hsch5_uplink_pattern_hi_cfg__constant_test_pattern,
    cfg_rw_hsch5_uplink_pattern_lo_cfg__constant_test_pattern
  };
  assign hsch_constant_test_pattern[3] = {
    cfg_rw_hsch4_uplink_pattern_hi_cfg__constant_test_pattern,
    cfg_rw_hsch4_uplink_pattern_lo_cfg__constant_test_pattern
  };
  assign hsch_constant_test_pattern[2] = {
    cfg_rw_hsch3_uplink_pattern_hi_cfg__constant_test_pattern,
    cfg_rw_hsch3_uplink_pattern_lo_cfg__constant_test_pattern
  };
  assign hsch_constant_test_pattern[1] = {
    cfg_rw_hsch2_uplink_pattern_hi_cfg__constant_test_pattern,
    cfg_rw_hsch2_uplink_pattern_lo_cfg__constant_test_pattern
  };
  assign hsch_constant_test_pattern[0] = {
    cfg_rw_hsch1_uplink_pattern_hi_cfg__constant_test_pattern,
    cfg_rw_hsch1_uplink_pattern_lo_cfg__constant_test_pattern
  };
  wire [5:0] hsch_gwt_dll_thr[6];
  assign hsch_gwt_dll_thr[5] = cfg_rw_hsch6_gwt_cfg__dll_lock_threshold;
  assign hsch_gwt_dll_thr[4] = cfg_rw_hsch5_gwt_cfg__dll_lock_threshold;
  assign hsch_gwt_dll_thr[3] = cfg_rw_hsch4_gwt_cfg__dll_lock_threshold;
  assign hsch_gwt_dll_thr[2] = cfg_rw_hsch3_gwt_cfg__dll_lock_threshold;
  assign hsch_gwt_dll_thr[1] = cfg_rw_hsch2_gwt_cfg__dll_lock_threshold;
  assign hsch_gwt_dll_thr[0] = cfg_rw_hsch1_gwt_cfg__dll_lock_threshold;
  wire [1:0] hsch_gwt_dll_cnt_select[6];
  assign hsch_gwt_dll_cnt_select[5] = cfg_rw_hsch6_gwt_cfg__dll_confirm_count_select;
  assign hsch_gwt_dll_cnt_select[4] = cfg_rw_hsch5_gwt_cfg__dll_confirm_count_select;
  assign hsch_gwt_dll_cnt_select[3] = cfg_rw_hsch4_gwt_cfg__dll_confirm_count_select;
  assign hsch_gwt_dll_cnt_select[2] = cfg_rw_hsch3_gwt_cfg__dll_confirm_count_select;
  assign hsch_gwt_dll_cnt_select[1] = cfg_rw_hsch2_gwt_cfg__dll_confirm_count_select;
  assign hsch_gwt_dll_cnt_select[0] = cfg_rw_hsch1_gwt_cfg__dll_confirm_count_select;


  data_router data_router (
      .group0_mux_i (cfg_rw_data_router_4_0_cfg__mux0),
      .group1_mux_i (cfg_rw_data_router_4_0_cfg__mux1),
      .group2_mux_i (cfg_rw_data_router_4_0_cfg__mux2),
      .group3_mux_i (cfg_rw_data_router_4_0_cfg__mux3),
      .group4_mux_i (cfg_rw_data_router_4_0_cfg__mux4),
      .group5_mux_i (cfg_rw_data_router_5_cfg__mux5),
      .data_group0_i(data_group[0]),
      .data_group1_i(data_group[1]),
      .data_group2_i(data_group[2]),
      .data_group3_i(data_group[3]),
      .data_group4_i(data_group[4]),
      .data_group5_i(data_group[5]),
      .data_group0_o(data_group_routed[0]),
      .data_group1_o(data_group_routed[1]),
      .data_group2_o(data_group_routed[2]),
      .data_group3_o(data_group_routed[3]),
      .data_group4_o(data_group_routed[4]),
      .data_group5_o(data_group_routed[5])
  );

  wire [5:0] clk40_array = {6{clk40}};
  wire [5:0] clk40fsm_array = {6{clk40fsm}};
  wire [5:0] clk80_array = {6{clk80}};
  wire [5:0] clk160_array = {6{clk160}};
  wire [5:0] clk320_array = {6{clk320}};


  genvar i;
  generate
    for (i = 0; i < 6; i = i + 1) begin : gen_daggr
      data_aggregator daggr (
          .clk_40fsm_i(clk40fsm_array[i]),
          .clk_40_i(clk40_array[i]),
          .clk_80_i(clk80_array[i]),
          .clk_160_i(clk160_array[i]),
          .sc_clk_i(lec_scclk),
          .sc_rst_i(rst_d[0]),
          .sc_wr_i(lec_scwr),
          .sc_rd_o(dagg_scrd[i]),
          .sc_addr_i(dagg_addr[i]),
          .data_i(data_from_tiles[i]),
          .data_aligned_o(data_group[i]),
          .reset_channels_i(rst_dagg_4channels[i*6+:6]),
          .enable_channel_o(enable_ch_dagg[i]),
          .channel_locked_o(dagg_channel_locked[i]),
          .prbs_valid_o(dagg_prbs_valid[i])  // need to be assigned
      );
    end
  endgenerate

  generate
    for (i = 0; i < 6; i = i + 1) begin : gen_hsch
      hi_speed_channel hsch (
          .clk_40fsm_i(clk40fsm_array[i]),
          .clk_40_i(clk40_array[i]),
          .clk_80_i(clk80_array[i]),
          .clk_160_i(clk160_array[i]),
          .clk_320_i(clk320_array[i]),
          .rst_gwt_analog_i(rst_gwt_analog[i]),
          .rst_gwt_digital_i(rst_gwt_digital[i]),
          .rst_gwt_fifo_i(rst_gwt_fifo[i]),
          .data_aligned_i(data_group_routed[i]),
          .data_o(hi_speed_data_p[i]),
          .data_bar_o(hi_speed_data_n[i]),
          .sc_uplink_scrambler_bypass_i(hsch_uplink_scrambler_bypass[i]),
          .sc_uplink_scrambler_reset_i(hsch_uplink_scrambler_rst[i]),
          .sc_uplink_fec_bypass_i(hsch_uplink_fec_bypass[i]),
          .sc_uplink_interleaver_bypass_i(hsch_uplink_interleaver_bypass[i]),
          .sc_uplink_test_pattern_i(hsch_uplink_test_pattern[i]),
          .sc_uplink_constant_test_pattern_i(hsch_constant_test_pattern[i]),
          .sc_gwt_psi_enable_i(enable_gwt_psi[i]),
          .sc_dll_lock_threshold_i(hsch_gwt_dll_thr[i]),
          .sc_dll_confirm_count_select_i(hsch_gwt_dll_cnt_select[i]),
          .sc_startup_enable_i(hsch_gwt_startup_enable[i]),
          .sc_gwt_dll_locked_o(gwt_psi_lock[i])
      );
    end
  endgenerate

  timeout_manager timeout_manager (
      .clk_i(clk40fsm),
      .rst_i(rst),
      .enable_i(cfg_rw_timeout_wdg_cfg__timeout_en),
      .lock_gwt_psi_i(gwt_psi_lock),
      .enable_gwt_psi_i(enable_gwt_psi),
      .lock_dagg_i(dagg_lock),
      .enable_channel_dagg_i(enable_ch_dagg_flat),
      .count_gwt_psi_i(cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_gwt),
      .count_dagg_i(cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg),
      .rst_gwt_psi_o(rst_gwt_psi_from_timeout),
      .rst_dagg_4channels_o(rst_dagg_from_timeout)
  );

  watchdog watchdog (
      .clk_i(clk40fsm),
      .rst_i(rst),
      .enable_i(enable_watchdog),
      .lock_gwt_psi_i(gwt_psi_lock),
      .enable_gwt_psi_i(enable_gwt_psi),
      .lock_dagg_i(dagg_lock),
      .enable_channel_dagg_i(enable_ch_dagg_flat),
      .rst_gwt_psi_o(rst_gwt_psi_from_watchdog),
      .rst_dagg_4channels_o(rst_dagg_from_watchdog)
  );

  powerup_manager powerup_manager (
      .clk_i(clk40fsm),
      .rst_i(rst),
      .lock_gwt_psi_i(gwt_psi_lock),
      .enable_gwt_psi_i(enable_gwt_psi),
      .lock_dagg_i(dagg_lock),
      .enable_channel_dagg_i(enable_ch_dagg_flat),
      .enable_watchdog_o(enable_watchdog_from_powerup),
      .wdg_rst_gwt_psi_i(rst_gwt_psi_from_watchdog),
      .wdg_rst_dagg_4channels_i(rst_dagg_from_watchdog),
      .tio_rst_gwt_psi_i(rst_gwt_psi_from_timeout),
      .tio_rst_dagg_4channels_i(rst_dagg_from_timeout),
      .rst_gwt_analog_o(rst_gwt_analog),
      .rst_gwt_digital_o(rst_gwt_digital),
      .rst_gwt_fifo_o(rst_gwt_fifo),
      .rst_dagg_4channels_o(rst_dagg_4channels)
  );


endmodule

module clock_manager (
    input wire clk_i,  // 320 MHz
    output wire clk40fsm_o,
    output wire clk40_o,
    output wire clk80_o,
    output wire clk160_o,
    output wire clk320_o
);

  reg [2:0] cnt;

  // synopsys translate_off
  initial begin
    cnt = $urandom();
  end
  // synopsys translate_on


  always @(posedge clk_i) begin
    cnt <= #1 cnt + 3'd1;
  end

  assign clk320_o = !clk_i;
  assign clk160_o = !cnt[0];
  assign clk80_o = !cnt[1];
  assign clk40_o = !cnt[2];
  assign clk40fsm_o = !cnt[2];
endmodule
