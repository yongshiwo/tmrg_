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

module sc_wrapper (
    input sc_rstb_i,
    input sc_clk_i,
    input sc_wr_i,
    output sc_rd_o,
    input sc_sync_i,
    output sc_clk_o,
    output sc_wr_o,
    input sbb_t_sc_rd_i,
    input sbb_b_sc_rd_i,
    input [5:0] lec_dagg_sc_rd_i,
    input [7:0] lec_hsch_sc_rd_i,
    input lec_sc_rd_i,
    output sbb_t_sc_sync_o,
    output sbb_b_sc_sync_o
);

  wire or_of_scrd;
  wire or_of_dagg_scrd, or_of_hsch_scrd;
  assign or_of_dagg_scrd = |lec_dagg_sc_rd_i;
  assign or_of_hsch_scrd = |lec_hsch_sc_rd_i;
  assign or_of_scrd = sbb_t_sc_rd_i || sbb_b_sc_rd_i || or_of_dagg_scrd || or_of_hsch_scrd || lec_sc_rd_i;

  slow_control_phy #(
      .IDLE_SIZE(8)
  ) sc_phy (
      .rst_n(!sc_rstb_i), // signal polarity or the description has to be changed (as of now reset is active high!)
      .clk_i(sc_clk_i),
      .wr_i(sc_wr_i),
      .rd_o(sc_rd_o),
      .clk_o(sc_clk_o),
      .wr_o(sc_wr_o),
      .rd_i(or_of_scrd)
  );

  assign sbb_t_sc_sync_o = sc_sync_i;
  assign sbb_b_sc_sync_o = sc_sync_i;

endmodule
