/* *****************************************************************************
 *  MOSAIX                                                                     *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                *
 *  www.cern.ch/mosaix                                                         *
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
 *                                                                             *
 *  History:                                                                   *
 *  2023/08/03 Pedro Leitao    : Created                                       *
 *  2024/01/08 Pedro Leitao    : Updated model to sampled sbb data             *
 *                                                                             *
 ******************************************************************************/

module sbb_buffer_wrapper (
    input  wire       sbb_clk_p_i,        // 160 MHz clock, from the sbb on the left
    input  wire       sbb_clk_n_i,        // 160 MHz clock, from the sbb on the left
    output wire       sbb_clk_p_o,        // 160 MHz clock, to the sbb on the right
    output wire       sbb_clk_n_o,        // 160 MHz clock, to the sbb on the right
    output wire [2:0] sbb_clk_local_p_o,  // 160 MHz clock, to each tile
    output wire [2:0] sbb_clk_local_n_o,  // 160 MHz clock, to each tile

    output wire [71:0] sbb_tx_data_p_o,        // 72x 160Mbps link, to the sbb on the left
    output wire [71:0] sbb_tx_data_n_o,        // 72x 160Mbps link, to the sbb on the left
    input  wire [71:0] sbb_tx_data_p_i,        // 72x160Mbps link, from the sbb on the right
    input  wire [71:0] sbb_tx_data_n_i,        // 72x160Mbps link, from the sbb on the right
    input  wire [ 2:0] sbb_tx_data_local_p_i,  // 160Mbps link, from each tile
    input  wire [ 2:0] sbb_tx_data_local_n_i,  // 160Mbps link, from each tile

    input wire [7:0] cfg_i  // configuration bits from pm-sc
);

  // start of model
  // forwarding of signals
  assign sbb_clk_p_o = sbb_clk_p_i;
  assign sbb_clk_n_o = sbb_clk_n_i;
  assign sbb_clk_local_p_o = {3{sbb_clk_p_i}};
  assign sbb_clk_local_n_o = {3{sbb_clk_n_i}};

  // data resampling scheme
  wire sbb_clk;
  reg [71:0] sbb_tx_data_p;
  reg [71:0] sbb_tx_data_n;

  assign sbb_clk = sbb_clk_p_i;
  always @(posedge sbb_clk) sbb_tx_data_p <= {sbb_tx_data_p_i[68:0], sbb_tx_data_local_p_i};
  always @(posedge sbb_clk) sbb_tx_data_n <= {sbb_tx_data_n_i[68:0], sbb_tx_data_local_n_i};

  assign sbb_tx_data_p_o = sbb_tx_data_p;
  assign sbb_tx_data_n_o = sbb_tx_data_n;

  // end of model
endmodule
