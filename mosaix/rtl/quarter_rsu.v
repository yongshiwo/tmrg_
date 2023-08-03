`timescale 1ns / 1ps

/* *****************************************************************************
 *  ER2SC                                                                      *
 *  Copyright (C) 2023 ER2SC design team, CERN                                 *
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
 *  2023/06/21 Pedro Leitao    : Created                                       *
 *                                                                             *
 ******************************************************************************/

module quarter_rsu #(
    parameter QrsuAddr               = 0,
    parameter Top1Bottom0            = 1,
    parameter NumbersOfDoubleColumns = 32,
    parameter NumbersOfRows          = 512,
    parameter FifoDepth              = 100
) (
    input wire [4:0] sbb_addr_p_i,  // static addr, from the sbb on the left
    input wire [4:0] sbb_addr_n_i,  // static addr, from the sbb on the left
    output wire [4:0] sbb_addr_p_o,  // static addr + 1, to the sbb on the right
    output wire [4:0] sbb_addr_n_o,  // static addr + 1, to the sbb on the right
    input wire sbb_clk_p_i,  // 160 MHz clock, from the sbb on the left
    input wire sbb_clk_n_i,  // 160 MHz clock, from the sbb on the left
    output wire sbb_clk_p_o,  // 160 MHz clock, to the sbb on the right
    output wire sbb_clk_n_o,  // 160 MHz clock, to the sbb on the right
    input wire sbb_rst_bar_p_i,  // quasi-static, reset bar, from the sbb on the left
    input wire sbb_rst_bar_n_i,  // quasi-static, reset bar, from the sbb on the left
    output wire sbb_rst_bar_p_o,  // quasi-static, reset bar, to the sbb on the right
    output wire sbb_rst_bar_n_o,  // quasi-static, reset bar, to the sbb on the right
    input wire sbb_sync_p_i,  // very slow clock (>1us), async, from the sbb on the left
    input wire sbb_sync_n_i,  // very slow clock (>1us), async, from the sbb on the left
    output wire sbb_sync_p_o,  // very slow clock (>1us), async, to the sbb on the right
    output wire sbb_sync_n_o,  // very slow clock (>1us), async, to the sbb on the right
    input wire sbb_scwr_p_i,  // slow control write, 2.5 Mbps, from the sbb on the left
    input wire sbb_scwr_n_i,  // slow control write, 2.5 Mbps, from the sbb on the left
    output wire sbb_scwr_p_o,  // slow control write, 2.5 Mbps, to the sbb on the right
    output wire sbb_scwr_n_o,  // slow control write, 2.5 Mbps, to the sbb on the right
    output wire sbb_scrd_p_o,  // slow control write, to the sbb on the left
    output wire sbb_scrd_n_o,  // slow control write, to the sbb on the left
    input wire sbb_scrd_p_i,  // slow control write, from the sbb on the right
    input wire sbb_scrd_n_i,  // slow control write, from the sbb on the right
    output wire [72-1:0] sbb_tx_data_p_o,  // 72x 160Mbps link, to the sbb on the left
    output wire [72-1:0] sbb_tx_data_n_o,  // 72x 160Mbps link, to the sbb on the left
    input wire [72-3-1:0] sbb_tx_data_p_i,  // 72x -3 160Mbps link, from the sbb on the right
    input wire [72-3-1:0] sbb_tx_data_n_i,  // 72x -3 160Mbps link, from the sbb on the right
    input wire sbb_pmclk_p_i,  // 2.5 MHz power mngt clk, from the sbb on the left
    input wire sbb_pmclk_n_i,  // 2.5 MHz power mngt clk, from the sbb on the left
    output wire sbb_pmclk_p_o,  // 2.5 MHz power mngt clk, to the sbb on the right
    output wire sbb_pmclk_n_o,  // 2.5 MHz power mngt clk, to the sbb on the right
    input wire sbb_pmrstb_p_i,  // power mngt, quasi-static, reset bar, from the sbb on the left
    input wire sbb_pmrstb_n_i,  // power mngt, quasi-static, reset bar, from the sbb on the left
    output wire sbb_pmrstb_p_o,  // power mngt, quasi-static, reset bar, to the sbb on the right
    output wire sbb_pmrstb_n_o,  // power mngt, quasi-static, reset bar, to the sbb on the right
    input wire sbb_pmwr_p_i,  // 2.5 Mbps power mngt write data, from the sbb on the left
    input wire sbb_pmwr_n_i,  // 2.5 Mbps power mngt write data, from the sbb on the left
    output wire sbb_pmwr_p_o,  // 2.5 Mbps power mngt write data, to the sbb on the right
    output wire sbb_pmwr_n_o,  // 2.5 Mbps power mngt write data, to the sbb on the right
    output wire sbb_pmrd_p_o,  // 2.5 Mbps power mngt read data, to the sbb on the left
    output wire sbb_pmrd_n_o,  // 2.5 Mbps power mngt read data, to the sbb on the left
    input wire sbb_pmrd_p_i,  // 2.5 Mbps power mngt read data, from the sbb on the right
    input wire sbb_pmrd_n_i,  // 2.5 Mbps power mngt read data, from the sbb on the right
    input  wire [4:0] sbb_pmaddr_p_i, // static addr, from the sbb on the left; necessary due to physical placement
    input  wire [4:0] sbb_pmaddr_n_i, // static addr, from the sbb on the left; necessary due to physical placement
    output wire [4:0] sbb_pmaddr_p_o, // static addr + 1, to the sbb on the right; necessary due to physical placement
    output wire [4:0] sbb_pmaddr_n_o // static addr + 1, to the sbb on the right; necessary due to physical placement
);




  sbb_buffer_wrapper #(
      .Top1Bottom0(Top1Bottom0)
  ) sbb_buffer_wrapper_inst (
      .sbb_addr_p_i(sbb_addr_p_i),
      .sbb_addr_n_i(sbb_addr_n_i),
      .sbb_addr_p_o(sbb_addr_p_o),
      .sbb_addr_n_o(sbb_addr_n_o),
      .sbb_addr_local_p_o(sbb_addr_local_p),
      .sbb_addr_local_n_o(sbb_addr_local_n),
      .sbb_clk_p_i(sbb_clk_p_i),
      .sbb_clk_n_i(sbb_clk_n_i),
      .sbb_clk_p_o(sbb_clk_p_o),
      .sbb_clk_n_o(sbb_clk_n_o),
      .sbb_clk_local_p_o(sbb_clk_local_p),
      .sbb_clk_local_n_o(sbb_clk_local_n),
      .sbb_rst_bar_p_i(sbb_rst_bar_p_i),
      .sbb_rst_bar_n_i(sbb_rst_bar_n_i),
      .sbb_rst_bar_p_o(sbb_rst_bar_p_o),
      .sbb_rst_bar_n_o(sbb_rst_bar_n_o),
      .sbb_rst_bar_local_p_o(sbb_rst_bar_local_p),
      .sbb_rst_bar_local_n_o(sbb_rst_bar_local_n),
      .sbb_sync_p_i(sbb_sync_p_i),
      .sbb_sync_n_i(sbb_sync_n_i),
      .sbb_sync_p_o(sbb_sync_p_o),
      .sbb_sync_n_o(sbb_sync_n_o),
      .sbb_sync_local_p_o(sbb_sync_local_p),
      .sbb_sync_local_n_o(sbb_sync_local_n),
      .sbb_scwr_p_i(sbb_scwr_p_i),
      .sbb_scwr_n_i(sbb_scwr_n_i),
      .sbb_scwr_p_o(sbb_scwr_p_o),
      .sbb_scwr_n_o(sbb_scwr_n_o),
      .sbb_scwr_local_p_o(sbb_scwr_local_p),
      .sbb_scwr_local_n_o(sbb_scwr_local_n),
      .sbb_scrd_p_o(sbb_scrd_p_o),
      .sbb_scrd_n_o(sbb_scrd_n_o),
      .sbb_scrd_p_i(sbb_scrd_p_i),
      .sbb_scrd_n_i(sbb_scrd_n_i),
      .sbb_scrd_local_p_i(sbb_scrd_local_p),
      .sbb_scrd_local_n_i(sbb_scrd_local_n),
      .sbb_tx_data_p_o(sbb_tx_data_p_o),
      .sbb_tx_data_n_o(sbb_tx_data_n_o),
      .sbb_tx_data_p_i(sbb_tx_data_p_i),
      .sbb_tx_data_n_i(sbb_tx_data_n_i),
      .sbb_tx_data_local_p_i(sbb_tx_data_local_p),
      .sbb_tx_data_local_n_i(sbb_tx_data_local_n),
      .sbb_pmclk_p_i(sbb_pmclk_p_i),
      .sbb_pmclk_n_i(sbb_pmclk_n_i),
      .sbb_pmclk_p_o(sbb_pmclk_p_o),
      .sbb_pmclk_n_o(sbb_pmclk_n_o),
      .sbb_pmclk_local_p_o(sbb_pmclk_local_p),
      .sbb_pmclk_local_n_o(sbb_pmclk_local_n),
      .sbb_pmrstb_p_i(sbb_pmrstb_p_i),
      .sbb_pmrstb_n_i(sbb_pmrstb_n_i),
      .sbb_pmrstb_p_o(sbb_pmrstb_p_o),
      .sbb_pmrstb_n_o(sbb_pmrstb_n_o),
      .sbb_pmrstb_local_p_o(sbb_pmrstb_local_p),
      .sbb_pmrstb_local_n_o(sbb_pmrstb_local_n),
      .sbb_pmwr_p_i(sbb_pmwr_p_i),
      .sbb_pmwr_n_i(sbb_pmwr_n_i),
      .sbb_pmwr_p_o(sbb_pmwr_p_o),
      .sbb_pmwr_n_o(sbb_pmwr_n_o),
      .sbb_pmwr_local_p_o(sbb_pmwr_local_p),
      .sbb_pmwr_local_n_o(sbb_pmwr_local_n),
      .sbb_pmrd_p_o(sbb_pmrd_p_o),
      .sbb_pmrd_n_o(sbb_pmrd_n_o),
      .sbb_pmrd_p_i(sbb_pmrd_p_i),
      .sbb_pmrd_n_i(sbb_pmrd_n_i),
      .sbb_pmrd_local_p_i(sbb_pmrd_local_p),
      .sbb_pmrd_local_n_i(sbb_pmrd_local_n),
      .sbb_pmaddr_p_i(sbb_pmaddr_p_i),
      .sbb_pmaddr_n_i(sbb_pmaddr_n_i),
      .sbb_pmaddr_p_o(sbb_pmaddr_p_o),
      .sbb_pmaddr_n_o(sbb_pmaddr_n_o),
      .sbb_pmaddr_local_p_o(sbb_pmaddr_local_p),
      .sbb_pmaddr_local_n_o(sbb_pmaddr_local_n)
  );


  genvar i;
  generate
    for (i = 0; i < 3; i = i + 1) begin : gen_sensor_tiles

      sensor_tile #(
          .NumbersOfDoubleColumns(NumbersOfDoubleColumns),
          .NumbersOfRows(NumbersOfRows),
          .AddrBitWidth(AddrBitWidth),
          .NumberOfRRUs(NumberOfRRUs),
          .FifoDepth(FifoDepth)
      ) sensor_tile_inst (
          .sbb_pmclk_p_i(),
          .sbb_pmclk_n_i(),
          .sbb_pmwr_p_i(),
          .sbb_pmwr_n_i(),
          .sbb_pmrd_p_o(),
          .sbb_pmrd_n_o(),
          .tile_addr_i(tile_addr),
          .sbb_addr_p_i(),
          .sbb_addr_n_i(),
          .sbb_clk_p_i(),
          .sbb_clk_n_i(),
          .sbb_rst_bar_p_i(),
          .sbb_rst_bar_n_i(),
          .sbb_sync_p_i(),
          .sbb_sync_n_i(),
          .sbb_scwr_p_i(),
          .sbb_scwr_n_i(),
          .sbb_scrd_p_o(),
          .sbb_scrd_n_o(),
          .sbb_tx_data_p_o(),
          .sbb_tx_data_n_o(),
          .auxpad_detach_pad_i(),
          .auxpad_clk_pad_i(),
          .auxpad_rst_bar_pad_i(),
          .auxpad_sync_pad_i(),
          .auxpad_scwr_pad_i(),
          .auxpad_scrd_pad_o(),
          .auxpad_tx_data_pad_o()
      );

    end
  endgenerate
endmodule
