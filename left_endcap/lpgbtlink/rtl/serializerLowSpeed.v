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
 *                                                                             *
 ***************************************************************************** */

module serializerLowSpeed (
    // Clock Inputs:
    input clk40M,
    input clk80M,
    input clk160M,
    input clk320M,

    // Data inputs:
    input [255:0] dataIn,

    // Data inputs:
    output [31:0] dataOut,

    // Control inputs:
    input txDataRate,
    input enable
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // -------------------------------------------------------------------------- //
  wire [31:0] dataOut_0;
  wire [31:0] dataOut_1;
  wire [31:0] dataOut_2;
  wire [63:0] dataInSer0;
  wire [63:0] dataInSer1;
  wire [63:0] dataInSer2;
  wire [63:0] dataInSer3;

  wire enable_s02 = (enable & txDataRate);
  wire clk40M_s02g = clk40M & (enable_s02);
  wire clk80M_s02g = clk80M & (enable_s02);
  wire clk160M_s02g = clk160M & (enable_s02);
  wire clk320M_s02g = clk320M & (enable_s02);

  wire clk40M_s13g = clk40M & (enable);
  wire clk80M_s13g = clk80M & (enable);
  wire clk160M_s13g = clk160M & (enable);
  wire clk320M_s13g = clk320M & (enable);


  serDataMux SDM (
      .dataIn(dataIn),
      .dataSer0(dataInSer0),
      .dataSer1(dataInSer1),
      .dataSer2(dataInSer2),
      .dataSer3(dataInSer3),
      .txDataRate(txDataRate)
  );

  ser40Mto320MGroup SER0 (
      .clk40M (clk40M_s02g),
      .clk80M (clk80M_s02g),
      .clk160M(clk160M_s02g),
      .clk320M(clk320M_s02g),
      .dataIn (dataInSer0),
      .serOut (dataOut_0[7:0])
  );

  ser40Mto320MGroup SER1 (
      .clk40M (clk40M_s13g),
      .clk80M (clk80M_s13g),
      .clk160M(clk160M_s13g),
      .clk320M(clk320M_s13g),
      .dataIn (dataInSer1),
      .serOut (dataOut_0[15:8])
  );

  ser40Mto320MGroup SER2 (
      .clk40M (clk40M_s02g),
      .clk80M (clk80M_s02g),
      .clk160M(clk160M_s02g),
      .clk320M(clk320M_s02g),
      .dataIn (dataInSer2),
      .serOut (dataOut_0[23:16])
  );

  ser40Mto320MGroup SER3 (
      .clk40M (clk40M_s13g),
      .clk80M (clk80M_s13g),
      .clk160M(clk160M_s13g),
      .clk320M(clk320M_s13g),
      .dataIn (dataInSer3),
      .serOut (dataOut_0[31:24])
  );

  /*
  genvar i;
  generate
    for(i=0;i<16;i=i+1)
      begin : del
        DEL005 d0_preserve (.I(dataOut_0[i]), .Z(dataOut_1[i]));
        DEL01  d1_preserve (.I(dataOut_1[i]), .Z(dataOut_2[i]));
        CKBD8  b0_preserve (.I(dataOut_2[i]), .Z(dataOut[i]));
      end
  endgenerate
  */

  assign dataOut_1 = dataOut_0;
  assign dataOut_2 = dataOut_1;
  assign dataOut   = dataOut_2;
endmodule
