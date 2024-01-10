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
**  2023/08/03 Pedro Leitao    : Created                                       *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps
module pdomain_periphery_interfaces_wrapper (
    input  wire [4:0] sbb_addr_i,
    output wire [4:0] sbb_addr_o,

    input  wire sbb_clk_p_i,
    input  wire sbb_clk_n_i,
    output wire sbb_clk_o,

    input  wire sc_rst_i,
    output wire sc_rst_o,

    input  wire sc_sync_i,
    output wire sc_sync_o,

    input  wire sc_wr_i,
    output wire sc_wr_o,

    input  wire sc_rd_i,
    output wire sc_rd_o,

    input  wire sbb_tx_data_i,
    output wire sbb_tx_data_p_o,
    output wire sbb_tx_data_n_o
);

  // tmrg default do_not_triplicate

  // RX
  assign sbb_addr_o = sbb_addr_i;
  assign sbb_clk_o = sbb_clk_p_i == ~sbb_clk_n_i ? sbb_clk_p_i : 1'bx;
  assign sc_rst_o = sc_rst_i;
  assign sc_sync_o = sc_sync_i;
  assign sc_wr_o = sc_wr_i;

  // TX
  assign sc_rd_o = sc_rd_i;
  assign sbb_tx_data_p_o = sbb_tx_data_i;
  assign sbb_tx_data_n_o = ~sbb_tx_data_i;

endmodule
