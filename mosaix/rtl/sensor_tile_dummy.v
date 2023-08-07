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
module sensor_tile_dummy #(
    parameter SensorTileIndex        = 0,
    parameter Top1Bottom0            = 1,
    parameter NumbersOfDoubleColumns = 32,
    parameter NumbersOfRows          = 512,
    parameter FifoDepth              = 100,
    parameter AddrBitWidth           = $clog2(NumbersOfRows) + 1
) (
    // control
    input  wire [4:0] sbb_addr_p_i,     // static addr; this is quarter rsu address
    input  wire [4:0] sbb_addr_n_i,     // static addr; this is quarter rsu address
    input  wire       sbb_clk_p_i,      // 160 MHz clock
    input  wire       sbb_clk_n_i,      // 160 MHz clock
    input  wire       sbb_rst_bar_p_i,  // quasi-static, reset bar
    input  wire       sbb_rst_bar_n_i,  // quasi-static, reset bar
    input  wire       sbb_sync_p_i,     // very slow clock (>1us), async
    input  wire       sbb_sync_n_i,     // very slow clock (>1us), async
    input  wire       sbb_scclk_p_i,    // 2.5 MHz slow control clock
    input  wire       sbb_scclk_n_i,    // 2.5 MHz slow control clock
    input  wire       sbb_scwr_p_i,     // 2.5 Mbps slow control write line
    input  wire       sbb_scwr_n_i,     // 2.5 Mbps slow control write line
    output wire       sbb_scrd_p_o,     // 2.5 Mbps slow control read line
    output wire       sbb_scrd_n_o,     // 2.5 Mbps slow control read line
    output wire       sbb_tx_data_p_o,  // 160 Mbps readout line
    output wire       sbb_tx_data_n_o,  // 160 Mbps readout line

    // power management
    input  wire sbb_pmclk_p_i,   // power mngt
    input  wire sbb_pmclk_n_i,   // power mngt
    input  wire sbb_pmrstb_p_i,  // power mngt
    input  wire sbb_pmrstb_n_i,  // power mngt
    input  wire sbb_pmwr_p_i,    // power mngt
    input  wire sbb_pmwr_n_i,    // power mngt
    output wire sbb_pmrd_p_o,    // power mngt
    output wire sbb_pmrd_n_o,    // power mngt

    // aux pads
    inout wire imon_pad_io,  // pad opening pin
    inout wire vmon_pad_io,  // pad opening pin
    inout wire vref_pad_io   // pad opening pin
);

  assign sbb_scrd_p_o    = 1'b0;
  assign sbb_scrd_n_o    = 1'b1;
  assign sbb_tx_data_p_o = 1'b0;
  assign sbb_tx_data_n_o = 1'b1;
  assign sbb_pmrd_p_o    = 1'b0;
  assign sbb_pmrd_n_o    = 1'b1;

endmodule
