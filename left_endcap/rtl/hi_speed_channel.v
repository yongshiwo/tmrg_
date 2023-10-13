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
**  2023/10/09 Piotr Dorosz    : Created                                       *
**                                                                             *
********************************************************************************/
`timescale 1ps / 1ps

module hi_speed_channel (
    // control signals
    input clk_40fsm_i,
    input clk_40_i,
    input clk_80_i,
    input clk_160_i,
    input clk_320_i,

    // resets
    input rst_gwt_analog_i,
    input rst_gwt_digital_i,
    input rst_gwt_fifo_i,

    // data flow
    input [95:0] data_aligned_i,
    output data_o,
    output data_bar_o,

    // slow control registers
    input sc_uplink_scrambler_bypass_i,
    input sc_uplink_scrambler_reset_i,
    input sc_uplink_fec_bypass_i,
    input sc_uplink_interleaver_bypass_i,
    input [3:0] sc_uplink_test_pattern_i,
    input [31:0] sc_uplink_constant_test_pattern_i,
    input sc_gwt_psi_enable_i,
    input [5:0] sc_dll_lock_threshold_i,
    input [1:0] sc_dll_confirm_count_select_i,
    input sc_startup_enable_i,
    output sc_gwt_dll_locked_o
);

  wire [31:0] data_fec_320;

  lpgbtlink_tx lpgbtlink_tx (
      .clk_40M_i                     (clk_40fsm_i),
      .clk_40M_ser_i                 (clk_40_i),
      .clk_80M_ser_i                 (clk_80_i),
      .clk_160M_ser_i                (clk_160_i),
      .clk_320M_ser_i                (clk_320_i),
      .uplink_data_0_i               (data_aligned_i[15:0]),
      .uplink_data_1_i               (data_aligned_i[31:16]),
      .uplink_data_2_i               (data_aligned_i[47:32]),
      .uplink_data_3_i               (data_aligned_i[63:48]),
      .uplink_data_4_i               (data_aligned_i[79:64]),
      .uplink_data_5_i               (data_aligned_i[95:80]),
      .uplink_scrambler_bypass_i     (sc_uplink_scrambler_bypass_i),
      .uplink_scrambler_reset_i      (sc_uplink_scrambler_reset_i),
      .uplink_fec_bypass_i           (sc_uplink_fec_bypass_i),
      .uplink_interleaver_bypass_i   (sc_uplink_interleaver_bypass_i),
      .uplink_test_pattern_i         (sc_uplink_test_pattern_i),
      .uplink_constant_test_pattern_i(sc_uplink_constant_test_pattern_i),
      .uplink_tx_data_32b320M_o      (data_fec_320)
  );

  gwt_psi_wrapper gwt_psi_wrapper (
      .clk_gwt_psi_ref_40M_i(clk_40_i),  // 40M reference for GWT serializer
      .clk_fifo_wr_320M_i(clk_320_i),  // fifo write clk at 320M
      .data_32b_320M_i(data_fec_320),
      .reset_digital_i(rst_gwt_digital_i),
      .reset_fifo_i(rst_gwt_fifo_i),
      .reset_analog_core_i(rst_gwt_analog_i),
      .gwt_psi_enable(sc_gwt_psi_enable_i),
      .dll_lock_threshold_i(sc_dll_lock_threshold_i),
      .dll_confirm_count_select_i(sc_dll_confirm_count_select_i),
      .dll_lock_o(sc_gwt_dll_locked_o),
      .startup_enable_i(sc_startup_enable_i),
      .data_out_o(data_o),
      .data_out_bar_o(data_bar_o)
  );
endmodule
