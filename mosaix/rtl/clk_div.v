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

  reg  [5:0] div;
  reg  [5:0] next_div;
  wire [5:0] next_divVoted = next_div;

  always @* begin
    next_div = div - 1;
  end
  always @(posedge clk_i) begin
    div <= next_divVoted;
  end

  assign clk_ser_o = clk_i;

  // This resampling should be safe by design
  // negedge of div[1] is at least 6ns away from any edge of div[1] and div[2]
  // no short clock glitch is expected as we only resample quasi-static input when div == 0
  reg [1:0] cfg_wr_base_clk_rate, next_cfg_wr_base_clk_rate;
  wire [1:0] next_cfg_wr_base_clk_rateVoted = next_cfg_wr_base_clk_rate;
  always @* begin
    next_cfg_wr_base_clk_rate = div == 0 ? {cfg_wr_base_clk_rate[0], cfg_wr_base_clk_rate_i} : cfg_wr_base_clk_rate;
  end
  always @(negedge div[0]) cfg_wr_base_clk_rate <= next_cfg_wr_base_clk_rateVoted;

  /*
  // Post synthesis bug detected on code obove, togle was not happening when it was supposed to.
  // For fixing this bug, moving from negedge in div[0] to negedge in fast clk.
  // Will be a feature to be capable of changing clk base frequency at run time?
  reg [1:0] cfg_wr_base_clk_rate;
  always @(negedge clk_i)
    cfg_wr_base_clk_rate <=  div == 0 ? {cfg_wr_base_clk_rate[0], cfg_wr_base_clk_rate_i} : cfg_wr_base_clk_rate;
*/
  assign clk_base_o = cfg_wr_base_clk_rate[1] ? div[1] : div[2];
  assign clk_base_fifo_o = cfg_wr_base_clk_rate[1] ? div[1] : div[2];
  assign scclk_o = div[5];

  // synopsys translate_off
  // cadence translate_off
  initial div = $urandom;
  // synopsys translate_on
  // cadence translate_on

endmodule
