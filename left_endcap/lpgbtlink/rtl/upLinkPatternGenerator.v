/* *****************************************************************************
 *  lpGBTX                                                                     *
 *  Copyright (C) 2017 GBTX Team, CERN                                          *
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
 *  file: downLinkDeinterleaver.v
 *
 *  downLinkDeinterleaver
 *
 *  History:
 *  2017/05/22 Szymon Kulis    : Created
 *  2023/04/27 Pedro Leitao    : Modified for ER2 stitched chip
 *  2023/04/28 Pedro Leitao    : Simplified pattern_gen to reduce area. Added verible waivers
 *
 **/

// verilog_lint: waive-start parameter-name-style

module upLinkPatternGenerator (
    // Clocks inputs:
    input clk40M,

    // input data:
    input [255:0] inputDataFrame,

    input [31:0] constantPattern,
    // output data:
    output reg [255:0] outputDataFrame,

    // control signals
    input [3:0] pattern,
    input       txDataRate
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default triplicate
  // -------------------------------------------------------------------------- //

  //`include "upLinkPatternGeneratorDefines.v"
  localparam TXDATARATE_5G = 1'b0;
  localparam TXDATARATE_10G = 1'b1;

  localparam [3:0] PATTERN_DATA = 0;
  localparam [3:0] PATTERN_PRBS7 = 1;
  localparam [3:0] PATTERN_PRBS15 = 2;
  localparam [3:0] PATTERN_PRBS23 = 3;
  localparam [3:0] PATTERN_PRBS31 = 4;
  localparam [3:0] PATTERN_CLK5G12 = 5;  // in 5G mode it will produce only 2.56 GHz
  localparam [3:0] PATTERN_CLK2G56 = 6;
  localparam [3:0] PATTERN_CLK1G28 = 7;
  localparam [3:0] PATTERN_CLK40M = 8;
  localparam [3:0] PATTERN_DLFRAME_10G24 = 9;  // in 5G mode it will produce only 5.12 Gbps
  localparam [3:0] PATTERN_DLFRAME_5G12 = 10;
  localparam [3:0] PATTERN_DLFRAME_2G56 = 11;
  localparam [3:0] PATTERN_CONST_PATTERN = 12;

  wire [255:0] prbsData;

  upLinkPrbsGenerator PRBSGEN (
      .clk40M(clk40M),
      .pattern(pattern),
      .prbsData(prbsData),
      .txDataRate(txDataRate)
  );

  always @* begin
    case ({
      txDataRate, pattern
    })
      // no pattern, paste input data
      {
        TXDATARATE_5G, PATTERN_DATA
      }, {
        TXDATARATE_10G, PATTERN_DATA
      } :
      outputDataFrame = inputDataFrame;

      {
        TXDATARATE_5G, PATTERN_CONST_PATTERN
      }, {
        TXDATARATE_10G, PATTERN_CONST_PATTERN
      } :
      outputDataFrame = {8{constantPattern}};

      // clock pattern @ 40 MHz
      {TXDATARATE_5G, PATTERN_CLK40M} :  outputDataFrame = {{128{1'b0}}, {64{1'b0}}, {64{1'b1}}};
      {TXDATARATE_10G, PATTERN_CLK40M} : outputDataFrame = {{128{1'b0}}, {128{1'b1}}};

      {
        TXDATARATE_5G, PATTERN_PRBS7
      }, {
        TXDATARATE_5G, PATTERN_PRBS31
      }, {
        TXDATARATE_10G, PATTERN_PRBS7
      }, {
        TXDATARATE_10G, PATTERN_PRBS31
      } :
      outputDataFrame = prbsData;

      default: outputDataFrame = {256{1'b0}};
    endcase
  end


endmodule
