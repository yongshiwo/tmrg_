/** ****************************************************************************
 *  lpGBTX                                                                     *
 *  Copyright (C) 2011-2016 GBTX Team, CERN                                    *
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
 *******************************************************************************
 *
 *  file: upLinkScrambler.v
 *
 *  upLinkScrambler
 *
 *  Control signals :

 *  fecMode:
 *    0 - FEC 5
 *    1 - FEC 12
 *
 *  History:
 *  2016/05/30 Szymon Kulis    : Created
 *  2016/10/26 Jose Fonseca    : Completed
 *  2023/04/27 Pedro Leitao    : Modified for ER2 stitched chip
 *
 **/

module upLinkScrambler (
    // input clocks:
    input         clk,
    // input data:
    input [205:0] dataFec12,

    // control signals:
    input txDataRate,
    input reset,
    input bypass,

    // output data:
    output [205:0] scrambledDataFec12

);
  // tmrg default triplicate

  /* TODO replace with clock gating cell */
  wire clk10GFEC12 = clk & txDataRate;
  wire clk5GFEC12 = clk & ~txDataRate;

  // -----------------------------------------------------------------------------
  // --------------------- FEC 12 scramblers -------------------------------------
  // -----------------------------------------------------------------------------

  // low data rate
  scrambler51bitOrder49 FEC12L0 (
      .bypass(bypass),
      .clock(clk5GFEC12),
      .data(dataFec12[50:0]),
      .reset(reset),
      .scrambledData(scrambledDataFec12[50:00])
  );

  scrambler51bitOrder49 FEC12L1 (
      .bypass(bypass),
      .clock(clk5GFEC12),
      .data(dataFec12[101:51]),
      .reset(reset),
      .scrambledData(scrambledDataFec12[101:51])
  );

  // high data rate
  scrambler51bitOrder49 FEC12H0 (
      .bypass(bypass),
      .clock(clk10GFEC12),
      .data(dataFec12[152:102]),
      .reset(reset),
      .scrambledData(scrambledDataFec12[152:102])
  );

  scrambler53bitOrder49 FEC12H1 (
      .bypass(bypass),
      .clock(clk10GFEC12),
      .data(dataFec12[205:153]),
      .reset(reset),
      .scrambledData(scrambledDataFec12[205:153])
  );
endmodule
