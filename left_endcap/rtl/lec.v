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

`ifdef LECFP
  `define LEC_MOD_NAME lecfp
  `define LEC_CREATE_BLACKBOX
`elsif LEC
  `define LEC_MOD_NAME lec
`else
`endif

// verilog_lint: waive-start module-filename

module `LEC_MOD_NAME
 (
    // differential IOs
    output wire [3:0] HSDATATOP_p_o,
    output wire [3:0] HSDATATOP_n_o,
    output wire [3:0] HSDATABOT_p_o,
    output wire [3:0] HSDATABOT_n_o,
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

    // top mosaix connections
    output wire [ 3:0] t_sbb_addr_p_o,     // static address, all tie-lows
    output wire [ 3:0] t_sbb_addr_n_o,     // static address, all tie-lows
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
    input  wire [71:0] t_sbb_tx_data_p_i,  // 2x72 160Mbps link
    input  wire [71:0] t_sbb_tx_data_n_i,  // 2x72 160Mbps link
    output wire        t_sbb_pmclk_p_o,    // 2.5 MHz clock
    output wire        t_sbb_pmclk_n_o,    // 2.5 MHz clock
    output wire        t_sbb_pmrstb_p_o,   // quasi-static, reset bar
    output wire        t_sbb_pmrstb_n_o,   // quasi-static, reset bar
    output wire        t_sbb_pmwr_p_o,     // slow control write, 2.5 Mbps
    output wire        t_sbb_pmwr_n_o,     // slow control write, 2.5 Mbps
    input  wire        t_sbb_pmrd_p_i,     // slow control read, 2.5 Mbps
    input  wire        t_sbb_pmrd_n_i,     // slow control read, 2.5 Mbps

    // bottom mosaix connections
    output wire [   3:0] b_sbb_addr_p_o,     // static address, all tie-lows
    output wire [   3:0] b_sbb_addr_n_o,     // static address, all tie-lows
    output wire          b_sbb_clk_p_o,      // 160 MHz clock, differential
    output wire          b_sbb_clk_n_o,      // 160 MHz clock, differential
    output wire          b_sbb_rst_bar_p_o,  // quasi-static, reset bar
    output wire          b_sbb_rst_bar_n_o,  // quasi-static, reset bar
    output wire          b_sbb_sync_p_o,     // very slow clock (>1us), async
    output wire          b_sbb_sync_n_o,     // very slow clock (>1us), async
    output wire          b_sbb_scclk_p_o,    // slow control clock, 2.5 MHz
    output wire          b_sbb_scclk_n_o,    // slow control clock, 2.5 MHz
    output wire          b_sbb_scwr_p_o,     // slow control write, 2.5 Mbps
    output wire          b_sbb_scwr_n_o,     // slow control write, 2.5 Mbps
    input  wire          b_sbb_scrd_p_i,     // slow control write
    input  wire          b_sbb_scrd_n_i,     // slow control write
    input  wire [72-1:0] b_sbb_tx_data_p_i,  // 2x72 160Mbps link
    input  wire [72-1:0] b_sbb_tx_data_n_i,  // 2x72 160Mbps link
    output wire          b_sbb_pmclk_p_o,    // 2.5 MHz clock
    output wire          b_sbb_pmclk_n_o,    // 2.5 MHz clock
    output wire          b_sbb_pmrstb_p_o,   // quasi-static, reset bar
    output wire          b_sbb_pmrstb_n_o,   // quasi-static, reset bar
    output wire          b_sbb_pmwr_p_o,     // slow control write, 2.5 Mbps
    output wire          b_sbb_pmwr_n_o,     // slow control write, 2.5 Mbps
    input  wire          b_sbb_pmrd_p_i,     // slow control read, 2.5 Mbps
    input  wire          b_sbb_pmrd_n_i      // slow control read, 2.5 Mbps
);

