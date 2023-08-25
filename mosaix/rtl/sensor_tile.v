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
    parameter SensorTileIndex    = 0,
    parameter Top1Bottom0        = 1,
    parameter FifoDepth          = 100,
    parameter NumberOfCols       = 64,
    parameter NumberOfRows       = 512,
    parameter NumberOfDoubleCols = NumberOfCols / 2,
    parameter DColRowAddrBitW    = $clog2(NumberOfRows) + 1,
    parameter SColRowAddrBitW    = $clog2(NumberOfRows)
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
  wire [                NumberOfDoubleCols-1:0] perip_frame;
  wire [                NumberOfDoubleCols-1:0] perip_pix_rst;
  wire [                NumberOfDoubleCols-1:0] perip_clr_int;
  wire [                NumberOfDoubleCols-1:0] perip_clr_ro;
  wire [NumberOfDoubleCols*DColRowAddrBitW-1:0] perip_hit_row_addr;
  wire [                NumberOfDoubleCols-1:0] perip_hit_valid;
  wire [                NumberOfDoubleCols-1:0] perip_pulse_cmd;
  wire                                          perip_dpulse_sel;
  wire                                          perip_cfg_data;
  wire [                      NumberOfCols-1:0] perip_cfg_col_sel;
  wire                                          perip_cfg_pulse_en;
  wire                                          perip_cfg_mask;
  wire [                   SColRowAddrBitW-1:0] perip_cfg_row_addr;
  wire [                NumberOfDoubleCols-1:0] ubias_ibias;
  wire [                NumberOfDoubleCols-1:0] ubias_ireset;
  wire [                NumberOfDoubleCols-1:0] ubias_idb;
  wire [                NumberOfDoubleCols-1:0] ubias_ibiasn;
  wire [                NumberOfDoubleCols-1:0] ubias_vs;
  wire [                NumberOfDoubleCols-1:0] ubias_vrcas;
  wire [                NumberOfDoubleCols-1:0] ubias_vcasb;
  wire [                NumberOfDoubleCols-1:0] ubias_vcasn;
  wire [                NumberOfDoubleCols-1:0] ubias_vpulseh;
  wire [                NumberOfDoubleCols-1:0] ubias_vpulsel;

  wire [7:0] tile_addr_per_side, tile_addr_ubias_side;  // {rsu(4b), top_bottom(1b), tile(2b)}

  wire ubias_scclk_per_side, ubias_scclk_ubias_side;
  wire ubias_scrst_per_side, ubias_scrst_ubias_side;
  wire ubias_scwr_per_side, ubias_scwr_ubias_side;
  wire ubias_scrd_per_side, ubias_scrd_ubias_side;
  wire ubias_scclk;
  wire ubias_scrst;
  wire ubias_scwr;
  wire ubias_scrd;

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
      .scclk_i(ubias_scclk),
      .scrst_i(ubias_scrst),
      .scwr_i(ubias_scwr),
      .scrd_o(ubias_scrd),
      .imon_io(imon_io),
      .vmon_io(vmon_io),
      .vref_io(vref_io)
      //TODO: add bias signals
  );

  // ////////////////////////////////////////////////////////////////
  // pixel matrix
  pixel_matrix_wrapper #(
      .SensorTileIndex(SensorTileIndex),
      .NumberOfRows(NumberOfRows),
      .NumberOfCols(NumberOfCols)
  ) pixel_matrix_wrapper_inst (
      .perip_frame_i       (perip_frame),
      .perip_pix_rst_i     (perip_pix_rst),
      .perip_clr_int_i     (perip_clr_int),
      .perip_clr_ro_i      (perip_clr_ro),
      .perip_hit_row_addr_o(perip_hit_row_addr),
      .perip_hit_valid_o   (perip_hit_valid),
      .perip_pulse_cmd_i   (perip_pulse_cmd),
      .perip_dpulse_sel_i  (perip_dpulse_sel),
      .perip_cfg_data_i    (perip_cfg_data),
      .perip_cfg_col_sel_i (perip_cfg_col_sel),
      .perip_cfg_pulse_en_i(perip_cfg_pulse_en),
      .perip_cfg_mask_i    (perip_cfg_mask),
      .perip_cfg_row_addr_i(perip_cfg_row_addr),
      .ubias_ibias_i       (ubias_ibias),
      .ubias_ireset_i      (ubias_ireset),
      .ubias_idb_i         (ubias_idb),
      .ubias_ibiasn_i      (ubias_ibiasn),
      .ubias_vs_i          (ubias_vs),
      .ubias_vrcas_i       (ubias_vrcas),
      .ubias_vcasb_i       (ubias_vcasb),
      .ubias_vcasn_i       (ubias_vcasn),
      .ubias_vpulseh_i     (ubias_vpulseh),
      .ubias_vpulsel_i     (ubias_vpulsel)
  );

  // ////////////////////////////////////////////////////////////////
  // Periphery
  periphery #(
      .NumberOfCols(NumberOfCols),
      .NumberOfRows(NumberOfRows),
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

      .perip_frame_o       (perip_frame),
      .perip_pix_rst_o     (perip_pix_rst),
      .perip_clr_int_o     (perip_clr_int),
      .perip_clr_ro_o      (perip_clr_ro),
      .perip_hit_row_addr_i(perip_hit_row_addr),
      .perip_hit_valid_i   (perip_hit_valid),
      .perip_pulse_cmd_o   (perip_pulse_cmd),
      .perip_dpulse_sel_o  (perip_dpulse_sel),
      .perip_cfg_data_o    (perip_cfg_data),
      .perip_cfg_col_sel_o (perip_cfg_col_sel),
      .perip_cfg_pulse_en_o(perip_cfg_pulse_en),
      .perip_cfg_mask_o    (perip_cfg_mask),
      .perip_cfg_row_addr_o(perip_cfg_row_addr)
  );

endmodule
