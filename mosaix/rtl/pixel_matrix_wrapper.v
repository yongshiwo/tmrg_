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
**  2023/04/04 Pedro Leitao    : Created                                       *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps
module pixel_matrix_wrapper #(
    parameter SensorTileIndex = 0,
    parameter NumberOfCols = 64,
    parameter NumberOfRows = 512,
    parameter NumberOfDoubleCols = NumberOfCols / 2,
    parameter DColRowAddrBitW = $clog2(NumberOfRows) + 1,
    parameter SColRowAddrBitW = $clog2(NumberOfRows)
) (
    // Connections to periphery (all signals are active high)
    // ---------- Matrix readout ----------
    input wire [NumberOfDoubleCols-1:0] perip_frame_i,  // frame pulse
    input wire [NumberOfDoubleCols-1:0] perip_pix_rst_i,  // clear pixel after readout
    input  wire [NumberOfDoubleCols-1:0]                    perip_clr_int_i,        // global integration FF clear, level sensitive
    input  wire [NumberOfDoubleCols-1:0]                    perip_clr_ro_i,         // global readout FF clear, level sensitive
    output wire [NumberOfDoubleCols*DColRowAddrBitW-1:0]    perip_hit_row_addr_o,   // row addr of pixel with a hti (1 per double col)
    output wire [NumberOfDoubleCols-1:0] perip_hit_valid_o,  // high if there is data
    // ---------- Matrix pulsing ----------
    input wire [NumberOfDoubleCols-1:0] perip_pulse_cmd_i,  // Pulse command
    input wire perip_dpulse_sel_i,  // Pulse command drives dpulse instead of apulse
    // ---------- Matrix config  ----------
    input wire perip_cfg_data_i,  // configuration data
    input  wire [NumberOfCols-1:0]                          perip_cfg_col_sel_i,    // col address where configuration has to be applied
    input wire perip_cfg_pulse_en_i,  // select pulse_en latch
    input wire perip_cfg_mask_i,  // select mask latch
    input  wire [SColRowAddrBitW-1:0]                       perip_cfg_row_addr_i,   // row address where cfg_pulse_en and cfg_mask have to be applied

    // Connections from BIAS unit
    // ---------- BIAS to AFE  ----------
    input wire [NumberOfDoubleCols-1:0] ubias_ibias_i,    // IBIAS
    input wire [NumberOfDoubleCols-1:0] ubias_ireset_i,   // IRESET
    input wire [NumberOfDoubleCols-1:0] ubias_idb_i,      // IDB
    input wire [NumberOfDoubleCols-1:0] ubias_ibiasn_i,   // IBIASN
    input wire [NumberOfDoubleCols-1:0] ubias_vs_i,       // VS
    input wire [NumberOfDoubleCols-1:0] ubias_vrcas_i,    // VRCAS
    input wire [NumberOfDoubleCols-1:0] ubias_vcasb_i,    // VCASB
    input wire [NumberOfDoubleCols-1:0] ubias_vcasn_i,    // VCASN
    input wire [NumberOfDoubleCols-1:0] ubias_vpulseh_i,  // VPULSEH
    input wire [NumberOfDoubleCols-1:0] ubias_vpulsel_i   // VPULSEL
);

`ifdef PIXEL_MATRIX_HL_MODEL
  `define PIXEL_MATRIX_MODULE pixel_matrix_hl_model
`else
  `define PIXEL_MATRIX_MODULE pixel_matrix_hl_model
`endif

  `define PIXEL_MATRIX_INST(mname, n_cols, n_rows)\
    mname #(\
      .NumberOfCols(n_cols),\
      .NumberOfRows(n_rows)\
  ) pixel_matrix_inst (\
      .perip_frame_i        (perip_frame_i),\
      .perip_pix_rst_i      (perip_pix_rst_i),\
      .perip_clr_int_i      (perip_clr_int_i),\
      .perip_clr_ro_i       (perip_clr_ro_i),\
      .perip_hit_row_addr_o (perip_hit_row_addr_o),\
      .perip_hit_valid_o    (perip_hit_valid_o),\
      .perip_pulse_cmd_i    (perip_pulse_cmd_i),\
      .perip_dpulse_sel_i   (perip_dpulse_sel_i),\
      .perip_cfg_data_i     (perip_cfg_data_i),\
      .perip_cfg_col_sel_i  (perip_cfg_col_sel_i),\
      .perip_cfg_pulse_en_i (perip_cfg_pulse_en_i),\
      .perip_cfg_mask_i     (perip_cfg_mask_i),\
      .perip_cfg_row_addr_i (perip_cfg_row_addr_i),\
      .ubias_ibias_i        (ubias_ibias_i),\
      .ubias_ireset_i       (ubias_ireset_i),\
      .ubias_idb_i          (ubias_idb_i),\
      .ubias_ibiasn_i       (ubias_ibiasn_i),\
      .ubias_vs_i           (ubias_vs_i),\
      .ubias_vrcas_i        (ubias_vrcas_i),\
      .ubias_vcasb_i        (ubias_vcasb_i),\
      .ubias_vcasn_i        (ubias_vcasn_i),\
      .ubias_vpulseh_i      (ubias_vpulseh_i),\
      .ubias_vpulsel_i      (ubias_vpulsel_i)\
  );\

  // this is a macrocell. To be replaced accordingly, depending on the geographical location (eg, SensorTileIndex)
  generate
    if (SensorTileIndex == 0) begin : gen_top_tile_0
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumberOfCols, NumberOfRows)
    end
    if (SensorTileIndex == 1) begin : gen_top_tile_1
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumberOfCols, NumberOfRows)
    end
    if (SensorTileIndex == 2) begin : gen_top_tile_2
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumberOfCols, NumberOfRows)
    end
    if (SensorTileIndex == 3) begin : gen_top_tile_3
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumberOfCols, NumberOfRows)
    end
    if (SensorTileIndex == 4) begin : gen_top_tile_4
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumberOfCols, NumberOfRows)
    end
    if (SensorTileIndex == 5) begin : gen_top_tile_5
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumberOfCols, NumberOfRows)
    end
    if (SensorTileIndex == 6) begin : gen_bot_tile_6
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumberOfCols, NumberOfRows)
    end
    if (SensorTileIndex == 7) begin : gen_bot_tile_7
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumberOfCols, NumberOfRows)
    end
    if (SensorTileIndex == 8) begin : gen_bot_tile_8
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumberOfCols, NumberOfRows)
    end
    if (SensorTileIndex == 9) begin : gen_bot_tile_9
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumberOfCols, NumberOfRows)
    end
    if (SensorTileIndex == 10) begin : gen_bot_tile_10
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumberOfCols, NumberOfRows)
    end
    if (SensorTileIndex == 11) begin : gen_bot_tile_11
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumberOfCols, NumberOfRows)
    end
  endgenerate

endmodule
