/* *****************************************************************************
 *  lpGBTX                                                                     *
 *  Copyright (C) 2017 GBTX Team, CERN                                         *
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
 *  file: upLinkPrbsGenerator.v
 *
 *  upLinkPrbsGenerator
 *
 *  History:
 *  2017/05/22 Szymon Kulis    : Created
 *  2023/05/10 Pedro Leitao    : Added verible waivers, adapted to ER2 stitched chip, set function to static
 *  2023/11/16 Piotr Dorosz    : changed clock gate cell to a generic definition
 *
 **/
// verilog_lint: waive-start parameter-name-style

module upLinkPrbsGenerator (
    // Clocks inputs:
    input clk40M,


    // output data:
    output reg [255:0] prbsData,

    // control signals
    input [3:0] pattern,
    input       txDataRate
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default triplicate
  // -------------------------------------------------------------------------- //
  reg  [30:0] state;
  reg  [30:0] stateTmp;
  reg  [30:0] stateNext;
  wire [30:0] stateNextVoted = stateNext;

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


  // this will work the same for the 10G mode
  wire enable = (pattern==PATTERN_PRBS7) || (pattern==PATTERN_PRBS15) ||
                (pattern==PATTERN_PRBS23) || (pattern==PATTERN_PRBS31);
  /*
  reg clkGateLatch;
  always @(clk40M or enable)
    if (!clk40M)
      clkGateLatch=enable;

  wire clk=clk40M&clkGateLatch;
*/
  wire clk40Mgated;
  //`define clk_gating_cell(INST_NAME,CLK,CLKG,ENABLE) S2CGCLRD4 INST_NAME(.CK(CLK),.E(ENABLE),.GCK(CLKG))
  //`clk_gating_cell(CG,clk40M,clk40Mgated,enable)
  clk_gate_cell clk40Mgated_preserve (
      .clk_i (clk40M),
      .en_i  (enable),
      .clkg_o(clk40Mgated)
  );

  always @(posedge clk40Mgated or negedge enable)
    if (!enable) state <= #1 31'd1;
    else state <= #1 stateNextVoted;

  // tmrg do_not_triplicate fLEN fstate prbsNextState nextBit
  function automatic [30:0] prbsNextState;
    input [5:0] fLEN;
    input [30:0] fstate;

    reg nextBit;
    begin
      nextBit = 1'bx;
      case (fLEN)
        7: nextBit = fstate[5] ^ fstate[6];
        15: nextBit = fstate[13] ^ fstate[14];
        23: nextBit = fstate[17] ^ fstate[22];
        31: nextBit = fstate[27] ^ fstate[30];
        default: nextBit = 1'bx;
      endcase

      case (fLEN)
        7: if (fstate[6:0] == 7'b0) nextBit = 1'b1;
        15: if (fstate[14:0] == 15'b0) nextBit = 1'b1;
        23: if (fstate[22:0] == 23'b0) nextBit = 1'b1;
        31: if (fstate[30:0] == 31'b0) nextBit = 1'b1;
        default: nextBit = 1'bx;
      endcase

      prbsNextState = {fstate[29:0], nextBit};
    end
  endfunction

  // synopsys translate_off
  initial begin
    state = {$urandom};
  end
  // synopsys translate_on

  wire [4:0] patternExtended = {txDataRate, pattern};
  integer i;
  always @* begin
    stateNext = 1'bx;
    prbsData  = 0;
    case (patternExtended)
      //        {TXDATARATE_5G,  PATTERN_PRBS7}:
      default: begin
        stateTmp = state;
        for (i = 0; i < 128; i = i + 1) begin
          stateTmp = prbsNextState(7, stateTmp);
          prbsData[128-i-1] = stateTmp[0];
        end
        stateNext = stateTmp;
      end
      {
        TXDATARATE_10G, PATTERN_PRBS7
      } : begin
        stateTmp = state;
        for (i = 0; i < 256; i = i + 1) begin
          stateTmp = prbsNextState(7, stateTmp);
          prbsData[256-i-1] = stateTmp[0];
        end
        stateNext = stateTmp;
      end
      {
        TXDATARATE_5G, PATTERN_PRBS31
      } : begin
        stateTmp = state;
        for (i = 0; i < 128; i = i + 1) begin
          stateTmp = prbsNextState(31, stateTmp);
          prbsData[128-i-1] = stateTmp[0];
        end
        stateNext = stateTmp;
      end
      {
        TXDATARATE_10G, PATTERN_PRBS31
      } : begin
        stateTmp = state;
        for (i = 0; i < 256; i = i + 1) begin
          stateTmp = prbsNextState(31, stateTmp);
          prbsData[256-i-1] = stateTmp[0];
        end
        stateNext = stateTmp;
      end
    endcase
  end

endmodule
