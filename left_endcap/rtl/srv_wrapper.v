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
 *  2023/12/13 Piotr Dorosz    : Created                                       *
 *                                                                             *
 ******************************************************************************/

module srv_wrapper (
    input srv_rstb_i,
    input srv_clk_i,
    input srv_wr_i,
    output srv_rd_o,
    output t_srv_sr_rst_o,
    output t_srv_sr_clk_o,
    output t_srv_sr_sel_o,
    output [1:0] t_srv_sr_ctr_o,
    output t_srv_sr_data_from_lec_o,
    input t_srv_sr_data_from_rec_i,
    output b_srv_sr_rst_o,
    output b_srv_sr_clk_o,
    output b_srv_sr_sel_o,
    output [1:0] b_srv_sr_ctr_o,
    output b_srv_sr_data_from_lec_o,
    input b_srv_sr_data_from_rec_i
);

  slow_control_phy #(
      .IDLE_SIZE(8)
  ) pm_phy (
      .rst_n(!srv_rstb_i),
      .clk_i(srv_clk_i),
      .wr_i (srv_wr_i),
      .rd_o (srv_rd_o),
      .clk_o(),
      .wr_o (),
      .rd_i ()
  );

  assign t_srv_sr_rst_o = 0;
  assign t_srv_sr_clk_o = 0;
  assign t_srv_sr_sel_o = 0;
  assign t_srv_sr_ctr_o = 0;
  assign t_srv_sr_data_from_lec_o = 0;
  assign b_srv_sr_rst_o = 0;
  assign b_srv_sr_clk_o = 0;
  assign b_srv_sr_sel_o = 0;
  assign b_srv_sr_ctr_o = 0;
  assign b_srv_sr_data_from_lec_o = 0;

endmodule
