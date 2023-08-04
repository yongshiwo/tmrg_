/* *****************************************************************************
 *  MOSAIX                                                                     *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                *
 *  www.cern.ch/mosaix                                                         *
 *                                                                             *
 *  This IP block is free for HEP experiments and other scientific research    *
 *  purposes. Commercial exploitation of a chip containing the IP is not       *
 *  permitted.  You can not redistribute the IP without written permission     *
 *  from the authors. Any modifications of the IP have to be communicated back *
 *  to the authors. The use of the IP should be acknowledged in publications,  *
 *  public presentations, user manual, and other documents.                    *
 *                                                                             *
 *  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
 *  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
 *  FOR A PARTICULAR PURPOSE.                                                  *
 *                                                                             *
 *                                                                             *
 *  History:                                                                   *
 *  2023/08/03 Pedro Leitao    : Created                                       *
 *                                                                             *
 ******************************************************************************/

`timescale 1ps / 1ps
module mosaix (
    // LEC IOs. Need to understand how to include power aware RTL simulations
    // Power IOs:
    //   - PSUB
    //   - GAVDD
    //   - GAVSS
    //   - GDVDD
    //   - GDVSS
    //   - LAVDD
    //   - LAVSS
    //   - LDVDD
    //   - LDVSS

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

    // tile IOs. Need to understand how to include power aware RTL simulations
    // For the moment:
    //  - We assume no functional pads on the long edge due to spacing constraints;
    //  - Only analog pads will be placed to monitor the power grid IRdrop and the unit bias
    // Power IOs:
    //   - PSUB
    //   - GAVDD
    //   - GAVSS
    //   - GDVDD
    //   - GDVSS
    //   - LAVDD
    //   - LAVSS
    //   - LDVDD
    //   - LDVSS

    inout wire [12*6-1:0] TOP_AUXPAD_IMON_io,
    inout wire [12*6-1:0] TOP_AUXPAD_VMON_io,
    inout wire [12*6-1:0] TOP_AUXPAD_VREF_io,
    inout wire [12*6-1:0] BOT_AUXPAD_IMON_io,
    inout wire [12*6-1:0] BOT_AUXPAD_VMON_io,
    inout wire [12*6-1:0] BOT_AUXPAD_VREF_io
);

  // wire definition
  wire [12:0] t_sbb_addr_o_p;
  wire [12:0] t_sbb_addr_i_p;
  wire [12:0] t_sbb_addr_i_n;
  wire [12:0] t_sbb_addr_o_n;
  wire [12:0] t_sbb_clk_i_p;
  wire [12:0] t_sbb_clk_i_n;
  wire [12:0] t_sbb_clk_o_p;
  wire [12:0] t_sbb_clk_o_n;
  wire [12:0] t_sbb_rst_bar_i_p;
  wire [12:0] t_sbb_rst_bar_i_n;
  wire [12:0] t_sbb_rst_bar_o_p;
  wire [12:0] t_sbb_rst_bar_o_n;
  wire [12:0] t_sbb_sync_i_p;
  wire [12:0] t_sbb_sync_i_n;
  wire [12:0] t_sbb_sync_o_p;
  wire [12:0] t_sbb_sync_o_n;
  wire [12:0] t_sbb_scclk_i_p;
  wire [12:0] t_sbb_scclk_i_n;
  wire [12:0] t_sbb_scclk_o_p;
  wire [12:0] t_sbb_scclk_o_n;
  wire [12:0] t_sbb_scwr_i_p;
  wire [12:0] t_sbb_scwr_i_n;
  wire [12:0] t_sbb_scwr_o_p;
  wire [12:0] t_sbb_scwr_o_n;
  wire [12:0] t_sbb_scrd_o_p;
  wire [12:0] t_sbb_scrd_o_n;
  wire [12:0] t_sbb_scrd_i_p;
  wire [12:0] t_sbb_scrd_i_n;
  wire [12:0] t_sbb_tx_data_o_p;
  wire [12:0] t_sbb_tx_data_o_n;
  wire [12:0] t_sbb_tx_data_i_p;
  wire [12:0] t_sbb_tx_data_i_n;
  wire [12:0] t_sbb_pmaddr_i_p;
  wire [12:0] t_sbb_pmaddr_i_n;
  wire [12:0] t_sbb_pmaddr_o_p;
  wire [12:0] t_sbb_pmaddr_o_n;
  wire [12:0] t_sbb_pmclk_i_p;
  wire [12:0] t_sbb_pmclk_i_n;
  wire [12:0] t_sbb_pmclk_o_p;
  wire [12:0] t_sbb_pmclk_o_n;
  wire [12:0] t_sbb_pmrstb_i_p;
  wire [12:0] t_sbb_pmrstb_i_n;
  wire [12:0] t_sbb_pmrstb_o_p;
  wire [12:0] t_sbb_pmrstb_o_n;
  wire [12:0] t_sbb_pmwr_i_p;
  wire [12:0] t_sbb_pmwr_i_n;
  wire [12:0] t_sbb_pmwr_o_p;
  wire [12:0] t_sbb_pmwr_o_n;
  wire [12:0] t_sbb_pmrd_o_p;
  wire [12:0] t_sbb_pmrd_o_n;
  wire [12:0] t_sbb_pmrd_i_p;
  wire [12:0] t_sbb_pmrd_i_n;
  wire [12:0] b_sbb_addr_i_p;
  wire [12:0] b_sbb_addr_i_n;
  wire [12:0] b_sbb_addr_o_p;
  wire [12:0] b_sbb_addr_o_n;
  wire [12:0] b_sbb_clk_i_p;
  wire [12:0] b_sbb_clk_i_n;
  wire [12:0] b_sbb_clk_o_p;
  wire [12:0] b_sbb_clk_o_n;
  wire [12:0] b_sbb_rst_bar_i_p;
  wire [12:0] b_sbb_rst_bar_i_n;
  wire [12:0] b_sbb_rst_bar_o_p;
  wire [12:0] b_sbb_rst_bar_o_n;
  wire [12:0] b_sbb_sync_i_p;
  wire [12:0] b_sbb_sync_i_n;
  wire [12:0] b_sbb_sync_o_p;
  wire [12:0] b_sbb_sync_o_n;
  wire [12:0] b_sbb_scclk_i_p;
  wire [12:0] b_sbb_scclk_i_n;
  wire [12:0] b_sbb_scclk_o_p;
  wire [12:0] b_sbb_scclk_o_n;
  wire [12:0] b_sbb_scwr_i_p;
  wire [12:0] b_sbb_scwr_i_n;
  wire [12:0] b_sbb_scwr_o_p;
  wire [12:0] b_sbb_scwr_o_n;
  wire [12:0] b_sbb_scrd_o_p;
  wire [12:0] b_sbb_scrd_o_n;
  wire [12:0] b_sbb_scrd_i_p;
  wire [12:0] b_sbb_scrd_i_n;
  wire [12:0] b_sbb_tx_data_o_p;
  wire [12:0] b_sbb_tx_data_o_n;
  wire [12:0] b_sbb_tx_data_i_p;
  wire [12:0] b_sbb_tx_data_i_n;
  wire [12:0] b_sbb_pmclk_i_p;
  wire [12:0] b_sbb_pmclk_i_n;
  wire [12:0] b_sbb_pmclk_o_p;
  wire [12:0] b_sbb_pmclk_o_n;
  wire [12:0] b_sbb_pmrstb_i_p;
  wire [12:0] b_sbb_pmrstb_i_n;
  wire [12:0] b_sbb_pmrstb_o_p;
  wire [12:0] b_sbb_pmrstb_o_n;
  wire [12:0] b_sbb_pmwr_i_p;
  wire [12:0] b_sbb_pmwr_i_n;
  wire [12:0] b_sbb_pmwr_o_p;
  wire [12:0] b_sbb_pmwr_o_n;
  wire [12:0] b_sbb_pmrd_o_p;
  wire [12:0] b_sbb_pmrd_o_n;
  wire [12:0] b_sbb_pmrd_i_p;
  wire [12:0] b_sbb_pmrd_i_n;
  wire [12:0] b_sbb_pmaddr_i_p;
  wire [12:0] b_sbb_pmaddr_i_n;
  wire [12:0] b_sbb_pmaddr_o_p;
  wire [12:0] b_sbb_pmaddr_o_n;

  lec_wrapper lec_wrapper_inst (
      // pad interface
      .HSDATATOP_p_o(HSDATATOP_p_o),
      .HSDATATOP_n_o(HSDATATOP_n_o),
      .PMWR_p_i(PMWR_p_i),
      .PMWR_n_i(PMWR_n_i),
      .PMRD_p_o(PMRD_p_o),
      .PMRD_n_o(PMRD_n_o),
      .GCLK_p_i(GCLK_p_i),
      .GCLK_n_i(GCLK_n_i),
      .GRSTB_p_i(GRSTB_p_i),
      .GRSTB_n_i(GRSTB_n_i),
      .SYNC_p_i(SYNC_p_i),
      .SYNC_n_i(SYNC_n_i),
      .SCWR_p_i(SCWR_p_i),
      .SCWR_n_i(SCWR_n_i),
      .SCRD_p_o(SCRD_p_o),
      .SCRD_n_o(SCRD_n_o),
      .HSDATABOT_p_o(HSDATABOT_p_o),
      .HSDATABOT_n_o(HSDATABOT_n_o),

      // top mosaix
      .t_sbb_addr_p_o(t_sbb_addr_i_p[0]),
      .t_sbb_addr_n_o(t_sbb_addr_i_n[0]),
      .t_sbb_clk_p_o(t_sbb_clk_i_p[0]),
      .t_sbb_clk_n_o(t_sbb_clk_i_n[0]),
      .t_sbb_rst_bar_p_o(t_sbb_rst_bar_i_p[0]),
      .t_sbb_rst_bar_n_o(t_sbb_rst_bar_i_n[0]),
      .t_sbb_sync_p_o(t_sbb_sync_i_p[0]),
      .t_sbb_sync_n_o(t_sbb_sync_i_n[0]),
      .t_sbb_scclk_p_o(t_sbb_scclk_i_p[0]),
      .t_sbb_scclk_n_o(t_sbb_scclk_i_n[0]),
      .t_sbb_scwr_p_o(t_sbb_scwr_i_p[0]),
      .t_sbb_scwr_n_o(t_sbb_scwr_i_n[0]),
      .t_sbb_scrd_p_i(t_sbb_scrd_o_p[0]),
      .t_sbb_scrd_n_i(t_sbb_scrd_o_n[0]),
      .t_sbb_tx_data_p_i(t_sbb_tx_data_o_p[0]),
      .t_sbb_tx_data_n_i(t_sbb_tx_data_o_n[0]),
      .t_sbb_pmaddr_p_o(t_sbb_pmaddr_i_p[0]),
      .t_sbb_pmaddr_n_o(t_sbb_pmaddr_i_n[0]),
      .t_sbb_pmclk_p_o(t_sbb_pmclk_i_p[0]),
      .t_sbb_pmclk_n_o(t_sbb_pmclk_i_n[0]),
      .t_sbb_pmrstb_p_o(t_sbb_pmrstb_i_p[0]),
      .t_sbb_pmrstb_n_o(t_sbb_pmrstb_i_n[0]),
      .t_sbb_pmwr_p_o(t_sbb_pmwr_i_p[0]),
      .t_sbb_pmwr_n_o(t_sbb_pmwr_i_n[0]),
      .t_sbb_pmrd_p_i(t_sbb_pmrd_o_p[0]),
      .t_sbb_pmrd_n_i(t_sbb_pmrd_o_n[0]),

      // bottom mosaix
      .b_sbb_addr_p_o(b_sbb_addr_i_p[0]),
      .b_sbb_addr_n_o(b_sbb_addr_i_n[0]),
      .b_sbb_clk_p_o(b_sbb_clk_i_p[0]),
      .b_sbb_clk_n_o(b_sbb_clk_i_n[0]),
      .b_sbb_rst_bar_p_o(b_sbb_rst_bar_i_p[0]),
      .b_sbb_rst_bar_n_o(b_sbb_rst_bar_i_n[0]),
      .b_sbb_sync_p_o(b_sbb_sync_i_p[0]),
      .b_sbb_sync_n_o(b_sbb_sync_i_n[0]),
      .b_sbb_scclk_p_o(b_sbb_scclk_i_p[0]),
      .b_sbb_scclk_n_o(b_sbb_scclk_i_n[0]),
      .b_sbb_scwr_p_o(b_sbb_scwr_i_p[0]),
      .b_sbb_scwr_n_o(b_sbb_scwr_i_n[0]),
      .b_sbb_scrd_p_i(b_sbb_scrd_o_p[0]),
      .b_sbb_scrd_n_i(b_sbb_scrd_o_n[0]),
      .b_sbb_tx_data_p_i(b_sbb_tx_data_o_p[0]),
      .b_sbb_tx_data_n_i(b_sbb_tx_data_o_n[0]),
      .b_sbb_pmaddr_p_o(b_sbb_pmaddr_i_p[0]),
      .b_sbb_pmaddr_n_o(b_sbb_pmaddr_i_n[0]),
      .b_sbb_pmclk_p_o(b_sbb_pmclk_i_p[0]),
      .b_sbb_pmclk_n_o(b_sbb_pmclk_i_n[0]),
      .b_sbb_pmrstb_p_o(b_sbb_pmrstb_i_p[0]),
      .b_sbb_pmrstb_n_o(b_sbb_pmrstb_i_n[0]),
      .b_sbb_pmwr_p_o(b_sbb_pmwr_i_p[0]),
      .b_sbb_pmwr_n_o(b_sbb_pmwr_i_n[0]),
      .b_sbb_pmrd_p_i(b_sbb_pmrd_o_p[0]),
      .b_sbb_pmrd_n_i(b_sbb_pmrd_o_n[0])
  );

  `define RSU(index) \
    rsu rsu_inst_``index (\
      .t_sbb_addr_p_i(t_sbb_addr_i_p[index]),\
      .t_sbb_addr_p_o(t_sbb_addr_o_p[index+1]),\
      .t_sbb_addr_n_i(t_sbb_addr_i_n[index]),\
      .t_sbb_addr_n_o(t_sbb_addr_o_n[index+1]),\
      .t_sbb_clk_p_i(t_sbb_clk_i_p[index]),\
      .t_sbb_clk_n_i(t_sbb_clk_i_n[index]),\
      .t_sbb_clk_p_o(t_sbb_clk_o_p[index+1]),\
      .t_sbb_clk_n_o(t_sbb_clk_o_n[index+1]),\
      .t_sbb_rst_bar_p_i(t_sbb_rst_bar_i_p[index]),\
      .t_sbb_rst_bar_n_i(t_sbb_rst_bar_i_n[index]),\
      .t_sbb_rst_bar_p_o(t_sbb_rst_bar_o_p[index+1]),\
      .t_sbb_rst_bar_n_o(t_sbb_rst_bar_o_n[index+1]),\
      .t_sbb_sync_p_i(t_sbb_sync_i_p[index]),\
      .t_sbb_sync_n_i(t_sbb_sync_i_n[index]),\
      .t_sbb_sync_p_o(t_sbb_sync_o_p[index+1]),\
      .t_sbb_sync_n_o(t_sbb_sync_o_n[index+1]),\
      .t_sbb_scclk_p_i(t_sbb_scclk_i_p[index]),\
      .t_sbb_scclk_n_i(t_sbb_scclk_i_n[index]),\
      .t_sbb_scclk_p_o(t_sbb_scclk_o_p[index+1]),\
      .t_sbb_scclk_n_o(t_sbb_scclk_o_n[index+1]),\
      .t_sbb_scwr_p_i(t_sbb_scwr_i_p[index]),\
      .t_sbb_scwr_n_i(t_sbb_scwr_i_n[index]),\
      .t_sbb_scwr_p_o(t_sbb_scwr_o_p[index+1]),\
      .t_sbb_scwr_n_o(t_sbb_scwr_o_n[index+1]),\
      .t_sbb_scrd_p_o(t_sbb_scrd_o_p[index]),\
      .t_sbb_scrd_n_o(t_sbb_scrd_o_n[index]),\
      .t_sbb_scrd_p_i(t_sbb_scrd_i_p[index+1]),\
      .t_sbb_scrd_n_i(t_sbb_scrd_i_n[index+1]),\
      .t_sbb_tx_data_p_o(t_sbb_tx_data_o_p[index]),\
      .t_sbb_tx_data_n_o(t_sbb_tx_data_o_n[index]),\
      .t_sbb_tx_data_p_i(t_sbb_tx_data_i_p[index+1]),\
      .t_sbb_tx_data_n_i(t_sbb_tx_data_i_n[index+1]),\
      .t_sbb_pmaddr_p_i(t_sbb_pmaddr_i_p[index]),\
      .t_sbb_pmaddr_n_i(t_sbb_pmaddr_i_n[index]),\
      .t_sbb_pmaddr_p_o(t_sbb_pmaddr_o_p[index+1]),\
      .t_sbb_pmaddr_n_o(t_sbb_pmaddr_o_n[index+1]),\
      .t_sbb_pmclk_p_i(t_sbb_pmclk_i_p[index]),\
      .t_sbb_pmclk_n_i(t_sbb_pmclk_i_n[index]),\
      .t_sbb_pmclk_p_o(t_sbb_pmclk_o_p[index+1]),\
      .t_sbb_pmclk_n_o(t_sbb_pmclk_o_n[index+1]),\
      .t_sbb_pmrstb_p_i(t_sbb_pmrstb_i_p[index]),\
      .t_sbb_pmrstb_n_i(t_sbb_pmrstb_i_n[index]),\
      .t_sbb_pmrstb_p_o(t_sbb_pmrstb_o_p[index+1]),\
      .t_sbb_pmrstb_n_o(t_sbb_pmrstb_o_n[index+1]),\
      .t_sbb_pmwr_p_i(t_sbb_pmwr_i_p[index]),\
      .t_sbb_pmwr_n_i(t_sbb_pmwr_i_n[index]),\
      .t_sbb_pmwr_p_o(t_sbb_pmwr_o_p[index+1]),\
      .t_sbb_pmwr_n_o(t_sbb_pmwr_o_n[index+1]),\
      .t_sbb_pmrd_p_o(t_sbb_pmrd_o_p[index]),\
      .t_sbb_pmrd_n_o(t_sbb_pmrd_o_n[index]),\
      .t_sbb_pmrd_p_i(t_sbb_pmrd_i_p[index+1]),\
      .t_sbb_pmrd_n_i(t_sbb_pmrd_i_n[index+1]),\
      .b_sbb_addr_p_i(b_sbb_addr_i_p[index]),\
      .b_sbb_addr_n_i(b_sbb_addr_i_n[index]),\
      .b_sbb_addr_p_o(b_sbb_addr_o_p[index+1]),\
      .b_sbb_addr_n_o(b_sbb_addr_o_n[index+1]),\
      .b_sbb_clk_p_i(b_sbb_clk_i_p[index]),\
      .b_sbb_clk_n_i(b_sbb_clk_i_n[index]),\
      .b_sbb_clk_p_o(b_sbb_clk_o_p[index+1]),\
      .b_sbb_clk_n_o(b_sbb_clk_o_n[index+1]),\
      .b_sbb_rst_bar_p_i(b_sbb_rst_bar_i_p[index]),\
      .b_sbb_rst_bar_n_i(b_sbb_rst_bar_i_n[index]),\
      .b_sbb_rst_bar_p_o(b_sbb_rst_bar_o_p[index+1]),\
      .b_sbb_rst_bar_n_o(b_sbb_rst_bar_o_n[index+1]),\
      .b_sbb_sync_p_i(b_sbb_sync_i_p[index]),\
      .b_sbb_sync_n_i(b_sbb_sync_i_n[index]),\
      .b_sbb_sync_p_o(b_sbb_sync_o_p[index+1]),\
      .b_sbb_sync_n_o(b_sbb_sync_o_n[index+1]),\
      .b_sbb_scclk_p_i(b_sbb_scclk_i_p[index]),\
      .b_sbb_scclk_n_i(b_sbb_scclk_i_n[index]),\
      .b_sbb_scclk_p_o(b_sbb_scclk_o_p[index+1]),\
      .b_sbb_scclk_n_o(b_sbb_scclk_o_n[index+1]),\
      .b_sbb_scwr_p_i(b_sbb_scwr_i_p[index]),\
      .b_sbb_scwr_n_i(b_sbb_scwr_i_n[index]),\
      .b_sbb_scwr_p_o(b_sbb_scwr_o_p[index+1]),\
      .b_sbb_scwr_n_o(b_sbb_scwr_o_n[index+1]),\
      .b_sbb_scrd_p_o(b_sbb_scrd_o_p[index]),\
      .b_sbb_scrd_n_o(b_sbb_scrd_o_n[index]),\
      .b_sbb_scrd_p_i(b_sbb_scrd_i_p[index+1]),\
      .b_sbb_scrd_n_i(b_sbb_scrd_i_n[index+1]),\
      .b_sbb_tx_data_p_o(b_sbb_tx_data_o_p[index]),\
      .b_sbb_tx_data_n_o(b_sbb_tx_data_o_n[index]),\
      .b_sbb_tx_data_p_i(b_sbb_tx_data_i_p[index+1]),\
      .b_sbb_tx_data_n_i(b_sbb_tx_data_i_n[index+1]),\
      .b_sbb_pmclk_p_i(b_sbb_pmclk_i_p[index]),\
      .b_sbb_pmclk_n_i(b_sbb_pmclk_i_n[index]),\
      .b_sbb_pmclk_p_o(b_sbb_pmclk_o_p[index+1]),\
      .b_sbb_pmclk_n_o(b_sbb_pmclk_o_n[index+1]),\
      .b_sbb_pmrstb_p_i(b_sbb_pmrstb_i_p[index]),\
      .b_sbb_pmrstb_n_i(b_sbb_pmrstb_i_n[index]),\
      .b_sbb_pmrstb_p_o(b_sbb_pmrstb_o_p[index+1]),\
      .b_sbb_pmrstb_n_o(b_sbb_pmrstb_o_n[index+1]),\
      .b_sbb_pmwr_p_i(b_sbb_pmwr_i_p[index]),\
      .b_sbb_pmwr_n_i(b_sbb_pmwr_i_n[index]),\
      .b_sbb_pmwr_p_o(b_sbb_pmwr_o_p[index+1]),\
      .b_sbb_pmwr_n_o(b_sbb_pmwr_o_n[index+1]),\
      .b_sbb_pmrd_p_o(b_sbb_pmrd_o_p[index+1]),\
      .b_sbb_pmrd_n_o(b_sbb_pmrd_o_n[index+1]),\
      .b_sbb_pmrd_p_i(b_sbb_pmrd_i_p[index]),\
      .b_sbb_pmrd_n_i(b_sbb_pmrd_i_n[index]),\
      .b_sbb_pmaddr_p_i(b_sbb_pmaddr_i_p[index]),\
      .b_sbb_pmaddr_n_i(b_sbb_pmaddr_i_n[index]),\
      .b_sbb_pmaddr_p_o(b_sbb_pmaddr_o_p[index+1]),\
      .b_sbb_pmaddr_n_o(b_sbb_pmaddr_o_n[index+1])\
    );

  `RSU(0)
  `RSU(1)
  `RSU(2)
  `RSU(3)
  `RSU(4)
  `RSU(5)
  `RSU(6)
  `RSU(7)
  `RSU(8)
  `RSU(9)
  `RSU(10)
  `RSU(11)

  rec_wrapper rec_wrapper_inst (
      // top mosaix
      .t_sbb_addr_p_i(t_sbb_addr_o_p[12]),
      .t_sbb_addr_n_i(t_sbb_addr_o_n[12]),
      .t_sbb_clk_p_i(t_sbb_clk_o_p[12]),
      .t_sbb_clk_n_i(t_sbb_clk_o_n[12]),
      .t_sbb_rst_bar_p_i(t_sbb_rst_bar_o_p[12]),
      .t_sbb_rst_bar_n_i(t_sbb_rst_bar_o_n[12]),
      .t_sbb_sync_p_i(t_sbb_sync_o_p[12]),
      .t_sbb_sync_n_i(t_sbb_sync_o_n[12]),
      .t_sbb_scclk_p_i(t_sbb_scclk_o_p[12]),
      .t_sbb_scclk_n_i(t_sbb_scclk_o_n[12]),
      .t_sbb_scwr_p_i(t_sbb_scwr_o_p[12]),
      .t_sbb_scwr_n_i(t_sbb_scwr_o_n[12]),
      .t_sbb_scrd_p_o(t_sbb_scrd_i_p[12]),
      .t_sbb_scrd_n_o(t_sbb_scrd_i_n[12]),
      .t_sbb_tx_data_p_o(t_sbb_tx_data_i_p[12]),
      .t_sbb_tx_data_n_o(t_sbb_tx_data_i_n[12]),
      .t_sbb_pmaddr_p_i(t_sbb_pmaddr_o_p[12]),
      .t_sbb_pmaddr_n_i(t_sbb_pmaddr_o_n[12]),
      .t_sbb_pmclk_p_i(t_sbb_pmclk_o_p[12]),
      .t_sbb_pmclk_n_i(t_sbb_pmclk_o_n[12]),
      .t_sbb_pmrstb_p_i(t_sbb_pmrstb_o_p[12]),
      .t_sbb_pmrstb_n_i(t_sbb_pmrstb_o_n[12]),
      .t_sbb_pmwr_p_i(t_sbb_pmwr_o_p[12]),
      .t_sbb_pmwr_n_i(t_sbb_pmwr_o_n[12]),
      .t_sbb_pmrd_p_o(t_sbb_pmrd_i_p[12]),
      .t_sbb_pmrd_n_o(t_sbb_pmrd_i_n[12]),

      // bottom mosaix
      .b_sbb_addr_p_i(b_sbb_addr_o_p[12]),
      .b_sbb_addr_n_i(b_sbb_addr_o_n[12]),
      .b_sbb_clk_p_i(b_sbb_clk_o_p[12]),
      .b_sbb_clk_n_i(b_sbb_clk_o_n[12]),
      .b_sbb_rst_bar_p_i(b_sbb_rst_bar_o_p[12]),
      .b_sbb_rst_bar_n_i(b_sbb_rst_bar_o_n[12]),
      .b_sbb_sync_p_i(b_sbb_sync_o_p[12]),
      .b_sbb_sync_n_i(b_sbb_sync_o_n[12]),
      .b_sbb_scclk_p_i(b_sbb_scclk_o_p[12]),
      .b_sbb_scclk_n_i(b_sbb_scclk_o_n[12]),
      .b_sbb_scwr_p_i(b_sbb_scwr_o_p[12]),
      .b_sbb_scwr_n_i(b_sbb_scwr_o_n[12]),
      .b_sbb_scrd_p_o(b_sbb_scrd_i_p[12]),
      .b_sbb_scrd_n_o(b_sbb_scrd_i_n[12]),
      .b_sbb_tx_data_p_o(b_sbb_tx_data_i_p[12]),
      .b_sbb_tx_data_n_o(b_sbb_tx_data_i_n[12]),
      .b_sbb_pmaddr_p_i(b_sbb_pmaddr_o_p[12]),
      .b_sbb_pmaddr_n_i(b_sbb_pmaddr_o_n[12]),
      .b_sbb_pmclk_p_i(b_sbb_pmclk_o_p[12]),
      .b_sbb_pmclk_n_i(b_sbb_pmclk_o_n[12]),
      .b_sbb_pmrstb_p_i(b_sbb_pmrstb_o_p[12]),
      .b_sbb_pmrstb_n_i(b_sbb_pmrstb_o_n[12]),
      .b_sbb_pmwr_p_i(b_sbb_pmwr_o_p[12]),
      .b_sbb_pmwr_n_i(b_sbb_pmwr_o_n[12]),
      .b_sbb_pmrd_p_o(b_sbb_pmrd_i_p[12]),
      .b_sbb_pmrd_n_o(b_sbb_pmrd_i_n[12])
  );

endmodule
