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
// check 'right_endcap/rtl/defines' for defines

// verilog_lint: waive-start module-filename

module `REC_MOD_NAME
 (
    input wire t_sbb_clk_p_i,               // 160 MHz clock, from the sbb on the left
    input wire t_sbb_clk_n_i,               // 160 MHz clock, from the sbb on the left
    output wire [72-1:0] t_sbb_tx_data_p_o, // 72x 160Mbps link, to the sbb on the left
    output wire [72-1:0] t_sbb_tx_data_n_o, // 72x 160Mbps link, to the sbb on the left
    input wire [4:0] t_sbb_addr_i,          // static addr,     from the sbb on the left
    input wire t_sc_clk_i,                  // slow control clk
    input wire t_sc_rst_i,                  // quasi-static, reset bar, from the sbb on the left
    input wire t_sc_sync_i,                 // very slow clock (>1us), async, from the sbb on the left
    input wire t_sc_wr_i,                   // slow control write, 2.5 Mbps, from the sbb on the left
    output wire t_sc_rd_o,                  // slow control write, to the sbb on the left
    input wire  t_srv_sr_rst_i,             // services controller shift register
    input wire  t_srv_sr_clk_i,             // services controller shift register
    input  wire t_srv_sr_sel_i,             // services controller shift register
    input wire  [1:0] t_srv_sr_ctr_i,       // services controller shift register
    input wire  t_srv_sr_data_from_lec_i,   // services controller shift register
    output wire t_srv_sr_data_from_rec_o,   // services controller shift register
    inout wire t_ubias_mon_volt_mon_io,     // global monitoring for ubias
    inout wire t_ubias_mon_curr_mon_io,     // global monitoring for ubias

    input wire b_sbb_clk_p_i,               // 160 MHz clock, from the sbb on the left
    input wire b_sbb_clk_n_i,               // 160 MHz clock, from the sbb on the left
    output wire [72-1:0] b_sbb_tx_data_p_o, // 72x 160Mbps link, to the sbb on the left
    output wire [72-1:0] b_sbb_tx_data_n_o, // 72x 160Mbps link, to the sbb on the left
    input wire [4:0] b_sbb_addr_i,          // static addr,     from the sbb on the left
    input wire b_sc_clk_i,                  // slow control clk
    input wire b_sc_rst_i,                  // quasi-static, reset bar, from the sbb on the left
    input wire b_sc_sync_i,                 // very slow clock (>1us), async, from the sbb on the left
    input wire b_sc_wr_i,                   // slow control write, 2.5 Mbps, from the sbb on the left
    output wire b_sc_rd_o,                  // slow control write, to the sbb on the left
    input wire  b_srv_sr_rst_i,             // services controller shift register
    input wire  b_srv_sr_clk_i,             // services controller shift register
    input wire b_srv_sr_sel_i,             // services controller shift register
    input wire  [1:0] b_srv_sr_ctr_i,       // services controller shift register
    input wire  b_srv_sr_data_from_lec_i,   // services controller shift register
    output wire b_srv_sr_data_from_rec_o,   // services controller shift register
    inout wire b_ubias_mon_volt_mon_io,     // global monitoring for ubias
    inout wire b_ubias_mon_curr_mon_io      // global monitoring for ubias
);

`ifndef REC_CREATE_BLACKBOX

  rec_pads_wrapper rec_pads_wrapper_inst();

  rec_core rec_inst (
    .t_sbb_clk_p_i(t_sbb_clk_p_i),
    .t_sbb_clk_n_i(t_sbb_clk_n_i),
    .t_sbb_tx_data_p_o(t_sbb_tx_data_p_o),
    .t_sbb_tx_data_n_o(t_sbb_tx_data_n_o),
    .t_sbb_addr_i(t_sbb_addr_i),
    .t_sc_clk_i(t_sc_clk_i),
    .t_sc_rst_i(t_sc_rst_i),
    .t_sc_sync_i(t_sc_sync_i),
    .t_sc_wr_i(t_sc_wr_i),
    .t_sc_rd_o(t_sc_rd_o),
    .t_srv_sr_rst_i(t_srv_sr_rst_i),
    .t_srv_sr_clk_i(t_srv_sr_clk_i),
    .t_srv_sr_sel_i(t_srv_sr_sel_i),
    .t_srv_sr_ctr_i(t_srv_sr_ctr_i),
    .t_srv_sr_data_from_lec_i(t_srv_sr_data_from_lec_i),
    .t_srv_sr_data_from_rec_o(t_srv_sr_data_from_rec_o),
    .t_ubias_mon_volt_mon_io(t_ubias_mon_volt_mon_io),
    .t_ubias_mon_curr_mon_io(t_ubias_mon_curr_mon_io),
    .b_sbb_clk_p_i(b_sbb_clk_p_i),
    .b_sbb_clk_n_i(b_sbb_clk_n_i),
    .b_sbb_tx_data_p_o(b_sbb_tx_data_p_o),
    .b_sbb_tx_data_n_o(b_sbb_tx_data_n_o),
    .b_sbb_addr_i(b_sbb_addr_i),
    .b_sc_clk_i(b_sc_clk_i),
    .b_sc_rst_i(b_sc_rst_i),
    .b_sc_sync_i(b_sc_sync_i),
    .b_sc_wr_i(b_sc_wr_i),
    .b_sc_rd_o(b_sc_rd_o),
    .b_srv_sr_rst_i(b_srv_sr_rst_i),
    .b_srv_sr_clk_i(b_srv_sr_clk_i),
    .b_srv_sr_sel_i(b_srv_sr_sel_i),
    .b_srv_sr_ctr_i(b_srv_sr_ctr_i),
    .b_srv_sr_data_from_lec_i(b_srv_sr_data_from_lec_i),
    .b_srv_sr_data_from_rec_o(b_srv_sr_data_from_rec_o),
    .b_ubias_mon_volt_mon_io(b_ubias_mon_volt_mon_io),
    .b_ubias_mon_curr_mon_io(b_ubias_mon_curr_mon_io)
  );

`endif
endmodule
