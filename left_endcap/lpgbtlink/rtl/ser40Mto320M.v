/* ******************************************************************************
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
 *  2023/04/27 Pedro Leitao    : Created                                       *
 *  2023/04/27 Piotr Dorosz    : Asigning bits in pairs to specific channel    *
 *                                                                             *
 **************************************************************************** */
`timescale 1 ps / 1 ps

module ser40Mto320MGroup (
    // Clock Inputs:
    input clk40M,
    input clk80M,
    input clk160M,
    input clk320M,

    // Data inputs:
    input [63:0] dataIn,

    output [7:0] serOut
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // -------------------------------------------------------------------------- //

  wire [15:0] dataChn3 = {
    dataIn[63],
    dataIn[62],
    dataIn[55],
    dataIn[54],
    dataIn[47],
    dataIn[46],
    dataIn[39],
    dataIn[38],
    dataIn[31],
    dataIn[30],
    dataIn[23],
    dataIn[22],
    dataIn[15],
    dataIn[14],
    dataIn[7],
    dataIn[6]
  };

  wire [15:0] dataChn2 = {
    dataIn[61],
    dataIn[60],
    dataIn[53],
    dataIn[52],
    dataIn[45],
    dataIn[44],
    dataIn[37],
    dataIn[36],
    dataIn[29],
    dataIn[28],
    dataIn[21],
    dataIn[20],
    dataIn[13],
    dataIn[12],
    dataIn[5],
    dataIn[4]
  };

  wire [15:0] dataChn1 = {
    dataIn[59],
    dataIn[58],
    dataIn[51],
    dataIn[50],
    dataIn[43],
    dataIn[42],
    dataIn[35],
    dataIn[34],
    dataIn[27],
    dataIn[26],
    dataIn[19],
    dataIn[18],
    dataIn[11],
    dataIn[10],
    dataIn[3],
    dataIn[2]
  };

  wire [15:0] dataChn0 = {
    dataIn[57],
    dataIn[56],
    dataIn[49],
    dataIn[48],
    dataIn[41],
    dataIn[40],
    dataIn[33],
    dataIn[32],
    dataIn[25],
    dataIn[24],
    dataIn[17],
    dataIn[16],
    dataIn[9],
    dataIn[8],
    dataIn[1],
    dataIn[0]
  };

  ser40Mto320M SER0 (
      .clk160M(clk160M),
      .clk320M(clk320M),
      .clk40M (clk40M),
      .clk80M (clk80M),
      .dataIn (dataChn0),
      .serOut (serOut[1:0])
  );

  ser40Mto320M SER1 (
      .clk160M(clk160M),
      .clk320M(clk320M),
      .clk40M (clk40M),
      .clk80M (clk80M),
      .dataIn (dataChn1),
      .serOut (serOut[3:2])
  );

  ser40Mto320M SER2 (
      .clk160M(clk160M),
      .clk320M(clk320M),
      .clk40M (clk40M),
      .clk80M (clk80M),
      .dataIn (dataChn2),
      .serOut (serOut[5:4])
  );

  ser40Mto320M SER3 (
      .clk160M(clk160M),
      .clk320M(clk320M),
      .clk40M (clk40M),
      .clk80M (clk80M),
      .dataIn (dataChn3),
      .serOut (serOut[7:6])
  );


endmodule


module ser40Mto320M (
    // Clock Inputs:
    input clk40M,
    input clk80M,
    input clk160M,
    input clk320M,

    // Data inputs:
    input [15:0] dataIn,

    // Data output
    output [1:0] serOut
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // -------------------------------------------------------------------------- //

  reg [15:0] D0;
  reg [ 7:0] S1;
  reg [ 7:0] D1;
  reg [ 3:0] S2;
  reg [ 3:0] D2;
  reg [ 1:0] S3;
  reg [ 1:0] D3;

  always @(posedge clk40M)
    D0 <= #100{
      dataIn[15],
      dataIn[7],
      dataIn[11],
      dataIn[3],
      dataIn[13],
      dataIn[5],
      dataIn[9],
      dataIn[1],
      dataIn[14],
      dataIn[6],
      dataIn[10],
      dataIn[2],
      dataIn[12],
      dataIn[4],
      dataIn[8],
      dataIn[0]
    };

  always @(clk40M or D0)
    if (!clk40M)  // has to be inverted here, as we sample 40 MHz data on posedge!
      S1 = {D0[14], D0[12], D0[10], D0[8], D0[6], D0[4], D0[2], D0[0]};
    else S1 = {D0[15], D0[13], D0[11], D0[9], D0[7], D0[5], D0[3], D0[1]};

  always @(negedge clk80M) D1 <= #100 S1;

  always @(clk80M or D1)
    if (clk80M) S2 = {D1[6], D1[4], D1[2], D1[0]};
    else S2 = {D1[7], D1[5], D1[3], D1[1]};

  always @(negedge clk160M) D2 <= #100 S2;

  always @(clk160M or D2)
    if (clk160M) S3 = {D2[2], D2[0]};
    else S3 = {D2[3], D2[1]};

  always @(negedge clk320M) D3 <= #100 S3;

  assign serOut = D3;

endmodule
