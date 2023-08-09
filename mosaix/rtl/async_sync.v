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
**  2023/06/21 Pedro Leitao    : Created                                       *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps

module async_sync #(
    parameter NumbersOfStages = 2
) (
    input  wire clk_i,
    input  wire async_i,
    output wire sync_o
);

  // tmrg default triplicate

  reg [NumbersOfStages-1:0] sync_rs, next_sync_rs;
  wire [NumbersOfStages-1:0] next_sync_rsVoted = next_sync_rs;

  always @* begin
    next_sync_rs = {sync_rs, async_i};
  end
  always @(posedge clk_i) begin
    sync_rs <= #1 next_sync_rsVoted;
  end

  assign sync_o = sync_rs[NumbersOfStages-1];

endmodule
