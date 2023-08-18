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
    parameter NumbersOfDoubleColumns = 32,
    parameter NumbersOfRows = 512,
    parameter AddrBitWidth = $clog2(NumbersOfRows) + 1
) (
    // inouts
    input wire [NumbersOfDoubleColumns-1:0] pe_frame_pulse_i,  // frame pulse
    input wire [NumbersOfDoubleColumns-1:0] pe_pixel_reset_bar_i,  // clear pixel per submatrix
    input wire [NumbersOfDoubleColumns-1:0] pe_clear_intg_i, // global integration FF clear, level sensitive
    input wire [NumbersOfDoubleColumns-1:0] pe_clear_ro_i,   // global readout FF clear, level sensitive
    output wire [NumbersOfDoubleColumns*AddrBitWidth-1:0] pe_pixel_addr_o, // pixel addr per PE. `AddrBitWidth` addr with depth of `NumbersOfDoubleColumns`
    output wire [NumbersOfDoubleColumns-1:0] pe_valid_hit_o,  // high if there is data

    // configuration of MASK and PULSE_EN
    input wire [NumbersOfDoubleColumns-1:0] cfg_cdata_i,  // configuration data
    input wire cfg_sel_pulse_en_i,  // select pulse_en latch
    input wire cfg_sel_mask_i,  // select mask latch
    input wire [$clog2(
NumbersOfRows
)-1:0] cfg_row_addr_i,  // row address where cfg_sel has to be applied
    input wire [2*NumbersOfDoubleColumns-1:0] cfg_col_sel_i,  // col select for configuration
    input wire [NumbersOfDoubleColumns-1:0] cmd_pulse_i,  // pulse command

    // buffering of ubias slow control
    output wire [7:0] tile_addr_per_side_o,
    output wire ubias_scrd_per_side_o,
    input wire ubias_scwr_per_side_i,
    input wire ubias_scclk_per_side_i,
    input wire ubias_scrst_per_side_i,

    input wire [7:0] tile_addr_ubias_side_i,
    input wire ubias_scrd_ubias_side_i,
    output wire ubias_scwr_ubias_side_o,
    output wire ubias_scclk_ubias_side_o,
    output wire ubias_scrst_ubias_side_o
);

`ifdef PIXEL_MATRIX_HL_MODEL
  `define PIXEL_MATRIX_MODULE pixel_matrix_hl_model
`elsif PIXEL_MATRIX_SKELETON
  `define PIXEL_MATRIX_MODULE pixel_matrix_skeleton
`else
  `define PIXEL_MATRIX_MODULE pixel_matrix_hl_model
`endif

  `define PIXEL_MATRIX_INST(mname, n_dcol, n_rows)\
    mname #(\
      .NumbersOfDoubleColumns(n_dcol),\
      .NumbersOfRows(n_rows)\
  ) pixel_matrix_inst (\
      .pe_frame_pulse_i       (pe_frame_pulse_i),\
      .pe_pixel_reset_bar_i   (pe_pixel_reset_bar_i),\
      .pe_clear_intg_i        (pe_clear_intg_i),\
      .pe_clear_ro_i          (pe_clear_ro_i),\
      .pe_pixel_addr_o        (pe_pixel_addr_o),\
      .pe_valid_hit_o         (pe_valid_hit_o),\
      .cfg_cdata_i            (cfg_cdata_i),\
      .cfg_sel_pulse_en_i     (cfg_sel_pulse_en_i),\
      .cfg_sel_mask_i         (cfg_sel_mask_i),\
      .cfg_row_addr_i         (cfg_row_addr_i),\
      .cfg_col_sel_i          (cfg_col_sel_i),\
      .cmd_pulse_i            (cmd_pulse_i)\
  );\

  // this is a macrocell. To be replaced accordingly, depending on the geographical location (eg, SensorTileIndex)
  generate
    if (SensorTileIndex == 0) begin : gen_top_tile_0
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumbersOfDoubleColumns, NumbersOfRows)
    end
    if (SensorTileIndex == 1) begin : gen_top_tile_1
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumbersOfDoubleColumns, NumbersOfRows)
    end
    if (SensorTileIndex == 2) begin : gen_top_tile_2
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumbersOfDoubleColumns, NumbersOfRows)
    end
    if (SensorTileIndex == 3) begin : gen_top_tile_3
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumbersOfDoubleColumns, NumbersOfRows)
    end
    if (SensorTileIndex == 4) begin : gen_top_tile_4
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumbersOfDoubleColumns, NumbersOfRows)
    end
    if (SensorTileIndex == 5) begin : gen_top_tile_5
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumbersOfDoubleColumns, NumbersOfRows)
    end
    if (SensorTileIndex == 6) begin : gen_bot_tile_6
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumbersOfDoubleColumns, NumbersOfRows)
    end
    if (SensorTileIndex == 7) begin : gen_bot_tile_7
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumbersOfDoubleColumns, NumbersOfRows)
    end
    if (SensorTileIndex == 8) begin : gen_bot_tile_8
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumbersOfDoubleColumns, NumbersOfRows)
    end
    if (SensorTileIndex == 9) begin : gen_bot_tile_9
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumbersOfDoubleColumns, NumbersOfRows)
    end
    if (SensorTileIndex == 10) begin : gen_bot_tile_10
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumbersOfDoubleColumns, NumbersOfRows)
    end
    if (SensorTileIndex == 11) begin : gen_bot_tile_11
      `PIXEL_MATRIX_INST(`PIXEL_MATRIX_MODULE, NumbersOfDoubleColumns, NumbersOfRows)
    end
  endgenerate

  // below should be part of the special row steering; to be edited accordingly
  assign tile_addr_per_side_o = tile_addr_ubias_side_i;
  assign ubias_scrd_per_side_o = ubias_scrd_ubias_side_i;
  assign ubias_scwr_ubias_side_o = ubias_scwr_per_side_i;
  assign ubias_scclk_ubias_side_o = ubias_scclk_per_side_i;
  assign ubias_scrst_ubias_side_o = ubias_scrst_per_side_i;
endmodule
