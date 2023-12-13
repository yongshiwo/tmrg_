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
    input rst_n,
    input clk_i,
    input wr_i,
    output rd_o,
    output scclk_o,
    output scwr_o,
    input t_sbb_scrd_i,
    input b_sbb_scrd_i,
    input [5:0] dagg_scrd_i,
    input [7:0] hsch_scrd_i,
    input lec_core_scrd_i
);

  wire or_of_scrd;
  wire or_of_dagg_scrd, or_of_hsch_scrd;
  assign or_of_dagg_scrd = |dagg_scrd_i;
  assign or_of_hsch_scrd = |hsch_scrd_i;
  assign or_of_scrd = t_sbb_scrd_i || b_sbb_scrd_i || or_of_dagg_scrd || or_of_hsch_scrd || lec_core_scrd_i;

  slow_control_phy #(
      .IDLE_SIZE(8)
  ) sc_phy (
      .rst_n(rst_n), // signal polarity or the description has to be changed (as of now reset is active high!)
      .clk_i(clk_i),
      .wr_i(wr_i),  // manchester encoded input to the ASIC
      .rd_o(rd_o),  // manchester encoded output of the ASIC
      .clk_o(scclk_o),  // clock recovered from manchester input data
      .wr_o(scwr_o),  // recovered NRZ data
      .rd_i(or_of_scrd)  // NRZ response data from endpoint. this must be manchester encoded
  );


endmodule
