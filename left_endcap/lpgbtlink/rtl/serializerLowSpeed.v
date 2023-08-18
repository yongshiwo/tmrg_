/* *****************************************************************************
 *  GBTX Project, Copyright (C) CERN                                           *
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
 *  2015/08/14 Szymon Kulis    : Created                                       *
 *  2016/11/14 Szymon Kulis    : 10                                            *
 *  2023/04/27 Pedro Leitao    : Modified for ER2 stitched chip                *
 *  2023/05/26 Pedro Leitao    : Removed tx_data_rate, forced to 5GFEC12       *
 *                                                                             *
 ***************************************************************************** */

module serializerLowSpeed (
    // Clock Inputs:
    input clk40M,
    input clk80M,
    input clk160M,
    input clk320M,

    // Data inputs:
    input [127:0] dataIn,

    // Data inputs:
    output [15:0] dataOut
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // -------------------------------------------------------------------------- //
  wire [63:0] dataInSer1;
  wire [63:0] dataInSer3;

  wire clk40M_s13g = clk40M;
  wire clk80M_s13g = clk80M;
  wire clk160M_s13g = clk160M;
  wire clk320M_s13g = clk320M;


  serDataMux SDM (
      .dataIn  (dataIn),
      .dataSer1(dataInSer1),
      .dataSer3(dataInSer3)
  );

  ser40Mto320MGroup SER1 (
      .clk40M (clk40M_s13g),
      .clk80M (clk80M_s13g),
      .clk160M(clk160M_s13g),
      .clk320M(clk320M_s13g),
      .dataIn (dataInSer1),
      .serOut (dataOut[7:0])
  );

  ser40Mto320MGroup SER3 (
      .clk40M (clk40M_s13g),
      .clk80M (clk80M_s13g),
      .clk160M(clk160M_s13g),
      .clk320M(clk320M_s13g),
      .dataIn (dataInSer3),
      .serOut (dataOut[15:8])
  );

endmodule
