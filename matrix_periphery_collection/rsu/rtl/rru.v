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
 *  2023/04/04 Pedro Leitao    : Created                                       *
 *  2023/06/05 Pedro Leitao    : Maximum number of PE: 32                      *
 *  2023/07/20 Manuel Viqueira Rodriguez    : rru working for both modes of operation. Send always region header and trailer.  *
 *  2023/07/27 Manuel Viqueira Rodriguez    : New protocol implemented.        *
 *                                                                             *
 ******************************************************************************/
`timescale 1ps / 1ps

module rru #(
    parameter RRUAddr = 0,
    parameter NumbersOfPePerPixelMatrix = 32,
    parameter NumbersOfRowsPerPixelMatrix = 512,
    parameter FifoDepth = 72,
    parameter AddrBitWidth = $clog2(NumbersOfRowsPerPixelMatrix) + 1
) (
    input wire clk_i,
    input wire clk_base_fifo_i,
    input wire rst_i,

    input wire [3:0] commited_frame_i,

    input wire pe_frame_pulse_global_i,
    input wire pe_clear_intg_global_i,
    input wire pe_clear_ro_global_i,

    output wire [NumbersOfPePerPixelMatrix-1:0] pe_pixel_reset_o,
    input wire [NumbersOfPePerPixelMatrix*AddrBitWidth-1:0] pe_pixel_addr_i,
    input wire [NumbersOfPePerPixelMatrix-1:0] pe_valid_hit_i,
    output wire [NumbersOfPePerPixelMatrix-1:0] pe_clear_intg_o,
    output wire [NumbersOfPePerPixelMatrix-1:0] pe_clear_ro_o,
    output wire [NumbersOfPePerPixelMatrix-1:0] pe_frame_pulse_o,

    input wire cfg_rru_mode_i,

    input wire tx_data_load_word_i,
    input wire any_valid_hit_region_i,
    input wire [3:0] frame_counter_i,
    input wire frame_counter_overflow_i,

    output wire tx_data_valid_o,
    output wire [16:0] tx_data_16b_o
);
  // tmrg default triplicate
  // tmrg do_not_triplicate clk_base_fifo_i

  // valid_hit means there is data to be readback from PE
  wire [NumbersOfPePerPixelMatrix-1:0] valid_hit;
  assign valid_hit = pe_valid_hit_i;

  // resampling pixel_addr output from the matrix
  wire [NumbersOfPePerPixelMatrix*AddrBitWidth-1:0] pixel_addr;
  assign pixel_addr = pe_pixel_addr_i;

  // encode the pixel hit from {valid_hit_i, pixel_addr_i} to pixel_addr_dec
  wire [15:0] pixel_addr_16b;
  wire [NumbersOfPePerPixelMatrix-1:0] pe_column_reset;

  rru_pixel_addr_encoding #(
      .NumbersOfPePerPixelMatrix  (NumbersOfPePerPixelMatrix),
      .NumbersOfRowsPerPixelMatrix(NumbersOfRowsPerPixelMatrix)
  ) rru_pixel_addr_encoding (
      .valid_hit_i (valid_hit),
      .pixel_addr_i(pixel_addr),
      .pixel_addr_o(pixel_addr_16b),
      .pe_clear_o  (pe_column_reset)
  );


  rru_sm #(
      .RRUAddr(RRUAddr),
      .FifoDepth(FifoDepth),
      .NumbersOfPePerPixelMatrix(NumbersOfPePerPixelMatrix)
  ) rru_sm (
      .clk_i(clk_i),
      .clk_base_fifo_i(clk_base_fifo_i),
      .rst_i(rst_i),
      .commited_frame_i(commited_frame_i),

      .pe_frame_pulse_global_i(pe_frame_pulse_global_i),
      .pe_clear_intg_global_i(pe_clear_intg_global_i),
      .pe_clear_ro_global_i(pe_clear_ro_global_i),

      .cfg_rru_mode_i(cfg_rru_mode_i),

      .any_valid_hit_region_i(any_valid_hit_region_i),
      .pixel_addr_16b_i(pixel_addr_16b),
      .pe_to_clear_i(pe_column_reset),
      .frame_counter_i(frame_counter_i),
      .frame_counter_overflow_i(frame_counter_overflow_i),


      .pe_frame_pulse_o(pe_frame_pulse_o),
      .pe_pixel_reset_o(pe_pixel_reset_o),
      .pe_clear_intg_o(pe_clear_intg_o),
      .pe_clear_ro_o(pe_clear_ro_o),

      .tx_data_load_word_i(tx_data_load_word_i),
      .tx_data_valid_o(tx_data_valid_o),
      .tx_data_16b_o(tx_data_16b_o)
  );

endmodule
