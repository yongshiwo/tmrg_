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

module rec_wrapper (

    // top mosaix connections
    input  wire [    4:0] t_sbb_addr_p_i,     // static address, all tie-lows
    input  wire [    4:0] t_sbb_addr_n_i,     // static address, all tie-lows
    input  wire           t_sbb_clk_p_i,      // 160 MHz clock, differential
    input  wire           t_sbb_clk_n_i,      // 160 MHz clock, differential
    input  wire           t_sbb_rst_bar_p_i,  // quasi-static, reset bar
    input  wire           t_sbb_rst_bar_n_i,  // quasi-static, reset bar
    input  wire           t_sbb_sync_p_i,     // very slow clock (>1us), async
    input  wire           t_sbb_sync_n_i,     // very slow clock (>1us), async
    input  wire           t_sbb_scclk_p_i,    // slow control clock, 2.5 MHz
    input  wire           t_sbb_scclk_n_i,    // slow control clock, 2.5 MHz
    input  wire           t_sbb_scwr_p_i,     // slow control write, 2.5 Mbps
    input  wire           t_sbb_scwr_n_i,     // slow control write, 2.5 Mbps
    output wire           t_sbb_scrd_p_o,     // slow control write
    output wire           t_sbb_scrd_n_o,     // slow control write
    output wire [144-1:0] t_sbb_tx_data_p_o,  // 2x72 160Mbps link
    output wire [144-1:0] t_sbb_tx_data_n_o,  // 2x72 160Mbps link
    input  wire [    4:0] t_sbb_pmaddr_p_i,   // static address, all tie-lows
    input  wire [    4:0] t_sbb_pmaddr_n_i,   // static address, all tie-lows
    input  wire           t_sbb_pmclk_p_i,    // 2.5 MHz clock
    input  wire           t_sbb_pmclk_n_i,    // 2.5 MHz clock
    input  wire           t_sbb_pmrstb_p_i,   // quasi-static, reset bar
    input  wire           t_sbb_pmrstb_n_i,   // quasi-static, reset bar
    input  wire           t_sbb_pmwr_p_i,     // slow control write, 2.5 Mbps
    input  wire           t_sbb_pmwr_n_i,     // slow control write, 2.5 Mbps
    output wire           t_sbb_pmrd_p_o,     // slow control read, 2.5 Mbps
    output wire           t_sbb_pmrd_n_o,     // slow control read, 2.5 Mbps

    // bottom mosaix connections
    input  wire [    4:0] b_sbb_addr_p_i,     // static address, all tie-lows
    input  wire [    4:0] b_sbb_addr_n_i,     // static address, all tie-lows
    input  wire           b_sbb_clk_p_i,      // 160 MHz clock, differential
    input  wire           b_sbb_clk_n_i,      // 160 MHz clock, differential
    input  wire           b_sbb_rst_bar_p_i,  // quasi-static, reset bar
    input  wire           b_sbb_rst_bar_n_i,  // quasi-static, reset bar
    input  wire           b_sbb_sync_p_i,     // very slow clock (>1us), async
    input  wire           b_sbb_sync_n_i,     // very slow clock (>1us), async
    input  wire           b_sbb_scclk_p_i,    // slow control clock, 2.5 MHz
    input  wire           b_sbb_scclk_n_i,    // slow control clock, 2.5 MHz
    input  wire           b_sbb_scwr_p_i,     // slow control write, 2.5 Mbps
    input  wire           b_sbb_scwr_n_i,     // slow control write, 2.5 Mbps
    output wire           b_sbb_scrd_p_o,     // slow control write
    output wire           b_sbb_scrd_n_o,     // slow control write
    output wire [144-1:0] b_sbb_tx_data_p_o,  // 2x72 160Mbps link
    output wire [144-1:0] b_sbb_tx_data_n_o,  // 2x72 160Mbps link
    input  wire [    4:0] b_sbb_pmaddr_p_i,   // static address, all tie-lows
    input  wire [    4:0] b_sbb_pmaddr_n_i,   // static address, all tie-lows
    input  wire           b_sbb_pmclk_p_i,    // 2.5 MHz clock
    input  wire           b_sbb_pmclk_n_i,    // 2.5 MHz clock
    input  wire           b_sbb_pmrstb_p_i,   // quasi-static, reset bar
    input  wire           b_sbb_pmrstb_n_i,   // quasi-static, reset bar
    input  wire           b_sbb_pmwr_p_i,     // slow control write, 2.5 Mbps
    input  wire           b_sbb_pmwr_n_i,     // slow control write, 2.5 Mbps
    output wire           b_sbb_pmrd_p_o,     // slow control read, 2.5 Mbps
    output wire           b_sbb_pmrd_n_o      // slow control read, 2.5 Mbps
);

  // all inputs are to connected to dummy load for load balancing
  // all outputs are to be tied
  reg sbb_scrd = 1'b0;
  assign t_sbb_scrd_p_o = t_sbb_scrd;
  assign t_sbb_scrd_n_o = ~t_sbb_scrd;
  assign b_sbb_scrd_p_o = t_sbb_scrd;
  assign b_sbb_scrd_n_o = ~t_sbb_scrd;

  reg [144-1:0] sbb_tx_data = 0;
  assign t_sbb_tx_data_p_o = t_sbb_tx_data;
  assign t_sbb_tx_data_p_o = t_sbb_tx_data;
  assign b_sbb_tx_data_n_o = ~t_sbb_tx_data;
  assign b_sbb_tx_data_n_o = ~t_sbb_tx_data;

  reg t_sbb_pmrd = 1'b0;
  assign t_sbb_pmrd_p_o = t_sbb_pmrd;
  assign t_sbb_pmrd_p_o = t_sbb_pmrd;
  assign b_sbb_pmrd_n_o = ~t_sbb_pmrd;
  assign b_sbb_pmrd_n_o = ~t_sbb_pmrd;

endmodule
