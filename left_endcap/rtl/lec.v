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

  always @(posedge clk_i) begin
    if (rst_i) cnt <= #1 3'd0;
    else cnt <= #1 cnt + 3'd1;
  end

  assign clk320_o = !clk_i;
  assign clk160_o = !cnt[0];
  assign clk80_o = !cnt[1];
  assign clk40_o = !cnt[2];
  assign clk40fsm_o = !cnt[2];
endmodule
