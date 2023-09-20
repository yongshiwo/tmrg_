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
**                                                                             *
********************************************************************************/



module clk_div (
    input  wire clk_i,                  // 160M clk
    output wire clk_ser_o,              // 160M clk for readout serializer clk
    output wire clk_base_o,             // 40 MHz base clk
    output wire clk_base_fifo_o,        // 40 MHz base clk for the fifos
    output wire scclk_o,                // 2.5 MHz for slow control
    input  wire cfg_wr_base_clk_rate_i  // 0 -> 20 MHz, 1 -> 40 MHz
);

  //tmrg default triplicate
  //tmrg do_not_triplicate clk_base_fifo_o
  //tmrg do_not_triplicate clk_div_v
  wire [5:0] clk_div;
  wire [5:0] clk_div_v;
  clk_div_b2 clk_div_b2_0 (
      .clk_i  (clk_i),
      .clk_o  (clk_div[0]),
      .clk_v_o(clk_div_v[0])
  );
  clk_div_b2 clk_div_b2_1 (
      .clk_i  (clk_div[0]),
      .clk_o  (clk_div[1]),
      .clk_v_o(clk_div_v[1])
  );
  clk_div_b2 clk_div_b2_2 (
      .clk_i  (clk_div[1]),
      .clk_o  (clk_div[2]),
      .clk_v_o(clk_div_v[2])
  );
  clk_div_b2 clk_div_b2_3 (
      .clk_i  (clk_div[2]),
      .clk_o  (clk_div[3]),
      .clk_v_o(clk_div_v[3])
  );
  clk_div_b2 clk_div_b2_4 (
      .clk_i  (clk_div[3]),
      .clk_o  (clk_div[4]),
      .clk_v_o(clk_div_v[4])
  );
  clk_div_b2 clk_div_b2_5 (
      .clk_i  (clk_div[4]),
      .clk_o  (clk_div[5]),
      .clk_v_o(clk_div_v[5])
  );

  // This resampling should be safe by design
  // negedge of div[1] is at least 6ns away from any edge of div[1] and div[2]
  // no short clock glitch is expected as we only resample quasi-static input when div == 0
  reg [1:0] cfg_wr_base_clk_rate, next_cfg_wr_base_clk_rate;
  wire [1:0] next_cfg_wr_base_clk_rateVoted = next_cfg_wr_base_clk_rate;
  always @* begin
    next_cfg_wr_base_clk_rate = clk_div[2:1] == 0 ? {cfg_wr_base_clk_rate[0], cfg_wr_base_clk_rate_i} : cfg_wr_base_clk_rate;
  end
  always @(posedge clk_div[0]) cfg_wr_base_clk_rate <= next_cfg_wr_base_clk_rateVoted;

  assign clk_ser_o = clk_i;
  assign clk_base_o = cfg_wr_base_clk_rate[1] ? clk_div[1] : clk_div[2];
  assign clk_base_fifo_o = cfg_wr_base_clk_rate[1] ? clk_div_v[1] : clk_div_v[2];
  assign scclk_o = clk_div[5];

endmodule


module clk_div_b2 (
    input  wire clk_i,   // clock in
    output wire clk_o,   // clock out, div2
    output wire clk_v_o  // clock out, untriplicated replica
);

  //tmrg default triplicate
  //tmrg do_not_triplicate clk_v_o
  reg  div;
  reg  next_div;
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
