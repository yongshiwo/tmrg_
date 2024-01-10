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
**  2023/11/14 Piotr Dorosz    : Created                                       *
**                                                                             *
********************************************************************************/
module lec_sbb_interfaces_wrapper (
    output wire        t_sbb_clk_p_o,      // 160 MHz clock, differential
    output wire        t_sbb_clk_n_o,      // 160 MHz clock, differential
    input  wire [71:0] t_sbb_tx_data_p_i,  // 72 160Mbps link
    input  wire [71:0] t_sbb_tx_data_n_i,  // 72 160Mbps link

    output wire        b_sbb_clk_p_o,      // 160 MHz clock, differential
    output wire        b_sbb_clk_n_o,      // 160 MHz clock, differential
    input  wire [71:0] b_sbb_tx_data_p_i,  // 72 160Mbps link
    input  wire [71:0] b_sbb_tx_data_n_i,  // 72 160Mbps link

    input  wire        sbb_clk_i,
    output wire [71:0] t_sbb_tx_data_o,
    output wire [71:0] b_sbb_tx_data_o
);

  //*** TX ***//
  // TOP
  assign #(1: 2: 3) t_sbb_clk_p_o = sbb_clk_i;
  assign #(1: 2: 3) t_sbb_clk_n_o = ~sbb_clk_i;

  // BOTTOM
  assign #(1: 2: 3) b_sbb_clk_p_o = sbb_clk_i;
  assign #(1: 2: 3) b_sbb_clk_n_o = ~sbb_clk_i;

  //*** RX ***//
  // TOP
  assign #(1: 2: 3) t_sbb_tx_data_o = t_sbb_tx_data_p_i == ~t_sbb_tx_data_n_i ? t_sbb_tx_data_p_i : 72'hxx_xxxx_xxxx_xxxx_xxxx;
  // BOTTOM
  assign #(1: 2: 3) b_sbb_tx_data_o = b_sbb_tx_data_p_i == ~b_sbb_tx_data_n_i ? b_sbb_tx_data_p_i : 72'hxx_xxxx_xxxx_xxxx_xxxx;


endmodule
