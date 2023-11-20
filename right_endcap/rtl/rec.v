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

`ifdef RECFP
  `define REC_MOD_NAME recfp
  `define REC_CREATE_BLACKBOX
`elsif REC
  `define REC_MOD_NAME rec
`else
`endif

// verilog_lint: waive-start module-filename

module `REC_MOD_NAME
 (

    // top mosaix connections
    input  wire [   4:0] t_sbb_addr_p_i,     // static address, all tie-lows
    input  wire [   4:0] t_sbb_addr_n_i,     // static address, all tie-lows
    input  wire          t_sbb_clk_p_i,      // 160 MHz clock, differential
    input  wire          t_sbb_clk_n_i,      // 160 MHz clock, differential
    input  wire          t_sbb_rst_bar_p_i,  // quasi-static, reset bar
    input  wire          t_sbb_rst_bar_n_i,  // quasi-static, reset bar
    input  wire          t_sbb_sync_p_i,     // very slow clock (>1us), async
    input  wire          t_sbb_sync_n_i,     // very slow clock (>1us), async
    input  wire          t_sbb_scwr_p_i,     // slow control write, 2.5 Mbps
    input  wire          t_sbb_scwr_n_i,     // slow control write, 2.5 Mbps
    output wire          t_sbb_scrd_p_o,     // slow control write
    output wire          t_sbb_scrd_n_o,     // slow control write
    output wire [72-1:0] t_sbb_tx_data_p_o,  // 2x72 160Mbps link
    output wire [72-1:0] t_sbb_tx_data_n_o,  // 2x72 160Mbps link
    input wire  t_pm_sc_rst_i,                 // power management slow control
    input wire  t_pm_sc_clk_i,                 // power management slow control
    input wire  [1:0] t_pm_sc_ctr_i,           // power management slow control
    input wire  t_pm_sc_data_from_lec_side_i,  // power management slow control
    output wire t_pm_sc_data_from_rec_side_o,  // power management slow control
    inout wire t_ubias_mon_volt_mon_io, // global monitoring for ubias
    inout wire t_ubias_mon_curr_mon_io, // global monitoring for ubias

    // bottom mosaix connections
    input  wire [   4:0] b_sbb_addr_p_i,     // static address, all tie-lows
    input  wire [   4:0] b_sbb_addr_n_i,     // static address, all tie-lows
    input  wire          b_sbb_clk_p_i,      // 160 MHz clock, differential
    input  wire          b_sbb_clk_n_i,      // 160 MHz clock, differential
    input  wire          b_sbb_rst_bar_p_i,  // quasi-static, reset bar
    input  wire          b_sbb_rst_bar_n_i,  // quasi-static, reset bar
    input  wire          b_sbb_sync_p_i,     // very slow clock (>1us), async
    input  wire          b_sbb_sync_n_i,     // very slow clock (>1us), async
    input  wire          b_sbb_scwr_p_i,     // slow control write, 2.5 Mbps
    input  wire          b_sbb_scwr_n_i,     // slow control write, 2.5 Mbps
    output wire          b_sbb_scrd_p_o,     // slow control write
    output wire          b_sbb_scrd_n_o,     // slow control write
    output wire [72-1:0] b_sbb_tx_data_p_o,  // 2x72 160Mbps link
    output wire [72-1:0] b_sbb_tx_data_n_o,  // 2x72 160Mbps link
    input wire  b_pm_sc_rst_i,                 // power management slow control
    input wire  b_pm_sc_clk_i,                 // power management slow control
    input wire  [1:0] b_pm_sc_ctr_i,           // power management slow control
    input wire  b_pm_sc_data_from_lec_side_i,  // power management slow control
    output wire b_pm_sc_data_from_rec_side_o,  // power management slow control
    inout wire b_ubias_mon_volt_mon_io, // global monitoring for ubias
    inout wire b_ubias_mon_curr_mon_io // global monitoring for ubias
);

`ifndef REC_CREATE_BLACKBOX

  rec_pads_wrapper rec_pads_wrapper_inst();

  rec_core rec_inst (
      // top mosaix
      .t_sbb_addr_p_i(t_sbb_addr_p_i),
      .t_sbb_addr_n_i(t_sbb_addr_n_i),
      .t_sbb_clk_p_i(t_sbb_clk_p_i),
      .t_sbb_clk_n_i(t_sbb_clk_n_i),
      .t_sbb_rst_bar_p_i(t_sbb_rst_bar_p_i),
      .t_sbb_rst_bar_n_i(t_sbb_rst_bar_n_i),
      .t_sbb_sync_p_i(t_sbb_sync_p_i),
      .t_sbb_sync_n_i(t_sbb_sync_n_i),
      .t_sbb_scwr_p_i(t_sbb_scwr_p_i),
      .t_sbb_scwr_n_i(t_sbb_scwr_n_i),
      .t_sbb_scrd_p_o(t_sbb_scrd_p_o),
      .t_sbb_scrd_n_o(t_sbb_scrd_n_o),
      .t_sbb_tx_data_p_o(t_sbb_tx_data_p_o),
      .t_sbb_tx_data_n_o(t_sbb_tx_data_n_o),
      .t_pm_sc_rst_i(t_pm_sc_rst_i),
      .t_pm_sc_clk_i(t_pm_sc_clk_i),
      .t_pm_sc_ctr_i(t_pm_sc_ctr_i),
      .t_pm_sc_data_from_lec_side_i(t_pm_sc_data_from_lec_side_i),
      .t_pm_sc_data_from_rec_side_o(t_pm_sc_data_from_rec_side_o),
      .t_ubias_mon_volt_mon_io(t_ubias_mon_volt_mon_io),
      .t_ubias_mon_curr_mon_io(t_ubias_mon_curr_mon_io),

      // bottom mosaix
      .b_sbb_addr_p_i(b_sbb_addr_p_i),
      .b_sbb_addr_n_i(b_sbb_addr_n_i),
      .b_sbb_clk_p_i(b_sbb_clk_p_i),
      .b_sbb_clk_n_i(b_sbb_clk_n_i),
      .b_sbb_rst_bar_p_i(b_sbb_rst_bar_p_i),
      .b_sbb_rst_bar_n_i(b_sbb_rst_bar_n_i),
      .b_sbb_sync_p_i(b_sbb_sync_p_i),
      .b_sbb_sync_n_i(b_sbb_sync_n_i),
      .b_sbb_scwr_p_i(b_sbb_scwr_p_i),
      .b_sbb_scwr_n_i(b_sbb_scwr_n_i),
      .b_sbb_scrd_p_o(b_sbb_scrd_p_o),
      .b_sbb_scrd_n_o(b_sbb_scrd_n_o),
      .b_sbb_tx_data_p_o(b_sbb_tx_data_p_o),
      .b_sbb_tx_data_n_o(b_sbb_tx_data_n_o),
      .b_pm_sc_rst_i(b_pm_sc_rst_i),
      .b_pm_sc_clk_i(b_pm_sc_clk_i),
      .b_pm_sc_ctr_i(b_pm_sc_ctr_i),
      .b_pm_sc_data_from_lec_side_i(b_pm_sc_data_from_lec_side_i),
      .b_pm_sc_data_from_rec_side_o(b_pm_sc_data_from_rec_side_o),
      .b_ubias_mon_volt_mon_io(b_ubias_mon_volt_mon_io),
      .b_ubias_mon_curr_mon_io(b_ubias_mon_curr_mon_io)
  );

`endif
endmodule