`ifndef LEC_CREATE_BLACKBOX
  lec_core lec_core_inst (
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

      // top mosaix connections
      .t_sbb_addr_p_o(t_sbb_addr_p_o),
      .t_sbb_addr_n_o(t_sbb_addr_n_o),
      .t_sbb_clk_p_o(t_sbb_clk_p_o),
      .t_sbb_clk_n_o(t_sbb_clk_n_o),
      .t_sbb_rst_bar_p_o(t_sbb_rst_bar_p_o),
      .t_sbb_rst_bar_n_o(t_sbb_rst_bar_n_o),
      .t_sbb_sync_p_o(t_sbb_sync_p_o),
      .t_sbb_sync_n_o(t_sbb_sync_n_o),
      .t_sbb_scclk_p_o(t_sbb_scclk_p_o),
      .t_sbb_scclk_n_o(t_sbb_scclk_n_o),
      .t_sbb_scwr_p_o(t_sbb_scwr_p_o),
      .t_sbb_scwr_n_o(t_sbb_scwr_n_o),
      .t_sbb_scrd_p_i(t_sbb_scrd_p_i),
      .t_sbb_scrd_n_i(t_sbb_scrd_n_i),
      .t_sbb_tx_data_p_i(t_sbb_tx_data_p_i),
      .t_sbb_tx_data_n_i(t_sbb_tx_data_n_i),
      .t_sbb_pmclk_p_o(t_sbb_pmclk_p_o),
      .t_sbb_pmclk_n_o(t_sbb_pmclk_n_o),
      .t_sbb_pmrstb_p_o(t_sbb_pmrstb_p_o),
      .t_sbb_pmrstb_n_o(t_sbb_pmrstb_n_o),
      .t_sbb_pmwr_p_o(t_sbb_pmwr_p_o),
      .t_sbb_pmwr_n_o(t_sbb_pmwr_n_o),
      .t_sbb_pmrd_p_i(t_sbb_pmrd_p_i),
      .t_sbb_pmrd_n_i(t_sbb_pmrd_n_i),

      // bottom mosaix connections
      .b_sbb_addr_p_o(b_sbb_addr_p_o),
      .b_sbb_addr_n_o(b_sbb_addr_n_o),
      .b_sbb_clk_p_o(b_sbb_clk_p_o),
      .b_sbb_clk_n_o(b_sbb_clk_n_o),
      .b_sbb_rst_bar_p_o(b_sbb_rst_bar_p_o),
      .b_sbb_rst_bar_n_o(b_sbb_rst_bar_n_o),
      .b_sbb_sync_p_o(b_sbb_sync_p_o),
      .b_sbb_sync_n_o(b_sbb_sync_n_o),
      .b_sbb_scclk_p_o(b_sbb_scclk_p_o),
      .b_sbb_scclk_n_o(b_sbb_scclk_n_o),
      .b_sbb_scwr_p_o(b_sbb_scwr_p_o),
      .b_sbb_scwr_n_o(b_sbb_scwr_n_o),
      .b_sbb_scrd_p_i(b_sbb_scrd_p_i),
      .b_sbb_scrd_n_i(b_sbb_scrd_n_i),
      .b_sbb_tx_data_p_i(b_sbb_tx_data_p_i),
      .b_sbb_tx_data_n_i(b_sbb_tx_data_n_i),
      .b_sbb_pmclk_p_o(b_sbb_pmclk_p_o),
      .b_sbb_pmclk_n_o(b_sbb_pmclk_n_o),
      .b_sbb_pmrstb_p_o(b_sbb_pmrstb_p_o),
      .b_sbb_pmrstb_n_o(b_sbb_pmrstb_n_o),
      .b_sbb_pmwr_p_o(b_sbb_pmwr_p_o),
      .b_sbb_pmwr_n_o(b_sbb_pmwr_n_o),
      .b_sbb_pmrd_p_i(b_sbb_pmrd_p_i),
      .b_sbb_pmrd_n_i(b_sbb_pmrd_n_i)
  );
`endif

endmodule
