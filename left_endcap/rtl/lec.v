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

// verilog_lint: waive-start module-filename

// check 'left_endcap/rtl/defines' for defines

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

    output wire t_sbb_clk_p_o,              // 160 MHz clock, to the sbb on the right
    output wire t_sbb_clk_n_o,              // 160 MHz clock, to the sbb on the right
    input wire [71:0] t_sbb_tx_data_p_i,    // 72x -3 160Mbps link, from the sbb on the right
    input wire [71:0] t_sbb_tx_data_n_i,    // 72x -3 160Mbps link, from the sbb on the right
    output wire [4:0] t_sbb_addr_o,         // static addr + 1, to the sbb on the right
    output wire t_sc_rst_o,                 // quasi-static, reset bar, to the sbb on the right
    output wire t_sc_sync_o,                // very slow clock (>1us), async, to the sbb on the right
    output wire t_sc_wr_o,                  // slow control write, 2.5 Mbps, to the sbb on the right
    input wire t_sc_rd_i,                   // slow control write, from the sbb on the right
    output wire t_srv_sr_rst_o,             // services controller shift register
    output wire t_srv_sr_clk_o,             // services controller shift register
    output wire t_srv_sr_sel_o,             // services controller shift register
    output wire [1:0] t_srv_sr_ctr_o,       // services controller shift register
    output wire t_srv_sr_data_from_lec_o,   // services controller shift register
    input wire  t_srv_sr_data_from_rec_i,   // services controller shift register
    inout wire t_ubias_mon_volt_mon_io,     // global monitoring for ubias
    inout wire t_ubias_mon_curr_mon_io,     // global monitoring for ubias

    output wire b_sbb_clk_p_o,              // 160 MHz clock, to the sbb on the right
    output wire b_sbb_clk_n_o,              // 160 MHz clock, to the sbb on the right
    input wire [71:0] b_sbb_tx_data_p_i,    // 72x -3 160Mbps link, from the sbb on the right
    input wire [71:0] b_sbb_tx_data_n_i,    // 72x -3 160Mbps link, from the sbb on the right
    output wire [4:0] b_sbb_addr_o,         // static addr + 1, to the sbb on the right
    output wire b_sc_rst_o,                 // quasi-static, reset bar, to the sbb on the right
    output wire b_sc_sync_o,                // very slow clock (>1us), async, to the sbb on the right
    output wire b_sc_wr_o,                  // slow control write, 2.5 Mbps, to the sbb on the right
    input wire b_sc_rd_i,                   // slow control write, from the sbb on the right
    output wire b_srv_sr_rst_o,             // services controller shift register
    output wire b_srv_sr_clk_o,             // services controller shift register
    output wire b_srv_sr_sel_o,             // services controller shift register
    output wire [1:0] b_srv_sr_ctr_o,       // services controller shift register
    output wire b_srv_sr_data_from_lec_o,   // services controller shift register
    input wire  b_srv_sr_data_from_rec_i,   // services controller shift register
    inout wire b_ubias_mon_volt_mon_io,     // global monitoring for ubias
    inout wire b_ubias_mon_curr_mon_io      // global monitoring for ubias

);

`ifndef LEC_CREATE_BLACKBOX

  lec_pads_wrapper lec_pads_wrapper_inst () ;

  wire t_sbb_rst_bar_p_o;
  wire b_sbb_rst_bar_p_o;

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
      .t_sbb_addr_p_o(t_sbb_addr_o),
      .t_sbb_addr_n_o(),
      .t_sbb_clk_p_o(t_sbb_clk_p_o),
      .t_sbb_clk_n_o(t_sbb_clk_n_o),
      .t_sbb_rst_bar_p_o(t_sbb_rst_bar_p_o),
      .t_sbb_rst_bar_n_o(),
      .t_sbb_sync_p_o(t_sc_sync_o),
      .t_sbb_sync_n_o(),
      .t_sbb_scwr_p_o(t_sc_wr_o),
      .t_sbb_scwr_n_o(),
      .t_sbb_scrd_p_i(t_sc_rd_i),
      .t_sbb_scrd_n_i(~t_sc_rd_i),
      .t_sbb_tx_data_p_i(t_sbb_tx_data_p_i),
      .t_sbb_tx_data_n_i(t_sbb_tx_data_n_i),
      .t_pm_sc_rst_o(t_srv_sr_rst_o),
      .t_pm_sc_clk_o(t_srv_sr_clk_o),
      .t_pm_sc_ctr_o(t_srv_sr_ctr_o),
      .t_pm_sc_data_from_lec_side_o(t_srv_sr_data_from_lec_o),
      .t_pm_sc_data_from_rec_side_i(t_srv_sr_data_from_rec_i),
      .t_ubias_mon_volt_mon_io(t_ubias_mon_volt_mon_io),
      .t_ubias_mon_curr_mon_io(t_ubias_mon_curr_mon_io),

      // bottom mosaix connections
      .b_sbb_addr_p_o(b_sbb_addr_o),
      .b_sbb_addr_n_o(),
      .b_sbb_clk_p_o(b_sbb_clk_p_o),
      .b_sbb_clk_n_o(b_sbb_clk_n_o),
      .b_sbb_rst_bar_p_o(b_sbb_rst_bar_p_o),
      .b_sbb_rst_bar_n_o(),
      .b_sbb_sync_p_o(b_sc_sync_o),
      .b_sbb_sync_n_o(),
      .b_sbb_scwr_p_o(b_sc_wr_o),
      .b_sbb_scwr_n_o(),
      .b_sbb_scrd_p_i(b_sc_rd_i),
      .b_sbb_scrd_n_i(~b_sc_rd_i),
      .b_sbb_tx_data_p_i(b_sbb_tx_data_p_i),
      .b_sbb_tx_data_n_i(b_sbb_tx_data_n_i),
      .b_pm_sc_rst_o(b_srv_sr_rst_o),
      .b_pm_sc_clk_o(b_srv_sr_clk_o),
      .b_pm_sc_ctr_o(b_srv_sr_ctr_o),
      .b_pm_sc_data_from_lec_side_o(b_srv_sr_data_from_lec_o),
      .b_pm_sc_data_from_rec_side_i(b_srv_sr_data_from_rec_i),
      .b_ubias_mon_volt_mon_io(b_ubias_mon_volt_mon_io),
      .b_ubias_mon_curr_mon_io(b_ubias_mon_curr_mon_io)
  );

  // missing from lec_core.v
  assign t_srv_sr_sel_o = 1'b0;
  assign b_srv_sr_sel_o = 1'b0;
  assign t_sc_rst_o = ~t_sbb_rst_bar_p_o;
  assign b_sc_rst_o = ~b_sbb_rst_bar_p_o;

`endif

endmodule
