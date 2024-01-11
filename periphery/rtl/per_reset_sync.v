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
**  2024/01/09 Pedro Leitao    : Changed to active high reset input and output *
**                                                                             *
********************************************************************************/

module per_reset_sync (  //async reset sync release
    input  wire clk_i,
    input  wire async_reset_i,
    output wire sync_reset_o
);

  wire async_resetVoted = async_reset_i;  // extra protection level

  reg [2:0] sreg, next_sreg;
  wire [2:0] next_sregVoted = next_sreg;
  always @* begin
    next_sreg = {sreg[1:0], 1'b0};
  end

  always @(posedge clk_i or posedge async_resetVoted) begin
    if (async_resetVoted == 1'b1) begin
      sreg <= 3'b111;
    end else begin
      sreg <= next_sregVoted;
    end
  end

  assign sync_reset_o = sreg[2];

endmodule
