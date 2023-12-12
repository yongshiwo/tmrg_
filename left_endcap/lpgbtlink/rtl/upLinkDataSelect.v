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
 *  file: upLinkDataSelect.v
 *
 *  upLinkDataSelect
 *
 *  Control signals :

 *  fecMode:
 *    0 - FEC 5
 *    1 - FEC 12
 *
 *  History:
 *  2016/05/30 Szymon Kulis    : Created
 *  2016/10/19 Jose Fonseca    : Modified
 *  2023/04/27 Pedro Leitao    : Modified for ER2 stitched chip. Added verible waivers
 *
 **/

// verilog_lint: waive-start parameter-name-style
module upLinkDataSelect (
    // clocks:
    input clk,

    // input data:
    input [31:0] txDataGroup0,
    input [31:0] txDataGroup1,
    input [31:0] txDataGroup2,
    input [31:0] txDataGroup3,
    input [31:0] txDataGroup4,
    input [31:0] txDataGroup5,

    // control signals:
    input dataRate,

    // output data:
    output reg [205:0] dataFec12
);

  // tmrg default triplicate

  localparam DR10G = 1'b1;
  localparam txIC = 2'b11;  // idle state in the protocol
  localparam txEC = 2'b11;  // idle state in the protocol
  localparam txDummyFec12 = 10'b0;  // unused

  always @* begin
    dataFec12 = 0;
    if (dataRate == DR10G) begin
      dataFec12 = {
        txIC,
        txEC,
        txDummyFec12[9:0],
        txDataGroup5[31:0],
        txDataGroup4[31:0],
        txDataGroup3[31:0],
        txDataGroup2[31:0],
        txDataGroup1[31:0],
        txDataGroup0[31:0]
      };
    end else begin
      dataFec12 = {
        104'd0,
        txIC,
        txEC,
        txDummyFec12[1:0],
        txDataGroup5[15:0],
        txDataGroup4[15:0],
        txDataGroup3[15:0],
        txDataGroup2[15:0],
        txDataGroup1[15:0],
        txDataGroup0[15:0]
      };
    end
  end
endmodule
