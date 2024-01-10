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
    input GRSTB_i,
    input clk_i,
    input SCWR_i,
    output SCRD_o,
    output t_sc_sync_o,
    output b_sc_sync_o,
    input t_sc_rd_i,
    input b_sc_rd_i,
    input [5:0] sc_dagg_rd_i,
    input [7:0] sc_hsch_rd_i,
    input sc_lec_rd_i,
    output wr_o
);

  wire or_of_scrd;
  wire or_of_dagg_scrd, or_of_hsch_scrd;
  assign or_of_dagg_scrd = |sc_dagg_rd_i;
  assign or_of_hsch_scrd = |sc_hsch_rd_i;
  assign or_of_scrd = t_sc_rd_i || b_sc_rd_i || or_of_dagg_scrd || or_of_hsch_scrd || sc_lec_rd_i;

  slow_control_phy #(
      .IDLE_SIZE(8)
  ) sc_phy (
      .rst_n(!GRSTB_i), // signal polarity or the description has to be changed (as of now reset is active high!)
      .clk_i(clk_i),
      .wr_i(SCWR_i),
      .rd_o(SCRD_o),
      .clk_o(),
      .wr_o(wr_o),
      .rd_i(or_of_scrd)
  );

  assign t_sc_sync_o = 0;
  assign b_sc_sync_o = 0;

endmodule
