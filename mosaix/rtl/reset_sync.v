/*******************************************************************************
**  MOSAIX                                                                     *
**  Copyright (C) 2023 MOSAIX design team, CERN                                *
**  www.cern.ch/mosaix                                                         *
**                                                                             *
**  This IP block is free for HEP experiments and other scientific research    *
**  purposes. Commercial exploitation of a chip containing the IP is not       *
**  permitted.  You can not redistribute the IP without written permission     *
**  from the authors. Any modifications of the IP have to be communicated back *
**  to the authors. The use of the IP should be acknowledged in publications,  *
**  public presentations, user manual, and other documents.                    *
**                                                                             *
**  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
**  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
**  FOR A PARTICULAR PURPOSE.                                                  *
**                                                                             *
**                                                                             *
**  History:                                                                   *
**  2023/05/15 Pedro Leitao    : Created                                       *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps

module reset_sync (  //async reset sync release
    input  wire clk_i,
    input  wire async_reset_b_i,
    output wire sync_reset_o
);

  wire async_reset_voted = async_reset_b_i;
  reg [2:0] sreg;
  wire [2:0] nextsreg;
  wire [2:0] nextsreg_voted = nextsreg;

  assign nextsreg = {sreg[1:0], 1'b0};
  always @(posedge clk_i or negedge async_reset_voted) begin
    if (async_reset_voted == 1'b0) begin
      sreg <= #1 3'b111;
    end else begin
      sreg <= #1 nextsreg_voted;
    end
  end

  wire reset_internal = sreg[2];
  wire reset_internal_voted = reset_internal;
  assign sync_reset_o = reset_internal_voted;

endmodule
