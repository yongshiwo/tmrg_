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
 *  file: upLinkInterleaver.v
 *
 *  upLinkInterleaver
 *
 *  History:
 *  2016/05/30 Szymon Kulis    : Created File
 *  2016/10/26 Jose Fonseca    : Implemented and completed
 *  2023/04/27 Pedro Leitao    : Modified for ER2 stitched chip
 *  2023/05/26 Pedro Leitao    : Removed tx_data_rate, forced to 5GFEC12
 *
 **/

module upLinkInterleaver (
    // clocks:
    input clk,

    // input data (and fec codes)
    input [101:0] dataFec12,
    input [ 23:0] fec12,

    // control signals
    input bypass,

    // output data:
    output reg [127:0] upLinkFrame
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default triplicate
  // -------------------------------------------------------------------------- //
  localparam HEADER = 2'b10;

  always @(dataFec12 or fec12 or bypass) begin

    if (bypass) upLinkFrame[127:0] = {HEADER, dataFec12, fec12[23:0]};
    else begin
      upLinkFrame[127:0] = {
        HEADER,
        dataFec12[101:100],
        dataFec12[67:66],
        dataFec12[33:32],
        dataFec12[99:96],
        dataFec12[65:62],
        dataFec12[31:28],
        dataFec12[95:92],
        dataFec12[61:58],
        dataFec12[27:24],
        dataFec12[91:88],
        dataFec12[57:54],
        dataFec12[23:20],
        dataFec12[87:84],
        dataFec12[53:50],
        dataFec12[19:16],
        dataFec12[83:80],
        dataFec12[49:46],
        dataFec12[15:12],
        dataFec12[79:76],
        dataFec12[45:42],
        dataFec12[11:8],
        dataFec12[75:72],
        dataFec12[41:38],
        dataFec12[7:4],
        dataFec12[71:68],
        dataFec12[37:34],
        dataFec12[3:0],
        fec12[23:20],
        fec12[15:12],
        fec12[7:4],
        fec12[19:16],
        fec12[11:8],
        fec12[3:0]
      };
    end
  end

endmodule
