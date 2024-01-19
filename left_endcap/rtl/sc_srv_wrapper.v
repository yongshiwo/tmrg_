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

module sc_srv_wrapper (
    // pads
    input  sc_srv_rst_i,
    input  sc_srv_clk_i,
    input  sc_srv_sync_i,
    input  sc_wr_i,
    output sc_rd_o,
    input  srv_wr_i,
    output srv_rd_o,

    // lec_core
    output sc_clk_o,
    output sc_wr_o,
    input [7:0] lec_hsch_sc_rd_i,
    input lec_sc_rd_i,

    // sbb
    output wire       t_sc_clk_o,                // slow control clk
    output wire       t_sc_rst_o,                // quasi-static, reset
    output wire       t_sc_sync_o,               // very slow clock (>1us), async
    output wire       t_sc_wr_o,                 // slow control write, 2.5 Mbps
    input  wire       t_sc_rd_i,                 // slow control read
    output wire       t_srv_sr_rst_o,            // services controller shift register
    output wire       t_srv_sr_clk_o,            // services controller shift register
    output wire       t_srv_sr_sel_o,            // services controller shift register
    output wire [1:0] t_srv_sr_ctr_o,            // services controller shift register
    output wire       t_srv_sr_data_from_lec_o,  // services controller shift register
    input  wire       t_srv_sr_data_from_rec_i,  // services controller shift register

    output wire       b_sc_clk_o,                // slow control clk
    output wire       b_sc_rst_o,                // quasi-static, reset
    output wire       b_sc_sync_o,               // very slow clock (>1us), async
    output wire       b_sc_wr_o,                 // slow control write, 2.5 Mbps
    input  wire       b_sc_rd_i,                 // slow control read
    output wire       b_srv_sr_rst_o,            // services controller shift register
    output wire       b_srv_sr_clk_o,            // services controller shift register
    output wire       b_srv_sr_sel_o,            // services controller shift register
    output wire [1:0] b_srv_sr_ctr_o,            // services controller shift register
    output wire       b_srv_sr_data_from_lec_o,  // services controller shift register
    input  wire       b_srv_sr_data_from_rec_i   // services controller shift register
);

  wire or_of_scrd;
  wire or_of_hsch_scrd;
  assign or_of_hsch_scrd = |lec_hsch_sc_rd_i;
  assign or_of_scrd = t_sc_rd_i || b_sc_rd_i || or_of_hsch_scrd || lec_sc_rd_i;

  // core slow control logic
  slow_control_phy #(
      .IDLE_SIZE(8)
  ) sc_phy (
      .rst_n(sc_srv_rst_i), // signal polarity or the description has to be changed (as of now reset is active high!)
      .clk_i(sc_srv_clk_i),
      .wr_i(sc_wr_i),
      .rd_o(sc_rd_o),
      .clk_o(sc_clk_o),
      .wr_o(sc_wr_o),
      .rd_i(or_of_scrd)
  );

  // services controller logic
  slow_control_phy #(
      .IDLE_SIZE(8)
  ) pm_phy (
      .rst_n(sc_srv_rst_i),
      .clk_i(sc_srv_clk_i),
      .wr_i (srv_wr_i),
      .rd_o (srv_rd_o),
      .clk_o(),
      .wr_o (),
      .rd_i ()
  );

  assign t_sc_rst_o = sc_srv_rst_i;
  assign t_sc_sync_o = sc_srv_sync_i;
  assign t_sc_wr_o = sc_wr_o;
  assign t_srv_sr_rst_o = sc_srv_rst_i;
  assign t_srv_sr_clk_o = 0;
  assign t_srv_sr_sel_o = 0;
  assign t_srv_sr_ctr_o = 0;
  assign t_srv_sr_data_from_lec_o = 0;
  assign t_sc_clk_o = sc_clk_o;

  assign b_sc_rst_o = sc_srv_rst_i;
  assign b_sc_sync_o = sc_srv_sync_i;
  assign b_sc_wr_o = sc_wr_o;
  assign b_srv_sr_rst_o = sc_srv_rst_i;
  assign b_srv_sr_clk_o = 0;
  assign b_srv_sr_sel_o = 0;
  assign b_srv_sr_ctr_o = 0;
  assign b_srv_sr_data_from_lec_o = 0;
  assign b_sc_clk_o = sc_clk_o;

endmodule
