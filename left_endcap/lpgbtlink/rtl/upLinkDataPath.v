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
 *  file: upLinkDataPath.v
 *
 *  upLinkDataPath
 *
 *  History:
 *  2016/05/20 Szymon Kulis    : Created
 *  2016/10/25 Jose Foseca     : Modified
 *  2016/12/08 Szymon Kulis    : BERT generator added
 *  2023/04/27 Pedro Leitao    : Modified for ER2 stitched chip
 *  2023/05/26 Pedro Leitao    : Removed tx_data_rate, forced to 5GFEC12
 *  2023/07/04 Piotr Dorosz    : Tailored dataFec12 size to 5GFEC12
 *
 **/


module upLinkDataPath (
    // input cloks:
    input clk40M,

    // input data:
    input [15:0] txData0,
    input [15:0] txData1,
    input [15:0] txData2,
    input [15:0] txData3,
    input [15:0] txData4,
    input [15:0] txData5,

    // controll signals
    input          scramblerBypass,
    input          interleaverBypass,
    input          fecBypass,
    input          scramblerReset,
    // output data
    output [127:0] upLinkFrame
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default triplicate
  // -------------------------------------------------------------------------- //

  wire [101:0] dataFec12;

  upLinkDataSelect ULDS (
      .clk(clk40M),
      .dataFec12(dataFec12),
      .txDataGroup0(txData0),
      .txDataGroup1(txData1),
      .txDataGroup2(txData2),
      .txDataGroup3(txData3),
      .txDataGroup4(txData4),
      .txDataGroup5(txData5)
  );

  wire [101:0] scrambledDataFec12;

  upLinkScrambler UPS (
      .bypass(scramblerBypass),
      .clk(clk40M),
      .dataFec12(dataFec12),
      .reset(scramblerReset),
      .scrambledDataFec12(scrambledDataFec12)
  );

  wire [23:0] fec12_enc, fec12;

  upLinkFECEncoder ULFE (
      .dataFec12(scrambledDataFec12),
      .fec12(fec12_enc)
  );

  assign fec12 = (fecBypass) ? 24'd0 : fec12_enc;

  upLinkInterleaver ULI (
      .clk(clk40M),
      .bypass(interleaverBypass),
      .dataFec12(scrambledDataFec12),
      .fec12(fec12),
      .upLinkFrame(upLinkFrame)
  );

endmodule
