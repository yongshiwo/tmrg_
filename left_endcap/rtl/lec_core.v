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

module lec_core (
    output wire [3:0] HSDATATOP_p_o,
    output wire [3:0] HSDATATOP_n_o,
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
    output wire [3:0] HSDATABOT_p_o,
    output wire [3:0] HSDATABOT_n_o,

    // top mosaix connections
    output wire [ 4:0] t_sbb_addr_o,              // static address, all tie-lows
    output wire        t_sbb_clk_p_o,             // 160 MHz clock, differential
    output wire        t_sbb_clk_n_o,             // 160 MHz clock, differential
    input  wire [71:0] t_sbb_tx_data_p_i,         // 72 160Mbps link
    input  wire [71:0] t_sbb_tx_data_n_i,         // 72 160Mbps link
    output wire        t_sc_rst_o,                // quasi-static, reset
    output wire        t_sc_sync_o,               // very slow clock (>1us), async
    output wire        t_sc_wr_o,                 // slow control write, 2.5 Mbps
    input  wire        t_sc_rd_i,                 // slow control read
    output wire        t_srv_sr_rst_o,            // services controller shift register
    output wire        t_srv_sr_clk_o,            // services controller shift register
    output wire        t_srv_sr_sel_o,            // services controller shift register
    output wire [ 1:0] t_srv_sr_ctr_o,            // services controller shift register
    output wire        t_srv_sr_data_from_lec_o,  // services controller shift register
    input  wire        t_srv_sr_data_from_rec_i,  // services controller shift register
    inout  wire        t_ubias_mon_volt_mon_io,   // global monitoring for ubias
    inout  wire        t_ubias_mon_curr_mon_io,   // global monitoring for ubias


    // bottom mosaix connections
    output wire [ 4:0] b_sbb_addr_o,              // static address, all tie-lows
    output wire        b_sbb_clk_p_o,             // 160 MHz clock, differential
    output wire        b_sbb_clk_n_o,             // 160 MHz clock, differential
    input  wire [71:0] b_sbb_tx_data_p_i,         // 72 160Mbps link
    input  wire [71:0] b_sbb_tx_data_n_i,         // 72 160Mbps link
    output wire        b_sc_rst_o,                // quasi-static, reset
    output wire        b_sc_sync_o,               // very slow clock (>1us), async
    output wire        b_sc_wr_o,                 // slow control write, 2.5 Mbps
    input  wire        b_sc_rd_i,                 // slow control read
    output wire        b_srv_sr_rst_o,            // services controller shift register
    output wire        b_srv_sr_clk_o,            // services controller shift register
    output wire        b_srv_sr_sel_o,            // services controller shift register
    output wire [ 1:0] b_srv_sr_ctr_o,            // services controller shift register
    output wire        b_srv_sr_data_from_lec_o,  // services controller shift register
    input  wire        b_srv_sr_data_from_rec_i,  // services controller shift register
    inout  wire        b_ubias_mon_volt_mon_io,   // global monitoring for ubias
    inout  wire        b_ubias_mon_curr_mon_io    // global monitoring for ubias
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default triplicate
  // tmrg do_not_triplicate HSDATATOP_p_o HSDATATOP_n_o HSDATABOT_p_o HSDATABOT_n_o
  // tmrg do_not_triplicate PMWR_p_i PMWR_n_i PMRD_p_o PMRD_n_o GCLK_p_i GCLK_n_i GRSTB_p_i GRSTB_n_i SYNC_p_i SYNC_n_i SCWR_p_i SCWR_n_i SCRD_p_o SCRD_n_o
  // tmrg do_not_triplicate t_sbb_addr_o t_sbb_clk_p_o t_sbb_clk_n_o t_sbb_tx_data_p_i t_sbb_tx_data_n_i
  // tmrg do_not_triplicate t_sc_rst_o t_sc_sync_o t_sc_wr_o t_sc_rd_i t_srv_sr_data_from_lec_o t_srv_sr_data_from_rec_i
  // tmrg do_not_triplicate t_srv_sr_rst_o t_srv_sr_clk_o t_srv_sr_sel_o t_srv_sr_ctr_o t_ubias_mon_volt_mon_io t_ubias_mon_curr_mon_io
  // tmrg do_not_triplicate b_sbb_addr_o b_sbb_clk_p_o b_sbb_clk_n_o b_sbb_tx_data_p_i b_sbb_tx_data_n_i
  // tmrg do_not_triplicate b_sc_rst_o b_sc_sync_o b_sc_wr_o b_sc_rd_i b_srv_sr_data_from_lec_o b_srv_sr_data_from_rec_i
  // tmrg do_not_triplicate b_srv_sr_rst_o b_srv_sr_clk_o b_srv_sr_sel_o b_srv_sr_ctr_o b_ubias_mon_volt_mon_io b_ubias_mon_curr_mon_io
  // -------------------------------------------------------------------------- //

  assign t_sbb_addr_o = 5'b0_0000;
  assign b_sbb_addr_o = 5'b0_0000;

  // ////////////////////////////////////////////////////////////////
  // LEC interfaces, diff2se and se2diff
  wire PMWR;
  wire PMRD;
  wire GCLK;
  wire GRST;
  wire SYNC;
  wire SCWR;
  wire SCRD;
  wire lec_sc_wr;
  wire sbb_clk;
  wire [71:0] t_sbb_tx_data;
  wire [71:0] b_sbb_tx_data;

  lec_pads_interfaces_wrapper lec_pads_interfaces_wrapper (
      //DIFF global pins
      .PMWR_p_i (PMWR_p_i),
      .PMWR_n_i (PMWR_n_i),
      .PMRD_p_o (PMRD_p_o),
      .PMRD_n_o (PMRD_n_o),
      .GCLK_p_i (GCLK_p_i),
      .GCLK_n_i (GCLK_n_i),
      .GRSTB_p_i(GRSTB_p_i),
      .GRSTB_n_i(GRSTB_n_i),
      .SYNC_p_i (SYNC_p_i),
      .SYNC_n_i (SYNC_n_i),
      .SCWR_p_i (SCWR_p_i),
      .SCWR_n_i (SCWR_n_i),
      .SCRD_p_o (SCRD_p_o),
      .SCRD_n_o (SCRD_n_o),

      //SE global pins
      .PMWR_o(PMWR),
      .PMRD_i(PMRD),
      .GCLK_o(GCLK),
      .GRST_o(GRST),
      .SYNC_o(SYNC),
      .SCWR_o(SCWR),
      .SCRD_i(SCRD)
  );

  lec_sbb_interfaces_wrapper lec_sbb_interfaces_wrapper (
      //DIFF
      .t_sbb_clk_p_o(t_sbb_clk_p_o),
      .t_sbb_clk_n_o(t_sbb_clk_n_o),
      .t_sbb_tx_data_p_i(t_sbb_tx_data_p_i),
      .t_sbb_tx_data_n_i(t_sbb_tx_data_n_i),
      .b_sbb_clk_p_o(b_sbb_clk_p_o),
      .b_sbb_clk_n_o(b_sbb_clk_n_o),
      .b_sbb_tx_data_p_i(b_sbb_tx_data_p_i),
      .b_sbb_tx_data_n_i(b_sbb_tx_data_n_i),

      //SE
      .sbb_clk_i(sbb_clk),
      .t_sbb_tx_data_o(t_sbb_tx_data),
      .b_sbb_tx_data_o(b_sbb_tx_data)
  );

  //////////////////////////////////////////////////////////////////
  // clock divider
  wire clk20, clk40fsm, clk40, clk80, clk160, clk320;

  clock_manager clock_manager (
      .clk_i(GCLK),
      .clk20timeout_o(clk20),
      .clk40fsm_o(clk40fsm),
      .clk40_o(clk40),
      .clk80_o(clk80),
      .clk160_o(clk160),
      .clk320_o(clk320)
  );

  assign sbb_clk = clk160;

  //////////////////////////////////////////////////////////////////
  // reset control
  wire rst;

  reset_sync reset_sync (  //async reset sync release
      .clk_i(GCLK),
      .async_reset_i(GRST),
      .sync_reset_o(rst)
  );

  reg [3:0] rst_d;
  integer j;
  // this is to keep the reset of control a bit longer than other circuits
  always @(posedge clk40fsm) begin
    rst_d[3] <= rst;
    for (j = 0; j < 3; j = j + 1) begin
      rst_d[j] <= rst_d[j+1];
    end
  end

  //////////////////////////////////////////////////////////////////
  // slow control definitions
  wire [7:0] sc_hsch_rd;
  wire sc_clk;

  // ////////////////////////////////////////////////////////////////
  // sc_endpoint - carbon copy from mosaix_rtl/slow_control/rtl/gen/sc_lec_endpoint_inst.svh
  `include "sc_lec_endpoint_inst.svh"

  assign sc_lec_endpoint_address = 8'b1110_0000;
  assign sc_lec_endpoint_bcast_address = 8'h0;  //ignored since sc_lec_endpoint_bcast_enable == 0
  assign sc_lec_endpoint_bcast_address_mask = 8'h0; //ignored since sc_lec_endpoint_bcast_enable == 0
  assign sc_lec_endpoint_bcast_enable = 1'b0;
  assign sc_lec_clk = sc_clk;
  assign sc_lec_rst = rst;
  assign sc_lec_wr = lec_sc_wr;

  //////////////////////////////////////////////////////////////////
  // services controller and core slow control wrapper
  sc_srv_wrapper sc_srv_wrapper (
      .sc_srv_rst_i(GRST),
      .sc_srv_clk_i(clk160),
      .sc_srv_sync_i(SYNC),
      .sc_wr_i(SCWR),
      .sc_rd_o(SCRD),
      .srv_wr_i(PMWR),
      .srv_rd_o(PMRD),
      .sc_clk_o(sc_clk),
      .sc_wr_o(lec_sc_wr),
      .lec_hsch_sc_rd_i(sc_hsch_rd),
      .lec_sc_rd_i(sc_lec_rd),
      .t_sc_rst_o(t_sc_rst_o),
      .t_sc_sync_o(t_sc_sync_o),
      .t_sc_wr_o(t_sc_wr_o),
      .t_sc_rd_i(t_sc_rd_i),
      .t_srv_sr_rst_o(t_srv_sr_rst_o),
      .t_srv_sr_clk_o(t_srv_sr_clk_o),
      .t_srv_sr_sel_o(t_srv_sr_sel_o),
      .t_srv_sr_ctr_o(t_srv_sr_ctr_o),
      .t_srv_sr_data_from_lec_o(t_srv_sr_data_from_lec_o),
      .t_srv_sr_data_from_rec_i(t_srv_sr_data_from_rec_i),
      .b_sc_rst_o(b_sc_rst_o),
      .b_sc_sync_o(b_sc_sync_o),
      .b_sc_wr_o(b_sc_wr_o),
      .b_sc_rd_i(b_sc_rd_i),
      .b_srv_sr_rst_o(b_srv_sr_rst_o),
      .b_srv_sr_clk_o(b_srv_sr_clk_o),
      .b_srv_sr_sel_o(b_srv_sr_sel_o),
      .b_srv_sr_ctr_o(b_srv_sr_ctr_o),
      .b_srv_sr_data_from_lec_o(b_srv_sr_data_from_lec_o),
      .b_srv_sr_data_from_rec_i(b_srv_sr_data_from_rec_i)
  );

  // ////////////////////////////////////////////////////////////////
  // data signal definitions
  wire [7:0] hi_speed_data_p;
  wire [7:0] hi_speed_data_n;
  assign HSDATATOP_p_o = hi_speed_data_p[7:4];
  assign HSDATATOP_n_o = hi_speed_data_n[7:4];
  assign HSDATABOT_p_o = hi_speed_data_p[3:0];
  assign HSDATABOT_n_o = hi_speed_data_n[3:0];

  wire [23:0] data_from_tiles[6];
  assign data_from_tiles[0] = b_sbb_tx_data[23:0];
  assign data_from_tiles[1] = b_sbb_tx_data[47:24];
  assign data_from_tiles[2] = b_sbb_tx_data[71:48];
  assign data_from_tiles[3] = t_sbb_tx_data[23:0];
  assign data_from_tiles[4] = t_sbb_tx_data[47:24];
  assign data_from_tiles[5] = t_sbb_tx_data[71:48];

  wire [95:0] data_group[6];
  wire [191:0] data_group_routed[8];

  // ////////////////////////////////////////////////////////////////
  // enable signal definitions
  wire [23:0] dagg_prbs_error[6];
  assign {cfg_ro_prbs_error_144_129_status__ch16, cfg_ro_prbs_error_128_113_status__ch16[15:8]} = dagg_prbs_error[5];
  assign {cfg_ro_prbs_error_128_113_status__ch16[7:0], cfg_ro_prbs_error_112_97_status__ch16} = dagg_prbs_error[4];
  assign {cfg_ro_prbs_error_96_81_status__ch16, cfg_ro_prbs_error_80_65_status__ch16[15:8]} = dagg_prbs_error[3];
  assign {cfg_ro_prbs_error_80_65_status__ch16[7:0], cfg_ro_prbs_error_64_49_status__ch16} = dagg_prbs_error[2];
  assign {cfg_ro_prbs_error_48_33_status__ch16, cfg_ro_prbs_error_32_17_status__ch16[15:8]} = dagg_prbs_error[1];
  assign {cfg_ro_prbs_error_32_17_status__ch16[7:0], cfg_ro_prbs_error_16_1_status__ch16} = dagg_prbs_error[0];

  wire [23:0] dagg_prbs_valid[6];
  assign {cfg_ro_prbs_valid_144_129_status__ch16, cfg_ro_prbs_valid_128_113_status__ch16[15:8]} = dagg_prbs_valid[5];
  assign {cfg_ro_prbs_valid_128_113_status__ch16[7:0], cfg_ro_prbs_valid_112_97_status__ch16} = dagg_prbs_valid[4];
  assign {cfg_ro_prbs_valid_96_81_status__ch16, cfg_ro_prbs_valid_80_65_status__ch16[15:8]} = dagg_prbs_valid[3];
  assign {cfg_ro_prbs_valid_80_65_status__ch16[7:0], cfg_ro_prbs_valid_64_49_status__ch16} = dagg_prbs_valid[2];
  assign {cfg_ro_prbs_valid_48_33_status__ch16, cfg_ro_prbs_valid_32_17_status__ch16[15:8]} = dagg_prbs_valid[1];
  assign {cfg_ro_prbs_valid_32_17_status__ch16[7:0], cfg_ro_prbs_valid_16_1_status__ch16} = dagg_prbs_valid[0];

  wire [23:0] dagg_prbs_on[6];
  assign dagg_prbs_on[5] = {
    cfg_rw_prbs_144_129_cfg__prbs_on, cfg_rw_prbs_128_113_cfg__prbs_on[15:8]
  };
  assign dagg_prbs_on[4] = {cfg_rw_prbs_128_113_cfg__prbs_on[7:0], cfg_rw_prbs_112_97_cfg__prbs_on};
  assign dagg_prbs_on[3] = {cfg_rw_prbs_96_81_cfg__prbs_on, cfg_rw_prbs_80_65_cfg__prbs_on[15:8]};
  assign dagg_prbs_on[2] = {cfg_rw_prbs_80_65_cfg__prbs_on[7:0], cfg_rw_prbs_64_49_cfg__prbs_on};
  assign dagg_prbs_on[1] = {cfg_rw_prbs_48_33_cfg__prbs_on, cfg_rw_prbs_32_17_cfg__prbs_on[15:8]};
  assign dagg_prbs_on[0] = {cfg_rw_prbs_32_17_cfg__prbs_on[7:0], cfg_rw_prbs_16_1_cfg__prbs_on};

  // ////////////////////////////////////////////////////////////////
  // high speed channel sc_endpoint address
  wire [7:0] hsch_addr[8];
  assign hsch_addr[7] = {4'b1111, 4'd8};
  assign hsch_addr[6] = {4'b1111, 4'd7};
  assign hsch_addr[5] = {4'b1111, 4'd6};
  assign hsch_addr[4] = {4'b1111, 4'd5};
  assign hsch_addr[3] = {4'b1111, 4'd4};
  assign hsch_addr[2] = {4'b1111, 4'd3};
  assign hsch_addr[1] = {4'b1111, 4'd2};
  assign hsch_addr[0] = {4'b1111, 4'd1};

  //////////////////////////////////////////////////////////////////
  wire [7:0] clk40_array = {8{clk40}};
  wire [7:0] clk40fsm_array = {8{clk40fsm}};
  wire [7:0] clk80_array = {8{clk80}};
  wire [7:0] clk160_array = {8{clk160}};
  wire [7:0] clk320_array = {8{clk320}};

  genvar i;
  generate
    for (i = 0; i < 6; i = i + 1) begin : gen_daggr
      data_aggregator daggr (
          .clk_40_i(clk40_array[i]),
          .clk_80_i(clk80_array[i]),
          .clk_160_i(clk160_array[i]),
          .data_i(data_from_tiles[i]),
          .data_o(data_group[i]),
          .prbs_rst_i(rst),
          .prbs_cnt_i(cfg_rw_prbs_cfg__prbs_cnt),
          .prbs_on_i(dagg_prbs_on[i]),
          .prbs_error_o(dagg_prbs_error[i]),
          .prbs_valid_o(dagg_prbs_valid[i])
      );
    end
  endgenerate

  data_router data_router (
      .mux_80Mbs_2bit_i (cfg_rw_data_router_cfg__mux_80Mbs_2bit),
      .mux_40Mbs_1bit_i (cfg_rw_data_router_cfg__mux_40Mbs_1bit),
      .sbb_data_rate_i  (cfg_rw_data_router_cfg__sbb_data_rate),
      .uplink_mode_10G_i(cfg_rw_data_router_cfg__uplink_mode_10G),
      .mux_10G_uplink0_i(cfg_rw_data_router_10G_mode_mux_cfg__uplink0),
      .mux_10G_uplink1_i(cfg_rw_data_router_10G_mode_mux_cfg__uplink1),
      .mux_10G_uplink2_i(cfg_rw_data_router_10G_mode_mux_cfg__uplink2),
      .mux_10G_uplink3_i(cfg_rw_data_router_10G_mode_mux_cfg__uplink3),
      .mux_10G_uplink4_i(cfg_rw_data_router_10G_mode_mux_cfg__uplink4),
      .mux_10G_uplink5_i(cfg_rw_data_router_10G_mode_mux_cfg__uplink5),
      .mux_10G_uplink6_i(cfg_rw_data_router_10G_mode_mux_cfg__uplink6),
      .mux_10G_uplink7_i(cfg_rw_data_router_10G_mode_mux_cfg__uplink7),
      .mux_5G_uplink0_i (cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink0),
      .mux_5G_uplink1_i (cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink1),
      .mux_5G_uplink2_i (cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink2),
      .mux_5G_uplink3_i (cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink3),
      .mux_5G_uplink4_i (cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink4),
      .mux_5G_uplink5_i (cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink5),
      .mux_5G_uplink6_i (cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink6),
      .mux_5G_uplink7_i (cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink7),

      .data_raw0_i(data_group[0]),
      .data_raw1_i(data_group[1]),
      .data_raw2_i(data_group[2]),
      .data_raw3_i(data_group[3]),
      .data_raw4_i(data_group[4]),
      .data_raw5_i(data_group[5]),

      .data_uplink0_o(data_group_routed[0]),
      .data_uplink1_o(data_group_routed[1]),
      .data_uplink2_o(data_group_routed[2]),
      .data_uplink3_o(data_group_routed[3]),
      .data_uplink4_o(data_group_routed[4]),
      .data_uplink5_o(data_group_routed[5]),
      .data_uplink6_o(data_group_routed[6]),
      .data_uplink7_o(data_group_routed[7])
  );

  generate
    for (i = 0; i < 8; i = i + 1) begin : gen_hsch
      high_speed_channel hsch (
          .clk_40fsm_i(clk40fsm_array[i]),
          .clk_40_i(clk40_array[i]),
          .clk_80_i(clk80_array[i]),
          .clk_160_i(clk160_array[i]),
          .clk_320_i(clk320_array[i]),
          .rst_i(rst),
          .data_i(data_group_routed[i]),
          .data_o(hi_speed_data_p[i]),
          .data_bar_o(hi_speed_data_n[i]),
          .sc_clk_i(sc_clk),
          .sc_rst_i(rst),
          .sc_wr_i(lec_sc_wr),
          .sc_rd_o(sc_hsch_rd[i]),
          .sc_addr_i(hsch_addr[i])
      );
    end
  endgenerate

endmodule
