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
 *  Controll signals :

 *  fecMode:
 *    0 - FEC 5
 *    1 - FEC 12
 *
 *  History:
 *  2016/05/30 Szymon Kulis    : Created
 *  2016/10/19 Jose Fonseca    : Modified
 *  2023/04/27 Pedro Leitao    : Modified for ER2 stitched chip. Added verible waivers
 *  2023/05/26 Pedro Leitao    : Removed tx_data_rate, this is now only 5GFEC12
 *  2023/07/04 Piotr Dorosz    : Tailored dataFec12 size to 5GFEC12
 *
 **/

// verilog_lint: waive-start parameter-name-style
module upLinkDataSelect (
    // clocks:
    input clk,

    // input data:
    input [15:0] txDataGroup0,
    input [15:0] txDataGroup1,
    input [15:0] txDataGroup2,
    input [15:0] txDataGroup3,
    input [15:0] txDataGroup4,
    input [15:0] txDataGroup5,

    // output data:
    output reg [101:0] dataFec12
);

  // tmrg default triplicate

  localparam txIC = 2'b11;  // idle state in the protocol
  localparam txEC = 2'b11;  // idle state in the protocol
  localparam txDummyFec12 = 10'b0;  // unsued

  always @* begin
    dataFec12 = {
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
endmodule
