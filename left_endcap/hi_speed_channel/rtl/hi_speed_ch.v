/* **********************************************************************************
 *  MOSAIX                                                                          *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                     *
 *                                                                                  *
 *  History:                                                                        *
 *  2023/07/06 Piotr Dorosz    : Created                                            *
 ***********************************************************************************/

module hi_speed_ch (
    // control signals
    input clk_40fsm_i,
    input clk_40_i,
    input clk_80_i,
    input clk_160_i,
    input clk_320_i,
    input rst_data_aggr_i,
    input rst_gwt_d_i,
    input rst_gwt_fifo_i,
    input rst_gwt_a_i,

    // data flow
    input [23:0] data_i,
    output data_o,
    output data_bar_o,

    // slow control registers
    input sc_data_gating_enable_i,
    input sc_enable_re_init_i,
    input [23:0] sc_enable_channel_i,
    input [1:0] sc_track_mode_lr0_i,
    input [1:0] sc_track_mode_lr1_i,
    input [1:0] sc_track_mode_lr2_i,
    input [1:0] sc_track_mode_lr3_i,
    input [1:0] sc_track_mode_lr4_i,
    input [1:0] sc_track_mode_lr5_i,
    input [3:0] sc_train_channel_lr0_i,
    input [3:0] sc_train_channel_lr1_i,
    input [3:0] sc_train_channel_lr2_i,
    input [3:0] sc_train_channel_lr3_i,
    input [3:0] sc_train_channel_lr4_i,
    input [3:0] sc_train_channel_lr5_i,
    input [15:0] sc_phase_set_lr0_i,
    input [15:0] sc_phase_set_lr1_i,
    input [15:0] sc_phase_set_lr2_i,
    input [15:0] sc_phase_set_lr3_i,
    input [15:0] sc_phase_set_lr4_i,
    input [15:0] sc_phase_set_lr5_i,
    output [15:0] sc_phase_get_lr0_o,
    output [15:0] sc_phase_get_lr1_o,
    output [15:0] sc_phase_get_lr2_o,
    output [15:0] sc_phase_get_lr3_o,
    output [15:0] sc_phase_get_lr4_o,
    output [15:0] sc_phase_get_lr5_o,
    output [23:0] sc_channel_locked_o,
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
    output sc_gwt_dll_locked_o,
    input [3:0] sc_prbs_cnt_lr0_i,
    input [3:0] sc_prbs_cnt_lr1_i,
    input [3:0] sc_prbs_cnt_lr2_i,
    input [3:0] sc_prbs_cnt_lr3_i,
    input [3:0] sc_prbs_cnt_lr4_i,
    input [3:0] sc_prbs_cnt_lr5_i,
    input [5:0] sc_prbs_mode_i,
    input [5:0] sc_prbs_on_i,
    output [3:0] sc_prbs_error_cnt_lr0_o,
    output [3:0] sc_prbs_error_cnt_lr1_o,
    output [3:0] sc_prbs_error_cnt_lr2_o,
    output [3:0] sc_prbs_error_cnt_lr3_o,
    output [3:0] sc_prbs_error_cnt_lr4_o,
    output [3:0] sc_prbs_error_cnt_lr5_o,
    output [5:0] sc_prbs_valid_o
);

  // data_aggregator
  wire [15:0] data_aligned_lr0;
  wire [15:0] data_aligned_lr1;
  wire [15:0] data_aligned_lr2;
  wire [15:0] data_aligned_lr3;
  wire [15:0] data_aligned_lr4;
  wire [15:0] data_aligned_lr5;
  wire [23:0] channel_locked;
  assign sc_channel_locked_o = channel_locked;

  // lpGBTlink
  wire [31:0] data_fec_320;

  // gwt-psi
  wire gwt_dll_lock;
  assign sc_gwt_dll_locked_o = gwt_dll_lock;


  data_aggregator data_aggregator (
      .clk_40fsm_i(clk_40fsm_i),
      .clk_40_i(clk_40_i),
      .clk_80_i(clk_80_i),
      .clk_160_i(clk_160_i),
      .data_lr0_i(data_i[3:0]),
      .data_lr1_i(data_i[7:4]),
      .data_lr2_i(data_i[11:8]),
      .data_lr3_i(data_i[15:12]),
      .data_lr4_i(data_i[19:16]),
      .data_lr5_i(data_i[23:20]),
      .data_gating_enable_i(sc_data_gating_enable_i),
      .enable_re_init_i(sc_enable_re_init_i),
      .track_mode_lr0_i(sc_track_mode_lr0_i),
      .track_mode_lr1_i(sc_track_mode_lr1_i),
      .track_mode_lr2_i(sc_track_mode_lr2_i),
      .track_mode_lr3_i(sc_track_mode_lr3_i),
      .track_mode_lr4_i(sc_track_mode_lr4_i),
      .track_mode_lr5_i(sc_track_mode_lr5_i),
      .enable_channel_lr0_i(sc_enable_channel_i[3:0]),
      .enable_channel_lr1_i(sc_enable_channel_i[7:4]),
      .enable_channel_lr2_i(sc_enable_channel_i[11:8]),
      .enable_channel_lr3_i(sc_enable_channel_i[15:12]),
      .enable_channel_lr4_i(sc_enable_channel_i[19:16]),
      .enable_channel_lr5_i(sc_enable_channel_i[23:20]),
      .reset_channels_lr0_i(rst_data_aggr_i),
      .reset_channels_lr1_i(rst_data_aggr_i),
      .reset_channels_lr2_i(rst_data_aggr_i),
      .reset_channels_lr3_i(rst_data_aggr_i),
      .reset_channels_lr4_i(rst_data_aggr_i),
      .reset_channels_lr5_i(rst_data_aggr_i),
      .train_channel_lr0_i(sc_train_channel_lr0_i),
      .train_channel_lr1_i(sc_train_channel_lr1_i),
      .train_channel_lr2_i(sc_train_channel_lr2_i),
      .train_channel_lr3_i(sc_train_channel_lr3_i),
      .train_channel_lr4_i(sc_train_channel_lr4_i),
      .train_channel_lr5_i(sc_train_channel_lr5_i),
      .init_phase_lr0_i(sc_phase_set_lr0_i),
      .init_phase_lr1_i(sc_phase_set_lr1_i),
      .init_phase_lr2_i(sc_phase_set_lr2_i),
      .init_phase_lr3_i(sc_phase_set_lr3_i),
      .init_phase_lr4_i(sc_phase_set_lr4_i),
      .init_phase_lr5_i(sc_phase_set_lr5_i),
      .data_lr0_o(data_aligned_lr0),
      .data_lr1_o(data_aligned_lr1),
      .data_lr2_o(data_aligned_lr2),
      .data_lr3_o(data_aligned_lr3),
      .data_lr4_o(data_aligned_lr4),
      .data_lr5_o(data_aligned_lr5),
      .locked_phase_lr0_o(sc_phase_get_lr0_o),
      .locked_phase_lr1_o(sc_phase_get_lr1_o),
      .locked_phase_lr2_o(sc_phase_get_lr2_o),
      .locked_phase_lr3_o(sc_phase_get_lr3_o),
      .locked_phase_lr4_o(sc_phase_get_lr4_o),
      .locked_phase_lr5_o(sc_phase_get_lr5_o),
      .channel_locked_o(channel_locked),
      .prbs_cnt_lr0_i(sc_prbs_cnt_lr0_i),
      .prbs_cnt_lr1_i(sc_prbs_cnt_lr1_i),
      .prbs_cnt_lr2_i(sc_prbs_cnt_lr2_i),
      .prbs_cnt_lr3_i(sc_prbs_cnt_lr3_i),
      .prbs_cnt_lr4_i(sc_prbs_cnt_lr4_i),
      .prbs_cnt_lr5_i(sc_prbs_cnt_lr5_i),
      .prbs_mode_i(sc_prbs_mode_i),
      .prbs_on_i(sc_prbs_on_i),
      .prbs_error_cnt_lr0_o(sc_prbs_error_cnt_lr0_o),
      .prbs_error_cnt_lr1_o(sc_prbs_error_cnt_lr1_o),
      .prbs_error_cnt_lr2_o(sc_prbs_error_cnt_lr2_o),
      .prbs_error_cnt_lr3_o(sc_prbs_error_cnt_lr3_o),
      .prbs_error_cnt_lr4_o(sc_prbs_error_cnt_lr4_o),
      .prbs_error_cnt_lr5_o(sc_prbs_error_cnt_lr5_o),
      .prbs_valid_o(sc_prbs_valid_o)
  );

  lpgbtlink_tx lpgbtlink_tx (
      .clk_40M_i                     (clk_40fsm_i),
      .clk_40M_ser_i                 (clk_40_i),
      .clk_80M_ser_i                 (clk_80_i),
      .clk_160M_ser_i                (clk_160_i),
      .clk_320M_ser_i                (clk_320_i),
      .uplink_data_0_i               (data_aligned_lr0),
      .uplink_data_1_i               (data_aligned_lr1),
      .uplink_data_2_i               (data_aligned_lr2),
      .uplink_data_3_i               (data_aligned_lr3),
      .uplink_data_4_i               (data_aligned_lr4),
      .uplink_data_5_i               (data_aligned_lr5),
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
      .data_32b_320M_i(data_fec_320),  // fifo data to be written
      .reset_digital_i(rst_gwt_d_i),  // this has to be done better
      .reset_fifo_i(rst_gwt_fifo_i),  // this has to be done better
      .reset_analog_core_i(rst_gwt_a_i),  // this has to be done better
      .gwt_psi_enable(sc_gwt_psi_enable_i),
      .dll_lock_threshold_i(sc_dll_lock_threshold_i),
      .dll_confirm_count_select_i(sc_dll_confirm_count_select_i),
      .dll_lock_o(gwt_dll_lock),
      .startup_enable_i(sc_startup_enable_i),
      .data_out_o(data_o),
      .data_out_bar_o(data_bar_o)
  );


  /* control logic for data_aggregator lock and gwt-psi lock
// ...
*/


endmodule
