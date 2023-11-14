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
module sbb_periphery_interfaces_wrapper (
    input wire [4:0] sbb_tile_addr_p_i,
    input wire [4:0] sbb_tile_addr_n_i,
    input wire sbb_clk_p_i,
    input wire sbb_clk_n_i,
    input wire sbb_rst_bar_p_i,
    input wire sbb_rst_bar_n_i,
    input wire sbb_sync_p_i,
    input wire sbb_sync_n_i,
    input wire sbb_scclk_p_i,  // 2.5 MHz slow control clock
    input wire sbb_scclk_n_i,  // 2.5 MHz slow control clock
    input wire sbb_scwr_p_i,
    input wire sbb_scwr_n_i,
    output wire sbb_scrd_p_o,
    output wire sbb_scrd_n_o,
    output wire sbb_tx_data_p_o,
    output wire sbb_tx_data_n_o,

    output wire [4:0] sbb_tile_addr_o,
    output wire sbb_clk_o,
    output wire sbb_rst_bar_o,
    output wire sbb_sync_o,
    output wire sbb_scclk_o,
    output wire sbb_scwr_o,
    input wire sbb_scrd_i,
    input wire sbb_tx_data_i,

    inout wire bias_io,
    input wire [4:0] sbb_tx_cal_i,
    input wire en_i  // d2s or s2d enable
);

  // tmrg default do_not_triplicate

  // RX
  assign #(1: 2: 3) sbb_tile_addr_o = sbb_tile_addr_p_i == ~sbb_tile_addr_n_i ? sbb_tile_addr_p_i : 5'bx_xxxx;
  assign #(1: 2: 3) sbb_clk_o = sbb_clk_p_i == ~sbb_clk_n_i ? sbb_clk_p_i : 1'bx;
  assign #(1: 2: 3) sbb_rst_bar_o = sbb_rst_bar_p_i == ~sbb_rst_bar_n_i ? sbb_rst_bar_p_i : 1'bx;
  assign #(1: 2: 3) sbb_sync_o = sbb_sync_p_i == ~sbb_sync_n_i ? sbb_sync_p_i : 1'bx;
  assign #(1: 2: 3) sbb_scclk_o = sbb_scclk_p_i == ~sbb_scclk_n_i ? sbb_scclk_p_i : 1'bx;
  assign #(1: 2: 3) sbb_scwr_o = sbb_scwr_p_i == ~sbb_scwr_n_i ? sbb_scwr_p_i : 1'bx;

  // TX
  assign #(1: 2: 3) sbb_scrd_p_o = sbb_scrd_i;
  assign #(1: 2: 3) sbb_scrd_n_o = ~sbb_scrd_i;
  assign #(1: 2: 3) sbb_tx_data_p_o = sbb_tx_data_i;
  assign #(1: 2: 3) sbb_tx_data_n_o = ~sbb_tx_data_i;

endmodule
