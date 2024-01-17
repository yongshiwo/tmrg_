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
 *  2023/11/07 Pedro Leitao    : Created                                       *
 *                                                                             *
 ******************************************************************************/

module rec_core (
    input wire t_sbb_clk_p_i,  // 160 MHz clock, from the sbb on the left
    input wire t_sbb_clk_n_i,  // 160 MHz clock, from the sbb on the left
    output wire [72-1:0] t_sbb_tx_data_p_o,  // 72x 160Mbps link, to the sbb on the left
    output wire [72-1:0] t_sbb_tx_data_n_o,  // 72x 160Mbps link, to the sbb on the left
    input wire [4:0] t_sbb_addr_i,  // static addr,     from the sbb on the left
    input wire t_sc_clk_i,  // slow control clk
    input wire t_sc_rst_i,  // quasi-static, reset bar, from the sbb on the left
    input wire t_sc_sync_i,  // very slow clock (>1us), async, from the sbb on the left
    input wire t_sc_wr_i,  // slow control write, 2.5 Mbps, from the sbb on the left
    output wire t_sc_rd_o,  // slow control write, to the sbb on the left
    input wire t_srv_sr_rst_i,  // services controller shift register
    input wire t_srv_sr_clk_i,  // services controller shift register
    input wire t_srv_sr_sel_i,  // services controller shift register
    input wire [1:0] t_srv_sr_ctr_i,  // services controller shift register
    input wire t_srv_sr_data_from_lec_i,  // services controller shift register
    output wire t_srv_sr_data_from_rec_o,  // services controller shift register
    inout wire t_ubias_mon_volt_mon_io,  // global monitoring for ubias
    inout wire t_ubias_mon_curr_mon_io,  // global monitoring for ubias

    input wire b_sbb_clk_p_i,  // 160 MHz clock, from the sbb on the left
    input wire b_sbb_clk_n_i,  // 160 MHz clock, from the sbb on the left
    output wire [72-1:0] b_sbb_tx_data_p_o,  // 72x 160Mbps link, to the sbb on the left
    output wire [72-1:0] b_sbb_tx_data_n_o,  // 72x 160Mbps link, to the sbb on the left
    input wire [4:0] b_sbb_addr_i,  // static addr,     from the sbb on the left
    input wire b_sc_clk_i,  // slow control clk
    input wire b_sc_rst_i,  // quasi-static, reset bar, from the sbb on the left
    input wire b_sc_sync_i,  // very slow clock (>1us), async, from the sbb on the left
    input wire b_sc_wr_i,  // slow control write, 2.5 Mbps, from the sbb on the left
    output wire b_sc_rd_o,  // slow control write, to the sbb on the left
    input wire b_srv_sr_rst_i,  // services controller shift register
    input wire b_srv_sr_clk_i,  // services controller shift register
    input wire b_srv_sr_sel_i,  // services controller shift register
    input wire [1:0] b_srv_sr_ctr_i,  // services controller shift register
    input wire b_srv_sr_data_from_lec_i,  // services controller shift register
    output wire b_srv_sr_data_from_rec_o,  // services controller shift register
    inout wire b_ubias_mon_volt_mon_io,  // global monitoring for ubias
    inout wire b_ubias_mon_curr_mon_io  // global monitoring for ubias
);

  // all inputs are to be connected to dummy load for load balancing
  // all outputs are to be tied low
  // except for `srv_sr`, which is to be looped back

  reg sbb_scrd = 1'b0;
  assign t_sc_rd_o = sbb_scrd;
  assign b_sc_rd_o = sbb_scrd;

  reg [72-1:0] sbb_tx_data = 0;
  assign t_sbb_tx_data_p_o = sbb_tx_data;
  assign t_sbb_tx_data_n_o = ~sbb_tx_data;
  assign b_sbb_tx_data_p_o = sbb_tx_data;
  assign b_sbb_tx_data_n_o = ~sbb_tx_data;

  assign t_srv_sr_data_from_rec_o = t_srv_sr_data_from_lec_i;
  assign b_srv_sr_data_from_rec_o = b_srv_sr_data_from_lec_i;

endmodule
