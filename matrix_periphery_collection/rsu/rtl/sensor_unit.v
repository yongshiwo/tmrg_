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
 *  2023/04/04 Pedro Leitao    : Created                                       *
 *  2023/06/27 Manuel Viqueira    : Adding pixel model                         *
 *                                                                             *
 ******************************************************************************/

module sensor_unit (
    input  wire       clk_i,                   // clock input
    input  wire       sc_wr_i,                 // slow control write
    output wire       sc_rd_o,                 // slow control read
    input  wire       sc_strobe_i,             // external async strobe signal
    input  wire       rst_b_i,                 // reset bar
    output wire       tx_data_o,               // serial data
    input  wire [9:0] rsu_thermometer_addr_i,  // thermometer address
    output wire       tx_testout_o             // testout line
);

  // Parameters
  parameter SensorUnitAddress = 1;
  parameter NumbersOfPePerPixelMatrix = 26;
  parameter NumbersOfRowsPerPixelMatrix = 427;
  parameter AddrBitWidth = 1 + $clog2(NumberOfRows);

  // Wires
  wire [NumbersOfPePerPixelMatrix-1:0] pe_pixel_reset_bar, pe_pixel_reset_bar;
  wire [NumbersOfPePerPixelMatrix-1:0] pe_clear_intg;
  wire [NumbersOfPePerPixelMatrix-1:0] pe_clear_ro;
  wire [NumbersOfPePerPixelMatrix-1:0] pe_pixel_addr;
  wire [NumbersOfPePerPixelMatrix-1:0] pe_valid_hit;



  assign pe_pixel_reset_bar = !pe_pixel_reset;

  /*

  // Wires
  wire [NumbersOfPePerPixelMatrix-1:0] strobe_to_pes;  // strobe is global
  wire [NumbersOfPePerPixelMatrix-1:0] clear_to_pes;  // clear is per priority encoders
  wire [NumbersOfPePerPixelMatrix-1:0][AddrBitWidth-1:0] addr_from_pes;  // addresses from the priority encoders
  wire [NumbersOfPePerPixelMatrix-1:0] valid_from_pes;  // valid from the priority encoders


  // pixel matrix
  pixel_matrix_wrapper #(
      .NumbersOfPePerPixelMatrix  (NumbersOfPePerPixelMatrix),
      .NumbersOfRowsPerPixelMatrix(NumbersOfRowsPerPixelMatrix)
  ) pixel_matrix_wrapper (
      .strobe_i(strobe_to_pes),
      .clear_i (clear_to_pes),
      .addr_o  (addr_from_pes),
      .valid_o (valid_from_pes)
  );

  */
  // pixel matrix model
  pixel_matrix #(
      .NumbersOfDoubleColumns(NumbersOfPePerPixelMatrix),
      .NumbersOfRows(NumbersOfRows)
  ) pixel_matrix (
      .pe_frame_pulse_i(pe_frame_pulse),
      .pe_pixel_reset_bar_i(pe_pixel_reset_bar),
      .pe_clear_intg_i(pe_clear_intg),
      .pe_clear_ro_i(pe_clear_ro),
      .pe_pixel_addr_o(pe_pixel_addr),
      .pe_valid_hit_o(pe_valid_hit)
  );






  // periphery logic
  tru #(
      .NumbersOfPePerPixelMatrix(NumbersOfPePerPixelMatrix),
      .NumbersOfRowsPerPixelMatrix(NumbersOfRowsPerPixelMatrix),
      .NumberOfRRUs(NumberOfRRUs),
      .FifoDepth(FifoDepth)
  ) tru (
      .clk_i  (clk_i),
      .rst_b_i(rst_b_i),
      .sync_i (sync_i),

      .pe_frame_pulse_o(pe_frame_pulse),
      .pe_pixel_reset_o(pe_pixel_reset),
      .pe_clear_intg_o(pe_clear_intg),
      .pe_clear_ro_o(pe_clear_ro),
      .pe_pixel_addr_i(pe_pixel_addr),
      .pe_valid_hit_i(pe_valid_hit),
      .tx_data_o(tx_data_o),

      .cfg_wr_base_clk_rate_i(cfg_wr_base_clk_rate_i),
      .cfg_wr_intg_window_mode_i(cfg_wr_intg_window_mode_i),
      .cfg_wr_intg_window_gen_counter_threshold_i(cfg_wr_intg_window_gen_counter_threshold_i),
      .cfg_ro_intg_window_counter_o(cfg_ro_intg_window_counter_o),
      .cfg_rru_mode_i(cfg_rru_mode_i)
  );

  // unit bias
  /*
        unit_bias_wrapper unit_bias_wrapper(
            .clk_i(ub_clk),
            .sc_wr_i(ub_sc_wr),
            .sc_rd_o(ub_sc_rd),
            .sc_shift_i(ub_sc_shift),
            .sc_load_i(ub_sc_load)
        );
    */

  // aux pads
  /*
        sensor_unit_aux_pads sensor_unit_aux_pads(

        );
    */

  // analog LDO
  /*
        analog_ldo_wrapper analog_ldo_wrapper (
            .enable_i()
        )
    */

  // digital LDO
  /*
        digital_ldo_wrapper digital_ldo_wrapper(
            .enable_i()
        )
    */


endmodule
