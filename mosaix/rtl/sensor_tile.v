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
 *                                                                             *
 ******************************************************************************/

`timescale 1ps / 1ps
module sensor_tile #(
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
    input  wire       sbb_scclk_p_i,    //
    input  wire       sbb_scclk_n_i,    //
    input  wire       sbb_scwr_p_i,     //
    input  wire       sbb_scwr_n_i,     //
    output wire       sbb_scrd_p_o,     //
    output wire       sbb_scrd_n_o,     //
    output wire       sbb_tx_data_p_o,  //
    output wire       sbb_tx_data_n_o,  //

    // power management
    input wire sbb_pmclk_p_i,
    input wire sbb_pmclk_n_i,
    input wire sbb_pmrstb_p_i,
    input wire sbb_pmrstb_n_i,
    input wire sbb_pmwr_p_i,
    input wire sbb_pmwr_n_i,
    output wire sbb_pmrd_p_o,
    output wire sbb_pmrd_n_o,
    input wire [4:0] sbb_pmaddr_p_i,  // static addr; this is quarter rsu address
    input wire [4:0] sbb_pmaddr_n_i,  // static addr; this is quarter rsu address

    input  wire auxpad_detach_pad_i,   // pad opening pin; not propagated to chip edge at the moment
    input  wire auxpad_clk_pad_i,      // pad opening pin; not propagated to chip edge at the moment
    input  wire auxpad_rst_bar_pad_i,  // pad opening pin; not propagated to chip edge at the moment
    input  wire auxpad_sync_pad_i,     // pad opening pin; not propagated to chip edge at the moment
    input  wire auxpad_scwr_pad_i,     // pad opening pin; not propagated to chip edge at the moment
    output wire auxpad_scrd_pad_o,     // pad opening pin; not propagated to chip edge at the moment
    output wire auxpad_tx_data_pad_o   // pad opening pin; not propagated to chip edge at the moment

);
  // ////////////////////////////////////////////////////////////////
  // Wires
  wire ubias_scrd_per_side, ubias_scrd_ubias_side;  // these interface the unit bias
  wire ubias_scwr_per_side, ubias_scwr_ubias_side;  // these interface the unit bias
  wire ubias_scclk_per_side, ubias_scclk_ubias_side;  // these interface the unit bias

  wire [NumbersOfDoubleColumns-1:0] pe_frame_pulse;  // frame pulse
  wire [NumbersOfDoubleColumns-1:0] pe_pixel_reset_bar;  // clear pixel per submatrix
  wire [NumbersOfDoubleColumns-1:0] pe_clear_intg;      // global integration FF clear, level sensitive
  wire [NumbersOfDoubleColumns-1:0] pe_clear_ro;  // global readout FF clear, level sensitive
  wire [NumbersOfDoubleColumns*AddrBitWidth-1:0]  pe_pixel_addr;      // pixel addr per PE. `AddrBitWidth` addr with depth of `NumberOfRRUs*NumbersOfPePerPixelMatrix`
  wire [NumbersOfDoubleColumns-1:0] pe_valid_hit_i;  // high if there is data

  wire auxpad_detach;
  wire auxpad_clk;
  wire auxpad_rst_bar;
  wire auxpad_sync;
  wire auxpad_scwr;
  wire auxpad_scrd;
  wire auxpad_tx_data;

  // ////////////////////////////////////////////////////////////////
  // Periphery
  periphery_wrapper #(
      .NumbersOfDoubleColumns(NumbersOfDoubleColumns),
      .NumbersOfRows(NumbersOfRows),
      .FifoDepth(FifoDepth)
  ) periphery_wrapper_inst (
      .tile_addr_i(tile_addr_i),
      .sbb_addr_p_i(sbb_addr_p_i),
      .sbb_addr_n_i(sbb_addr_n_i),
      .sbb_clk_p_i(sbb_clk_p_i),
      .sbb_clk_n_i(sbb_clk_n_i),
      .sbb_rst_bar_p_i(sbb_rst_bar_p_i),
      .sbb_rst_bar_n_i(sbb_rst_bar_n_i),
      .sbb_sync_p_i(sbb_sync_p_i),
      .sbb_sync_n_i(sbb_sync_n_i),
      .sbb_scwr_p_i(sbb_scwr_p_i),
      .sbb_scwr_n_i(sbb_scwr_n_i),
      .sbb_scrd_p_o(sbb_scrd_p_o),
      .sbb_scrd_n_o(sbb_scrd_n_o),
      .sbb_tx_data_p_o(sbb_tx_data_p_o),
      .sbb_tx_data_n_o(sbb_tx_data_n_o),
      .auxpad_detach_i(auxpad_detach),
      .auxpad_clk_i(auxpad_clk),
      .auxpad_rst_bar_i(auxpad_rst_bar),
      .auxpad_sync_i(auxpad_sync),
      .auxpad_scwr_i(auxpad_scwr),
      .auxpad_scrd_o(auxpad_scrd),
      .auxpad_tx_data_o(auxpad_tx_data),
      .ubias_scrd_i(ubias_scrd_per_side),
      .ubias_scwr_o(ubias_scwr_per_side),
      .ubias_scclk_o(ubias_scclk_per_side),
      .pe_frame_pulse_o(pe_frame_pulse),
      .pe_pixel_reset_bar_o(pe_pixel_reset_bar),
      .pe_clear_intg_o(pe_clear_intg),
      .pe_clear_ro_o(pe_clear_ro),
      .pe_pixel_addr_i(pe_pixel_addr),
      .pe_valid_hit_i(pe_valid_hit)
  );

  // ////////////////////////////////////////////////////////////////
  // pixel matrix
  pixel_matrix_wrapper #(
      .NumbersOfDoubleColumns(NumbersOfDoubleColumns),
      .NumbersOfRows(NumbersOfRows)
  ) pixel_matrix_wrapper_inst (
      .pe_frame_pulse_i(pe_frame_pulse),  // frame pulse
      .pe_pixel_reset_bar_i(pe_pixel_reset_bar),  // clear pixel per submatrix
      .pe_clear_intg_i(pe_clear_intg),  // global integration FF clear, level sensitive
      .pe_clear_ro_i(pe_clear_ro),  // global readout FF clear, level sensitive
      .pe_pixel_addr_o(pe_pixel_addr), // pixel addr per PE. `AddrBitWidth` addr with depth of `NumbersOfDoubleColumns`
      .pe_valid_hit_o(pe_valid_hit),  // high if there is data

      .ubias_scrd_per_side_o(ubias_scrd_per_side),
      .ubias_scwr_per_side_i(ubias_scwr_per_side),
      .ubias_scclk_per_side_i(ubias_scclk_per_side),
      .ubias_scrd_ubias_side_i(ubias_scrd_ubias_side),
      .ubias_scwr_ubias_side_o(ubias_scwr_ubias_side),
      .ubias_scclk_ubias_side_o(ubias_scclk_ubias_side)
  );

  // ////////////////////////////////////////////////////////////////
  // power management unit, also includes the switches
  power_management_unit_wrapper power_management_unit_wrapper_inst ();

  // ////////////////////////////////////////////////////////////////
  // unit bias
  unit_bias_wrapper unit_bias_wrapper_inst (
      // missing address
      .ubias_scrd_o (ubias_scrd_ubias_side),
      .ubias_scwr_i (ubias_scwr_ubias_side),
      .ubias_scclk_i(ubias_scclk_ubias_side)
  );

  // ////////////////////////////////////////////////////////////////
  // aux pads
  aux_pads aux_pads_inst (
      .auxpad_detach_pad_i(auxpad_detach_pad_i),
      .auxpad_clk_pad_i(auxpad_clk_pad_i),
      .auxpad_rst_bar_pad_i(auxpad_rst_bar_pad_i),
      .auxpad_sync_pad_i(auxpad_sync_pad_i),
      .auxpad_scwr_pad_i(auxpad_scwr_pad_i),
      .auxpad_scrd_pad_o(auxpad_scrd_pad_o),
      .auxpad_tx_data_pad_o(auxpad_tx_data_pad_o),

      .auxpad_detach_o(auxpad_detach),
      .auxpad_clk_o(auxpad_clk),
      .auxpad_rst_bar_o(auxpad_rst_bar),
      .auxpad_sync_o(auxpad_sync),
      .auxpad_scwr_o(auxpad_scwr),
      .auxpad_scrd_i(auxpad_scrd),
      .auxpad_tx_data_i(auxpad_tx_data)
  );

endmodule
