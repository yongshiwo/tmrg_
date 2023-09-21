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
**  2023/09/04 Manuel Viqueira Rodriguez    : Fixing post-synthesis bug        *
**  2023/09/20 Pedro Leitao    : replaced divider with ripple counter for      *
**                                power efficiency                             *
**                                                                             *
********************************************************************************/



module clk_div (
    input  wire clk_i,              // 160M clk
    output wire clk_160Mser_o,      // 160M clk for readout serializer clk
    output wire clk_40Mbase_o,      // 40M MHz base clk
    output wire clk_40Mbase_fifo_o  // 40M MHz base clk for the fifos
);

  //tmrg default triplicate
  //tmrg do_not_triplicate clk_i
  //tmrg do_not_triplicate clk_40Mbase_fifo_o
  //tmrg do_not_triplicate clk_160Mser_o
  //tmrg do_not_triplicate clk_div_v

  wire [2:0] clk_div;
  wire [2:0] clk_div_v;
  clk_div_b2 clk_div_b2_0 (  // 160M div 2 = 80M
      .clk_i  (clk_i),
      .clk_o  (clk_div[0]),
      .clk_v_o(clk_div_v[0])
  );
  clk_div_b2 clk_div_b2_1 (  // 80M div2 = 40M
      .clk_i  (clk_div[0]),
      .clk_o  (clk_div[1]),
      .clk_v_o(clk_div_v[1])
  );

  assign clk_160Mser_o      = clk_i;
  assign clk_40Mbase_o      = clk_div[1];
  assign clk_40Mbase_fifo_o = clk_div_v[1];

endmodule


module clk_div_b2 (
    input  wire clk_i,   // clock in
    output wire clk_o,   // clock out, div2
    output wire clk_v_o  // clock out, untriplicated replica
);

  //tmrg default triplicate
  //tmrg do_not_triplicate clk_v_o
  reg div, next_div;
  wire next_divVoted = next_div;

  always @* begin
    next_div = div - 1;
  end
  always @(posedge clk_i) begin
    div <= next_divVoted;
  end

  assign clk_o   = div;
  assign clk_v_o = div;

  // synopsys translate_off
  // cadence translate_off
  initial div = $urandom;
  // synopsys translate_on
  // cadence translate_on

endmodule
