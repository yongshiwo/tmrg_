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
module sensor_tile #(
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

  // ////////////////////////////////////////////////////////////////
  // Wires
  wire [7:0] tile_addr_per_side, tile_addr_ubias_side;  // {rsu(4b), top_bottom(1b), tile(2b)}

  wire ubias_scclk_per_side, ubias_scclk_ubias_side;
  wire ubias_scrst_per_side, ubias_scrst_ubias_side;
  wire ubias_scwr_per_side, ubias_scwr_ubias_side;
  wire ubias_scrd_per_side, ubias_scrd_ubias_side;

  wire [NumbersOfDoubleColumns-1:0] pe_frame_pulse;  // frame pulse
  wire [NumbersOfDoubleColumns-1:0] pe_pixel_reset_bar;  // clear pixel per submatrix
  wire [NumbersOfDoubleColumns-1:0] pe_clear_intg;      // global integration FF clear, level sensitive
  wire [NumbersOfDoubleColumns-1:0] pe_clear_ro;  // global readout FF clear, level sensitive
  wire [NumbersOfDoubleColumns*AddrBitWidth-1:0]  pe_pixel_addr;      // pixel addr per PE. `AddrBitWidth` addr with depth of `NumberOfRRUs*NumbersOfPePerPixelMatrix`
  wire [NumbersOfDoubleColumns-1:0] pe_valid_hit;  // high if there is data

  wire [NumbersOfDoubleColumns-1:0] cfg_cdata;  // configuration data
  wire cfg_sel_pulse_en;  // select pulse_en latch
  wire cfg_sel_mask;  // select mask latch
  wire [$clog2(NumbersOfRows)-1:0] cfg_row_addr;  // row address where cfg_sel has to be applied
  wire [2*NumbersOfDoubleColumns-1:0] cfg_col_sel;  // col select for configuration
  wire [NumbersOfDoubleColumns-1:0] cmd_pulse;  // pulse command

  // ////////////////////////////////////////////////////////////////
  // aux pads
  sensor_tile_aux_pads sensor_tile_aux_pads_inst (
      .imon_io(imon_io),
      .vmon_io(vmon_io),
      .vref_io(vref_io),
      .imon_pad_io(imon_pad_io),
      .vmon_pad_io(vmon_pad_io),
      .vref_pad_io(vref_pad_io)
  );

  // ////////////////////////////////////////////////////////////////
  // power management unit
  //  - powered with always-on power domain
  //  - includes the switches macrocell
  //  - includes the level translators for the address and power mngt signals
  //  - includes reset synchronizer
  //  - includes slow control for the power management
  //  - includes address decoding, forwarded to the entire tile (unit bias + periphery)
  pm_unit #(
      .Top1Bottom0(Top1Bottom0),
      .SensorTileIndex(SensorTileIndex)
  ) pm_unit_inst (
      .sbb_addr_p_i  (sbb_addr_p_i),
      .sbb_addr_n_i  (sbb_addr_n_i),
      .tile_addr_o   (tile_addr_ubias_side),  // {rsu(4b), top_bottom(1b), tile(2b)}
      .sbb_pmclk_p_i (sbb_pmclk_p_i),
      .sbb_pmclk_n_i (sbb_pmclk_n_i),
      .sbb_pmrstb_p_i(sbb_pmrstb_p_i),
      .sbb_pmrstb_n_i(sbb_pmrstb_n_i),
      .sbb_pmwr_p_i  (sbb_pmwr_p_i),
      .sbb_pmwr_n_i  (sbb_pmwr_n_i),
      .sbb_pmrd_p_o  (sbb_pmrd_p_o),
      .sbb_pmrd_n_o  (sbb_pmrd_n_o)
  );

  // ////////////////////////////////////////////////////////////////
  // unit bias
  //  - includes unit bias macrocell + bandgap
  //  - includes slow control
  unit_bias unit_bias_inst (
      .tile_addr_i(tile_addr_ubias_side),
      .scclk_i(ubias_scclk_ubias_side),
      .scrst_i(ubias_scrst_ubias_side),
      .scwr_i(ubias_scwr_ubias_side),
      .scrd_o(ubias_scrd_ubias_side),
      .imon_io(imon_io),
      .vmon_io(vmon_io),
      .vref_io(vref_io)
  );

  // ////////////////////////////////////////////////////////////////
  // pixel matrix
  pixel_matrix_wrapper #(
      .SensorTileIndex(SensorTileIndex),
      .NumbersOfDoubleColumns(NumbersOfDoubleColumns),
      .NumbersOfRows(NumbersOfRows)
  ) pixel_matrix_wrapper_inst (
      .pe_frame_pulse_i(pe_frame_pulse),  // frame pulse
      .pe_pixel_reset_bar_i(pe_pixel_reset_bar),  // clear pixel per submatrix
      .pe_clear_intg_i(pe_clear_intg),  // global integration FF clear, level sensitive
      .pe_clear_ro_i(pe_clear_ro),  // global readout FF clear, level sensitive
      .pe_pixel_addr_o(pe_pixel_addr), // pixel addr per PE. `AddrBitWidth` addr with depth of `NumbersOfDoubleColumns`
      .pe_valid_hit_o(pe_valid_hit),  // high if there is data

      // missing pixle controller inouts
      .cfg_cdata_i       (cfg_cdata),
      .cfg_sel_pulse_en_i(cfg_sel_pulse_en),
      .cfg_sel_mask_i    (cfg_sel_mask),
      .cfg_row_addr_i    (cfg_row_addr),
      .cfg_col_sel_i     (cfg_col_sel),
      .cmd_pulse_i       (cmd_pulse),

      .tile_addr_ubias_side_i(tile_addr_ubias_side),
      .tile_addr_per_side_o  (tile_addr_per_side),
      .ubias_scrd_per_side_o (ubias_scrd_per_side),
      .ubias_scwr_per_side_i (ubias_scwr_per_side),
      .ubias_scclk_per_side_i(ubias_scclk_per_side),
      .ubias_scrst_per_side_i(ubias_scrst_per_side),

      .ubias_scrd_ubias_side_i (ubias_scrd_ubias_side),
      .ubias_scwr_ubias_side_o (ubias_scwr_ubias_side),
      .ubias_scclk_ubias_side_o(ubias_scclk_ubias_side),
      .ubias_scrst_ubias_side_o(ubias_scrst_ubias_side)
  );

  // ////////////////////////////////////////////////////////////////
  // Periphery
  periphery #(
      .NumbersOfDoubleColumns(NumbersOfDoubleColumns),
      .NumbersOfRows(NumbersOfRows),
      .FifoDepth(FifoDepth)
  ) periphery_inst (
      .tile_addr_i(tile_addr_per_side),
      .sbb_clk_p_i(sbb_clk_p_i),
      .sbb_clk_n_i(sbb_clk_n_i),
      .sbb_rst_bar_p_i(sbb_rst_bar_p_i),
      .sbb_rst_bar_n_i(sbb_rst_bar_n_i),
      .sbb_sync_p_i(sbb_sync_p_i),
      .sbb_sync_n_i(sbb_sync_n_i),
      .sbb_scclk_p_i(sbb_scclk_p_i),
      .sbb_scclk_n_i(sbb_scclk_n_i),
      .sbb_scwr_p_i(sbb_scwr_p_i),
      .sbb_scwr_n_i(sbb_scwr_n_i),
      .sbb_scrd_p_o(sbb_scrd_p_o),
      .sbb_scrd_n_o(sbb_scrd_n_o),
      .sbb_tx_data_p_o(sbb_tx_data_p_o),
      .sbb_tx_data_n_o(sbb_tx_data_n_o),

      .ubias_scclk_o(ubias_scclk_per_side),
      .ubias_scrst_o(ubias_scrst_per_side),
      .ubias_scwr_o (ubias_scwr_per_side),
      .ubias_scrd_i (ubias_scrd_per_side),

      .pe_frame_pulse_o(pe_frame_pulse),
      .pe_pixel_reset_bar_o(pe_pixel_reset_bar),
      .pe_clear_intg_o(pe_clear_intg),
      .pe_clear_ro_o(pe_clear_ro),
      .pe_pixel_addr_i(pe_pixel_addr),
      .pe_valid_hit_i(pe_valid_hit)
  );

endmodule
