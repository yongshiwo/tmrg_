
//This is a generated file
module sc_lec_regs (

  output logic cfg_rw_hsch1_start_cfg__watchdog_en,
  output logic cfg_rw_hsch1_start_cfg__timeout_en,
  output logic [4:0] cfg_rw_hsch1_start_cfg__timeout_cnt_lock_gwt,
  output logic [7:0] cfg_rw_hsch1_start_cfg__timeout_cnt_lock_dagg,
  output logic [15:0] cfg_rw_hsch1_en_16_1__enable_channel,
  output logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr1,
  output logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr2,
  output logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr3,
  output logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr4,
  output logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr5,
  output logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr6,
  output logic [3:0] cfg_rw_hsch1_train_lr_4_1__train_channel_lr1,
  output logic [3:0] cfg_rw_hsch1_train_lr_4_1__train_channel_lr2,
  output logic [3:0] cfg_rw_hsch1_train_lr_4_1__train_channel_lr3,
  output logic [3:0] cfg_rw_hsch1_train_lr_4_1__train_channel_lr4,
  output logic [3:0] cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr5,
  output logic [3:0] cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr6,
  output logic [7:0] cfg_rw_hsch1_train_lr_6_5_en_24_17__enable_channel,
  output logic [15:0] cfg_rw_hsch1_phase_lr1__phase_set_lr1,
  output logic [15:0] cfg_rw_hsch1_phase_lr2__phase_set_lr2,
  output logic [15:0] cfg_rw_hsch1_phase_lr3__phase_set_lr3,
  output logic [15:0] cfg_rw_hsch1_phase_lr4__phase_set_lr4,
  output logic [15:0] cfg_rw_hsch1_phase_lr5__phase_set_lr5,
  output logic [15:0] cfg_rw_hsch1_phase_lr6__phase_set_lr6,
  output logic cfg_rw_hsch1_cfg__data_gating_en,
  output logic cfg_rw_hsch1_cfg__re_init_en,
  output logic cfg_rw_hsch1_cfg__uplink_scrambler_bypass,
  output logic cfg_rw_hsch1_cfg__uplink_scrambler_rst,
  output logic cfg_rw_hsch1_cfg__uplink_fec_bypass,
  output logic cfg_rw_hsch1_cfg__uplink_interleaver_bypass,
  output logic [3:0] cfg_rw_hsch1_cfg__uplink_test_pattern,
  output logic [15:0] cfg_rw_hsch1_uplink_pattern_hi__constant_test_pattern,
  output logic [15:0] cfg_rw_hsch1_uplink_pattern_lo__constant_test_pattern,
  output logic cfg_rw_hsch1_gwt_cfg__gwt_psi_en,
  output logic [5:0] cfg_rw_hsch1_gwt_cfg__dll_lock_threshold,
  output logic [1:0] cfg_rw_hsch1_gwt_cfg__dll_confirm_count_select,
  output logic cfg_rw_hsch1_gwt_cfg__gwt_startup_enable,
  output logic [3:0] cfg_rw_hsch1_prbs_cfg__prbs_cnt,
  output logic [5:0] cfg_rw_hsch1_prbs_cfg__prbs_mode,
  output logic [5:0] cfg_rw_hsch1_prbs_cfg__prbs_on,
  input  logic [4:0] cfg_ro_hsch1_start_status__timeout_count_gwt_psi,
  input  logic [7:0] cfg_ro_hsch1_start_status__timeout_count_data_agg,
  input  logic [15:0] cfg_ro_hsch1_lr1__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch1_lr2__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch1_lr3__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch1_lr4__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch1_lr5__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch1_lr6__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch1_lock_16_1__lock,
  input  logic cfg_ro_hsch1_lock_gwt_24_17__lock_gwt,
  input  logic [7:0] cfg_ro_hsch1_lock_gwt_24_17__lock,
  input  logic [3:0] cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr1,
  input  logic [3:0] cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr2,
  input  logic [3:0] cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr3,
  input  logic [3:0] cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr4,
  input  logic [3:0] cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr5,
  input  logic [3:0] cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr6,
  input  logic [7:0] cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17,
  input  logic [15:0] cfg_ro_hsch1_prbs_valid_16_1__prbs_valid_ch16_ch1,
  output logic cfg_rw_hsch2_start_cfg__watchdog_en,
  output logic cfg_rw_hsch2_start_cfg__timeout_en,
  output logic [4:0] cfg_rw_hsch2_start_cfg__timeout_cnt_lock_gwt,
  output logic [7:0] cfg_rw_hsch2_start_cfg__timeout_cnt_lock_dagg,
  output logic [15:0] cfg_rw_hsch2_en_16_1__enable_channel,
  output logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr1,
  output logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr2,
  output logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr3,
  output logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr4,
  output logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr5,
  output logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr6,
  output logic [3:0] cfg_rw_hsch2_train_lr_4_1__train_channel_lr1,
  output logic [3:0] cfg_rw_hsch2_train_lr_4_1__train_channel_lr2,
  output logic [3:0] cfg_rw_hsch2_train_lr_4_1__train_channel_lr3,
  output logic [3:0] cfg_rw_hsch2_train_lr_4_1__train_channel_lr4,
  output logic [3:0] cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr5,
  output logic [3:0] cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr6,
  output logic [7:0] cfg_rw_hsch2_train_lr_6_5_en_24_17__enable_channel,
  output logic [15:0] cfg_rw_hsch2_phase_lr1__phase_set_lr1,
  output logic [15:0] cfg_rw_hsch2_phase_lr2__phase_set_lr2,
  output logic [15:0] cfg_rw_hsch2_phase_lr3__phase_set_lr3,
  output logic [15:0] cfg_rw_hsch2_phase_lr4__phase_set_lr4,
  output logic [15:0] cfg_rw_hsch2_phase_lr5__phase_set_lr5,
  output logic [15:0] cfg_rw_hsch2_phase_lr6__phase_set_lr6,
  output logic cfg_rw_hsch2_cfg__data_gating_en,
  output logic cfg_rw_hsch2_cfg__re_init_en,
  output logic cfg_rw_hsch2_cfg__uplink_scrambler_bypass,
  output logic cfg_rw_hsch2_cfg__uplink_scrambler_rst,
  output logic cfg_rw_hsch2_cfg__uplink_fec_bypass,
  output logic cfg_rw_hsch2_cfg__uplink_interleaver_bypass,
  output logic [3:0] cfg_rw_hsch2_cfg__uplink_test_pattern,
  output logic [15:0] cfg_rw_hsch2_uplink_pattern_hi__constant_test_pattern,
  output logic [15:0] cfg_rw_hsch2_uplink_pattern_lo__constant_test_pattern,
  output logic cfg_rw_hsch2_gwt_cfg__gwt_psi_en,
  output logic [5:0] cfg_rw_hsch2_gwt_cfg__dll_lock_threshold,
  output logic [1:0] cfg_rw_hsch2_gwt_cfg__dll_confirm_count_select,
  output logic cfg_rw_hsch2_gwt_cfg__gwt_startup_enable,
  output logic [3:0] cfg_rw_hsch2_prbs_cfg__prbs_cnt,
  output logic [5:0] cfg_rw_hsch2_prbs_cfg__prbs_mode,
  output logic [5:0] cfg_rw_hsch2_prbs_cfg__prbs_on,
  input  logic [4:0] cfg_ro_hsch2_start_status__timeout_count_gwt_psi,
  input  logic [7:0] cfg_ro_hsch2_start_status__timeout_count_data_agg,
  input  logic [15:0] cfg_ro_hsch2_lr1__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch2_lr2__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch2_lr3__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch2_lr4__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch2_lr5__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch2_lr6__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch2_lock_16_1__lock,
  input  logic cfg_ro_hsch2_lock_gwt_24_17__lock_gwt,
  input  logic [7:0] cfg_ro_hsch2_lock_gwt_24_17__lock,
  input  logic [3:0] cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr1,
  input  logic [3:0] cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr2,
  input  logic [3:0] cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr3,
  input  logic [3:0] cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr4,
  input  logic [3:0] cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr5,
  input  logic [3:0] cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr6,
  input  logic [7:0] cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17,
  input  logic [15:0] cfg_ro_hsch2_prbs_valid_16_1__prbs_valid_ch16_ch1,
  output logic cfg_rw_hsch3_start_cfg__watchdog_en,
  output logic cfg_rw_hsch3_start_cfg__timeout_en,
  output logic [4:0] cfg_rw_hsch3_start_cfg__timeout_cnt_lock_gwt,
  output logic [7:0] cfg_rw_hsch3_start_cfg__timeout_cnt_lock_dagg,
  output logic [15:0] cfg_rw_hsch3_en_16_1__enable_channel,
  output logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr1,
  output logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr2,
  output logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr3,
  output logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr4,
  output logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr5,
  output logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr6,
  output logic [3:0] cfg_rw_hsch3_train_lr_4_1__train_channel_lr1,
  output logic [3:0] cfg_rw_hsch3_train_lr_4_1__train_channel_lr2,
  output logic [3:0] cfg_rw_hsch3_train_lr_4_1__train_channel_lr3,
  output logic [3:0] cfg_rw_hsch3_train_lr_4_1__train_channel_lr4,
  output logic [3:0] cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr5,
  output logic [3:0] cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr6,
  output logic [7:0] cfg_rw_hsch3_train_lr_6_5_en_24_17__enable_channel,
  output logic [15:0] cfg_rw_hsch3_phase_lr1__phase_set_lr1,
  output logic [15:0] cfg_rw_hsch3_phase_lr2__phase_set_lr2,
  output logic [15:0] cfg_rw_hsch3_phase_lr3__phase_set_lr3,
  output logic [15:0] cfg_rw_hsch3_phase_lr4__phase_set_lr4,
  output logic [15:0] cfg_rw_hsch3_phase_lr5__phase_set_lr5,
  output logic [15:0] cfg_rw_hsch3_phase_lr6__phase_set_lr6,
  output logic cfg_rw_hsch3_cfg__data_gating_en,
  output logic cfg_rw_hsch3_cfg__re_init_en,
  output logic cfg_rw_hsch3_cfg__uplink_scrambler_bypass,
  output logic cfg_rw_hsch3_cfg__uplink_scrambler_rst,
  output logic cfg_rw_hsch3_cfg__uplink_fec_bypass,
  output logic cfg_rw_hsch3_cfg__uplink_interleaver_bypass,
  output logic [3:0] cfg_rw_hsch3_cfg__uplink_test_pattern,
  output logic [15:0] cfg_rw_hsch3_uplink_pattern_hi__constant_test_pattern,
  output logic [15:0] cfg_rw_hsch3_uplink_pattern_lo__constant_test_pattern,
  output logic cfg_rw_hsch3_gwt_cfg__gwt_psi_en,
  output logic [5:0] cfg_rw_hsch3_gwt_cfg__dll_lock_threshold,
  output logic [1:0] cfg_rw_hsch3_gwt_cfg__dll_confirm_count_select,
  output logic cfg_rw_hsch3_gwt_cfg__gwt_startup_enable,
  output logic [3:0] cfg_rw_hsch3_prbs_cfg__prbs_cnt,
  output logic [5:0] cfg_rw_hsch3_prbs_cfg__prbs_mode,
  output logic [5:0] cfg_rw_hsch3_prbs_cfg__prbs_on,
  input  logic [4:0] cfg_ro_hsch3_start_status__timeout_count_gwt_psi,
  input  logic [7:0] cfg_ro_hsch3_start_status__timeout_count_data_agg,
  input  logic [15:0] cfg_ro_hsch3_lr1__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch3_lr2__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch3_lr3__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch3_lr4__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch3_lr5__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch3_lr6__phase_get_lr,
  input  logic [15:0] cfg_ro_hsch3_lock_16_1__lock,
  input  logic cfg_ro_hsch3_lock_gwt_24_17__lock_gwt,
  input  logic [7:0] cfg_ro_hsch3_lock_gwt_24_17__lock,
  input  logic [3:0] cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr1,
  input  logic [3:0] cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr2,
  input  logic [3:0] cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr3,
  input  logic [3:0] cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr4,
  input  logic [3:0] cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr5,
  input  logic [3:0] cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr6,
  input  logic [7:0] cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17,
  input  logic [15:0] cfg_ro_hsch3_prbs_valid_16_1__prbs_valid_ch16_ch1,

  input  logic clk,
  input  logic rst,
  input  logic wen_i,
  input  logic [6:0] adr_i,
  input  logic [15:0] dat_i,
  output logic [15:0] dat_o
);

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_start_cfg address:7'h0
  logic reg_hsch1_start_cfg_wen;
  logic [14:0] reg_hsch1_start_cfg_q;
  logic [14:0] reg_hsch1_start_cfg_rst;

  assign reg_hsch1_start_cfg_wen = wen_i & (adr_i == 7'h0);

  assign reg_hsch1_start_cfg_rst[0:0] = 1'h1;
  assign reg_hsch1_start_cfg_rst[1:1] = 1'h1;
  assign reg_hsch1_start_cfg_rst[6:2] = 5'h1e;
  assign reg_hsch1_start_cfg_rst[14:7] = 8'hfe;

  assign cfg_rw_hsch1_start_cfg__watchdog_en = reg_hsch1_start_cfg_q[0:0];
  assign cfg_rw_hsch1_start_cfg__timeout_en = reg_hsch1_start_cfg_q[1:1];
  assign cfg_rw_hsch1_start_cfg__timeout_cnt_lock_gwt = reg_hsch1_start_cfg_q[6:2];
  assign cfg_rw_hsch1_start_cfg__timeout_cnt_lock_dagg = reg_hsch1_start_cfg_q[14:7];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_start_cfg_q <= reg_hsch1_start_cfg_rst;
    end else begin
      reg_hsch1_start_cfg_q <= reg_hsch1_start_cfg_wen ? dat_i[14:0] : reg_hsch1_start_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_en_16_1 address:7'h1
  logic reg_hsch1_en_16_1_wen;
  logic [15:0] reg_hsch1_en_16_1_q;
  logic [15:0] reg_hsch1_en_16_1_rst;

  assign reg_hsch1_en_16_1_wen = wen_i & (adr_i == 7'h1);

  assign reg_hsch1_en_16_1_rst[15:0] = 16'hffff;

  assign cfg_rw_hsch1_en_16_1__enable_channel = reg_hsch1_en_16_1_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_en_16_1_q <= reg_hsch1_en_16_1_rst;
    end else begin
      reg_hsch1_en_16_1_q <= reg_hsch1_en_16_1_wen ? dat_i[15:0] : reg_hsch1_en_16_1_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_lr_mode address:7'h2
  logic reg_hsch1_lr_mode_wen;
  logic [11:0] reg_hsch1_lr_mode_q;
  logic [11:0] reg_hsch1_lr_mode_rst;

  assign reg_hsch1_lr_mode_wen = wen_i & (adr_i == 7'h2);

  assign reg_hsch1_lr_mode_rst[1:0] = 2'h1;
  assign reg_hsch1_lr_mode_rst[3:2] = 2'h1;
  assign reg_hsch1_lr_mode_rst[5:4] = 2'h1;
  assign reg_hsch1_lr_mode_rst[7:6] = 2'h1;
  assign reg_hsch1_lr_mode_rst[9:8] = 2'h1;
  assign reg_hsch1_lr_mode_rst[11:10] = 2'h1;

  assign cfg_rw_hsch1_lr_mode__track_mode_lr1 = reg_hsch1_lr_mode_q[1:0];
  assign cfg_rw_hsch1_lr_mode__track_mode_lr2 = reg_hsch1_lr_mode_q[3:2];
  assign cfg_rw_hsch1_lr_mode__track_mode_lr3 = reg_hsch1_lr_mode_q[5:4];
  assign cfg_rw_hsch1_lr_mode__track_mode_lr4 = reg_hsch1_lr_mode_q[7:6];
  assign cfg_rw_hsch1_lr_mode__track_mode_lr5 = reg_hsch1_lr_mode_q[9:8];
  assign cfg_rw_hsch1_lr_mode__track_mode_lr6 = reg_hsch1_lr_mode_q[11:10];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_lr_mode_q <= reg_hsch1_lr_mode_rst;
    end else begin
      reg_hsch1_lr_mode_q <= reg_hsch1_lr_mode_wen ? dat_i[11:0] : reg_hsch1_lr_mode_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_train_lr_4_1 address:7'h3
  logic reg_hsch1_train_lr_4_1_wen;
  logic [15:0] reg_hsch1_train_lr_4_1_q;
  logic [15:0] reg_hsch1_train_lr_4_1_rst;

  assign reg_hsch1_train_lr_4_1_wen = wen_i & (adr_i == 7'h3);

  assign reg_hsch1_train_lr_4_1_rst[3:0] = 4'h0;
  assign reg_hsch1_train_lr_4_1_rst[7:4] = 4'h0;
  assign reg_hsch1_train_lr_4_1_rst[11:8] = 4'h0;
  assign reg_hsch1_train_lr_4_1_rst[15:12] = 4'h0;

  assign cfg_rw_hsch1_train_lr_4_1__train_channel_lr1 = reg_hsch1_train_lr_4_1_q[3:0];
  assign cfg_rw_hsch1_train_lr_4_1__train_channel_lr2 = reg_hsch1_train_lr_4_1_q[7:4];
  assign cfg_rw_hsch1_train_lr_4_1__train_channel_lr3 = reg_hsch1_train_lr_4_1_q[11:8];
  assign cfg_rw_hsch1_train_lr_4_1__train_channel_lr4 = reg_hsch1_train_lr_4_1_q[15:12];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_train_lr_4_1_q <= reg_hsch1_train_lr_4_1_rst;
    end else begin
      reg_hsch1_train_lr_4_1_q <= reg_hsch1_train_lr_4_1_wen ? dat_i[15:0] : reg_hsch1_train_lr_4_1_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_train_lr_6_5_en_24_17 address:7'h4
  logic reg_hsch1_train_lr_6_5_en_24_17_wen;
  logic [15:0] reg_hsch1_train_lr_6_5_en_24_17_q;
  logic [15:0] reg_hsch1_train_lr_6_5_en_24_17_rst;

  assign reg_hsch1_train_lr_6_5_en_24_17_wen = wen_i & (adr_i == 7'h4);

  assign reg_hsch1_train_lr_6_5_en_24_17_rst[3:0] = 4'h0;
  assign reg_hsch1_train_lr_6_5_en_24_17_rst[7:4] = 4'h0;
  assign reg_hsch1_train_lr_6_5_en_24_17_rst[15:8] = 8'hff;

  assign cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr5 = reg_hsch1_train_lr_6_5_en_24_17_q[3:0];
  assign cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr6 = reg_hsch1_train_lr_6_5_en_24_17_q[7:4];
  assign cfg_rw_hsch1_train_lr_6_5_en_24_17__enable_channel = reg_hsch1_train_lr_6_5_en_24_17_q[15:8];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_train_lr_6_5_en_24_17_q <= reg_hsch1_train_lr_6_5_en_24_17_rst;
    end else begin
      reg_hsch1_train_lr_6_5_en_24_17_q <= reg_hsch1_train_lr_6_5_en_24_17_wen ? dat_i[15:0] : reg_hsch1_train_lr_6_5_en_24_17_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_phase_lr1 address:7'h5
  logic reg_hsch1_phase_lr1_wen;
  logic [15:0] reg_hsch1_phase_lr1_q;
  logic [15:0] reg_hsch1_phase_lr1_rst;

  assign reg_hsch1_phase_lr1_wen = wen_i & (adr_i == 7'h5);

  assign reg_hsch1_phase_lr1_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch1_phase_lr1__phase_set_lr1 = reg_hsch1_phase_lr1_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_phase_lr1_q <= reg_hsch1_phase_lr1_rst;
    end else begin
      reg_hsch1_phase_lr1_q <= reg_hsch1_phase_lr1_wen ? dat_i[15:0] : reg_hsch1_phase_lr1_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_phase_lr2 address:7'h6
  logic reg_hsch1_phase_lr2_wen;
  logic [15:0] reg_hsch1_phase_lr2_q;
  logic [15:0] reg_hsch1_phase_lr2_rst;

  assign reg_hsch1_phase_lr2_wen = wen_i & (adr_i == 7'h6);

  assign reg_hsch1_phase_lr2_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch1_phase_lr2__phase_set_lr2 = reg_hsch1_phase_lr2_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_phase_lr2_q <= reg_hsch1_phase_lr2_rst;
    end else begin
      reg_hsch1_phase_lr2_q <= reg_hsch1_phase_lr2_wen ? dat_i[15:0] : reg_hsch1_phase_lr2_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_phase_lr3 address:7'h7
  logic reg_hsch1_phase_lr3_wen;
  logic [15:0] reg_hsch1_phase_lr3_q;
  logic [15:0] reg_hsch1_phase_lr3_rst;

  assign reg_hsch1_phase_lr3_wen = wen_i & (adr_i == 7'h7);

  assign reg_hsch1_phase_lr3_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch1_phase_lr3__phase_set_lr3 = reg_hsch1_phase_lr3_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_phase_lr3_q <= reg_hsch1_phase_lr3_rst;
    end else begin
      reg_hsch1_phase_lr3_q <= reg_hsch1_phase_lr3_wen ? dat_i[15:0] : reg_hsch1_phase_lr3_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_phase_lr4 address:7'h8
  logic reg_hsch1_phase_lr4_wen;
  logic [15:0] reg_hsch1_phase_lr4_q;
  logic [15:0] reg_hsch1_phase_lr4_rst;

  assign reg_hsch1_phase_lr4_wen = wen_i & (adr_i == 7'h8);

  assign reg_hsch1_phase_lr4_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch1_phase_lr4__phase_set_lr4 = reg_hsch1_phase_lr4_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_phase_lr4_q <= reg_hsch1_phase_lr4_rst;
    end else begin
      reg_hsch1_phase_lr4_q <= reg_hsch1_phase_lr4_wen ? dat_i[15:0] : reg_hsch1_phase_lr4_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_phase_lr5 address:7'h9
  logic reg_hsch1_phase_lr5_wen;
  logic [15:0] reg_hsch1_phase_lr5_q;
  logic [15:0] reg_hsch1_phase_lr5_rst;

  assign reg_hsch1_phase_lr5_wen = wen_i & (adr_i == 7'h9);

  assign reg_hsch1_phase_lr5_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch1_phase_lr5__phase_set_lr5 = reg_hsch1_phase_lr5_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_phase_lr5_q <= reg_hsch1_phase_lr5_rst;
    end else begin
      reg_hsch1_phase_lr5_q <= reg_hsch1_phase_lr5_wen ? dat_i[15:0] : reg_hsch1_phase_lr5_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_phase_lr6 address:7'ha
  logic reg_hsch1_phase_lr6_wen;
  logic [15:0] reg_hsch1_phase_lr6_q;
  logic [15:0] reg_hsch1_phase_lr6_rst;

  assign reg_hsch1_phase_lr6_wen = wen_i & (adr_i == 7'ha);

  assign reg_hsch1_phase_lr6_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch1_phase_lr6__phase_set_lr6 = reg_hsch1_phase_lr6_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_phase_lr6_q <= reg_hsch1_phase_lr6_rst;
    end else begin
      reg_hsch1_phase_lr6_q <= reg_hsch1_phase_lr6_wen ? dat_i[15:0] : reg_hsch1_phase_lr6_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_cfg address:7'hb
  logic reg_hsch1_cfg_wen;
  logic [9:0] reg_hsch1_cfg_q;
  logic [9:0] reg_hsch1_cfg_rst;

  assign reg_hsch1_cfg_wen = wen_i & (adr_i == 7'hb);

  assign reg_hsch1_cfg_rst[0:0] = 1'h1;
  assign reg_hsch1_cfg_rst[1:1] = 1'h1;
  assign reg_hsch1_cfg_rst[2:2] = 1'h1;
  assign reg_hsch1_cfg_rst[3:3] = 1'h0;
  assign reg_hsch1_cfg_rst[4:4] = 1'h1;
  assign reg_hsch1_cfg_rst[5:5] = 1'h1;
  assign reg_hsch1_cfg_rst[9:6] = 4'h0;

  assign cfg_rw_hsch1_cfg__data_gating_en = reg_hsch1_cfg_q[0:0];
  assign cfg_rw_hsch1_cfg__re_init_en = reg_hsch1_cfg_q[1:1];
  assign cfg_rw_hsch1_cfg__uplink_scrambler_bypass = reg_hsch1_cfg_q[2:2];
  assign cfg_rw_hsch1_cfg__uplink_scrambler_rst = reg_hsch1_cfg_q[3:3];
  assign cfg_rw_hsch1_cfg__uplink_fec_bypass = reg_hsch1_cfg_q[4:4];
  assign cfg_rw_hsch1_cfg__uplink_interleaver_bypass = reg_hsch1_cfg_q[5:5];
  assign cfg_rw_hsch1_cfg__uplink_test_pattern = reg_hsch1_cfg_q[9:6];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_cfg_q <= reg_hsch1_cfg_rst;
    end else begin
      reg_hsch1_cfg_q <= reg_hsch1_cfg_wen ? dat_i[9:0] : reg_hsch1_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_uplink_pattern_hi address:7'hc
  logic reg_hsch1_uplink_pattern_hi_wen;
  logic [15:0] reg_hsch1_uplink_pattern_hi_q;
  logic [15:0] reg_hsch1_uplink_pattern_hi_rst;

  assign reg_hsch1_uplink_pattern_hi_wen = wen_i & (adr_i == 7'hc);

  assign reg_hsch1_uplink_pattern_hi_rst[15:0] = 16'h0;

  assign cfg_rw_hsch1_uplink_pattern_hi__constant_test_pattern = reg_hsch1_uplink_pattern_hi_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_uplink_pattern_hi_q <= reg_hsch1_uplink_pattern_hi_rst;
    end else begin
      reg_hsch1_uplink_pattern_hi_q <= reg_hsch1_uplink_pattern_hi_wen ? dat_i[15:0] : reg_hsch1_uplink_pattern_hi_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_uplink_pattern_lo address:7'hd
  logic reg_hsch1_uplink_pattern_lo_wen;
  logic [15:0] reg_hsch1_uplink_pattern_lo_q;
  logic [15:0] reg_hsch1_uplink_pattern_lo_rst;

  assign reg_hsch1_uplink_pattern_lo_wen = wen_i & (adr_i == 7'hd);

  assign reg_hsch1_uplink_pattern_lo_rst[15:0] = 16'h1;

  assign cfg_rw_hsch1_uplink_pattern_lo__constant_test_pattern = reg_hsch1_uplink_pattern_lo_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_uplink_pattern_lo_q <= reg_hsch1_uplink_pattern_lo_rst;
    end else begin
      reg_hsch1_uplink_pattern_lo_q <= reg_hsch1_uplink_pattern_lo_wen ? dat_i[15:0] : reg_hsch1_uplink_pattern_lo_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_gwt_cfg address:7'he
  logic reg_hsch1_gwt_cfg_wen;
  logic [9:0] reg_hsch1_gwt_cfg_q;
  logic [9:0] reg_hsch1_gwt_cfg_rst;

  assign reg_hsch1_gwt_cfg_wen = wen_i & (adr_i == 7'he);

  assign reg_hsch1_gwt_cfg_rst[0:0] = 1'h1;
  assign reg_hsch1_gwt_cfg_rst[6:1] = 6'ha;
  assign reg_hsch1_gwt_cfg_rst[8:7] = 2'h1;
  assign reg_hsch1_gwt_cfg_rst[9:9] = 1'h1;

  assign cfg_rw_hsch1_gwt_cfg__gwt_psi_en = reg_hsch1_gwt_cfg_q[0:0];
  assign cfg_rw_hsch1_gwt_cfg__dll_lock_threshold = reg_hsch1_gwt_cfg_q[6:1];
  assign cfg_rw_hsch1_gwt_cfg__dll_confirm_count_select = reg_hsch1_gwt_cfg_q[8:7];
  assign cfg_rw_hsch1_gwt_cfg__gwt_startup_enable = reg_hsch1_gwt_cfg_q[9:9];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_gwt_cfg_q <= reg_hsch1_gwt_cfg_rst;
    end else begin
      reg_hsch1_gwt_cfg_q <= reg_hsch1_gwt_cfg_wen ? dat_i[9:0] : reg_hsch1_gwt_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_prbs_cfg address:7'hf
  logic reg_hsch1_prbs_cfg_wen;
  logic [15:0] reg_hsch1_prbs_cfg_q;
  logic [15:0] reg_hsch1_prbs_cfg_rst;

  assign reg_hsch1_prbs_cfg_wen = wen_i & (adr_i == 7'hf);

  assign reg_hsch1_prbs_cfg_rst[3:0] = 4'hf;
  assign reg_hsch1_prbs_cfg_rst[9:4] = 6'h0;
  assign reg_hsch1_prbs_cfg_rst[15:10] = 6'h0;

  assign cfg_rw_hsch1_prbs_cfg__prbs_cnt = reg_hsch1_prbs_cfg_q[3:0];
  assign cfg_rw_hsch1_prbs_cfg__prbs_mode = reg_hsch1_prbs_cfg_q[9:4];
  assign cfg_rw_hsch1_prbs_cfg__prbs_on = reg_hsch1_prbs_cfg_q[15:10];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch1_prbs_cfg_q <= reg_hsch1_prbs_cfg_rst;
    end else begin
      reg_hsch1_prbs_cfg_q <= reg_hsch1_prbs_cfg_wen ? dat_i[15:0] : reg_hsch1_prbs_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_start_cfg address:7'h1c
  logic reg_hsch2_start_cfg_wen;
  logic [14:0] reg_hsch2_start_cfg_q;
  logic [14:0] reg_hsch2_start_cfg_rst;

  assign reg_hsch2_start_cfg_wen = wen_i & (adr_i == 7'h1c);

  assign reg_hsch2_start_cfg_rst[0:0] = 1'h1;
  assign reg_hsch2_start_cfg_rst[1:1] = 1'h1;
  assign reg_hsch2_start_cfg_rst[6:2] = 5'h1e;
  assign reg_hsch2_start_cfg_rst[14:7] = 8'hfe;

  assign cfg_rw_hsch2_start_cfg__watchdog_en = reg_hsch2_start_cfg_q[0:0];
  assign cfg_rw_hsch2_start_cfg__timeout_en = reg_hsch2_start_cfg_q[1:1];
  assign cfg_rw_hsch2_start_cfg__timeout_cnt_lock_gwt = reg_hsch2_start_cfg_q[6:2];
  assign cfg_rw_hsch2_start_cfg__timeout_cnt_lock_dagg = reg_hsch2_start_cfg_q[14:7];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_start_cfg_q <= reg_hsch2_start_cfg_rst;
    end else begin
      reg_hsch2_start_cfg_q <= reg_hsch2_start_cfg_wen ? dat_i[14:0] : reg_hsch2_start_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_en_16_1 address:7'h1d
  logic reg_hsch2_en_16_1_wen;
  logic [15:0] reg_hsch2_en_16_1_q;
  logic [15:0] reg_hsch2_en_16_1_rst;

  assign reg_hsch2_en_16_1_wen = wen_i & (adr_i == 7'h1d);

  assign reg_hsch2_en_16_1_rst[15:0] = 16'hffff;

  assign cfg_rw_hsch2_en_16_1__enable_channel = reg_hsch2_en_16_1_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_en_16_1_q <= reg_hsch2_en_16_1_rst;
    end else begin
      reg_hsch2_en_16_1_q <= reg_hsch2_en_16_1_wen ? dat_i[15:0] : reg_hsch2_en_16_1_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_lr_mode address:7'h1e
  logic reg_hsch2_lr_mode_wen;
  logic [11:0] reg_hsch2_lr_mode_q;
  logic [11:0] reg_hsch2_lr_mode_rst;

  assign reg_hsch2_lr_mode_wen = wen_i & (adr_i == 7'h1e);

  assign reg_hsch2_lr_mode_rst[1:0] = 2'h1;
  assign reg_hsch2_lr_mode_rst[3:2] = 2'h1;
  assign reg_hsch2_lr_mode_rst[5:4] = 2'h1;
  assign reg_hsch2_lr_mode_rst[7:6] = 2'h1;
  assign reg_hsch2_lr_mode_rst[9:8] = 2'h1;
  assign reg_hsch2_lr_mode_rst[11:10] = 2'h1;

  assign cfg_rw_hsch2_lr_mode__track_mode_lr1 = reg_hsch2_lr_mode_q[1:0];
  assign cfg_rw_hsch2_lr_mode__track_mode_lr2 = reg_hsch2_lr_mode_q[3:2];
  assign cfg_rw_hsch2_lr_mode__track_mode_lr3 = reg_hsch2_lr_mode_q[5:4];
  assign cfg_rw_hsch2_lr_mode__track_mode_lr4 = reg_hsch2_lr_mode_q[7:6];
  assign cfg_rw_hsch2_lr_mode__track_mode_lr5 = reg_hsch2_lr_mode_q[9:8];
  assign cfg_rw_hsch2_lr_mode__track_mode_lr6 = reg_hsch2_lr_mode_q[11:10];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_lr_mode_q <= reg_hsch2_lr_mode_rst;
    end else begin
      reg_hsch2_lr_mode_q <= reg_hsch2_lr_mode_wen ? dat_i[11:0] : reg_hsch2_lr_mode_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_train_lr_4_1 address:7'h1f
  logic reg_hsch2_train_lr_4_1_wen;
  logic [15:0] reg_hsch2_train_lr_4_1_q;
  logic [15:0] reg_hsch2_train_lr_4_1_rst;

  assign reg_hsch2_train_lr_4_1_wen = wen_i & (adr_i == 7'h1f);

  assign reg_hsch2_train_lr_4_1_rst[3:0] = 4'h0;
  assign reg_hsch2_train_lr_4_1_rst[7:4] = 4'h0;
  assign reg_hsch2_train_lr_4_1_rst[11:8] = 4'h0;
  assign reg_hsch2_train_lr_4_1_rst[15:12] = 4'h0;

  assign cfg_rw_hsch2_train_lr_4_1__train_channel_lr1 = reg_hsch2_train_lr_4_1_q[3:0];
  assign cfg_rw_hsch2_train_lr_4_1__train_channel_lr2 = reg_hsch2_train_lr_4_1_q[7:4];
  assign cfg_rw_hsch2_train_lr_4_1__train_channel_lr3 = reg_hsch2_train_lr_4_1_q[11:8];
  assign cfg_rw_hsch2_train_lr_4_1__train_channel_lr4 = reg_hsch2_train_lr_4_1_q[15:12];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_train_lr_4_1_q <= reg_hsch2_train_lr_4_1_rst;
    end else begin
      reg_hsch2_train_lr_4_1_q <= reg_hsch2_train_lr_4_1_wen ? dat_i[15:0] : reg_hsch2_train_lr_4_1_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_train_lr_6_5_en_24_17 address:7'h20
  logic reg_hsch2_train_lr_6_5_en_24_17_wen;
  logic [15:0] reg_hsch2_train_lr_6_5_en_24_17_q;
  logic [15:0] reg_hsch2_train_lr_6_5_en_24_17_rst;

  assign reg_hsch2_train_lr_6_5_en_24_17_wen = wen_i & (adr_i == 7'h20);

  assign reg_hsch2_train_lr_6_5_en_24_17_rst[3:0] = 4'h0;
  assign reg_hsch2_train_lr_6_5_en_24_17_rst[7:4] = 4'h0;
  assign reg_hsch2_train_lr_6_5_en_24_17_rst[15:8] = 8'hff;

  assign cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr5 = reg_hsch2_train_lr_6_5_en_24_17_q[3:0];
  assign cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr6 = reg_hsch2_train_lr_6_5_en_24_17_q[7:4];
  assign cfg_rw_hsch2_train_lr_6_5_en_24_17__enable_channel = reg_hsch2_train_lr_6_5_en_24_17_q[15:8];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_train_lr_6_5_en_24_17_q <= reg_hsch2_train_lr_6_5_en_24_17_rst;
    end else begin
      reg_hsch2_train_lr_6_5_en_24_17_q <= reg_hsch2_train_lr_6_5_en_24_17_wen ? dat_i[15:0] : reg_hsch2_train_lr_6_5_en_24_17_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_phase_lr1 address:7'h21
  logic reg_hsch2_phase_lr1_wen;
  logic [15:0] reg_hsch2_phase_lr1_q;
  logic [15:0] reg_hsch2_phase_lr1_rst;

  assign reg_hsch2_phase_lr1_wen = wen_i & (adr_i == 7'h21);

  assign reg_hsch2_phase_lr1_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch2_phase_lr1__phase_set_lr1 = reg_hsch2_phase_lr1_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_phase_lr1_q <= reg_hsch2_phase_lr1_rst;
    end else begin
      reg_hsch2_phase_lr1_q <= reg_hsch2_phase_lr1_wen ? dat_i[15:0] : reg_hsch2_phase_lr1_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_phase_lr2 address:7'h22
  logic reg_hsch2_phase_lr2_wen;
  logic [15:0] reg_hsch2_phase_lr2_q;
  logic [15:0] reg_hsch2_phase_lr2_rst;

  assign reg_hsch2_phase_lr2_wen = wen_i & (adr_i == 7'h22);

  assign reg_hsch2_phase_lr2_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch2_phase_lr2__phase_set_lr2 = reg_hsch2_phase_lr2_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_phase_lr2_q <= reg_hsch2_phase_lr2_rst;
    end else begin
      reg_hsch2_phase_lr2_q <= reg_hsch2_phase_lr2_wen ? dat_i[15:0] : reg_hsch2_phase_lr2_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_phase_lr3 address:7'h23
  logic reg_hsch2_phase_lr3_wen;
  logic [15:0] reg_hsch2_phase_lr3_q;
  logic [15:0] reg_hsch2_phase_lr3_rst;

  assign reg_hsch2_phase_lr3_wen = wen_i & (adr_i == 7'h23);

  assign reg_hsch2_phase_lr3_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch2_phase_lr3__phase_set_lr3 = reg_hsch2_phase_lr3_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_phase_lr3_q <= reg_hsch2_phase_lr3_rst;
    end else begin
      reg_hsch2_phase_lr3_q <= reg_hsch2_phase_lr3_wen ? dat_i[15:0] : reg_hsch2_phase_lr3_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_phase_lr4 address:7'h24
  logic reg_hsch2_phase_lr4_wen;
  logic [15:0] reg_hsch2_phase_lr4_q;
  logic [15:0] reg_hsch2_phase_lr4_rst;

  assign reg_hsch2_phase_lr4_wen = wen_i & (adr_i == 7'h24);

  assign reg_hsch2_phase_lr4_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch2_phase_lr4__phase_set_lr4 = reg_hsch2_phase_lr4_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_phase_lr4_q <= reg_hsch2_phase_lr4_rst;
    end else begin
      reg_hsch2_phase_lr4_q <= reg_hsch2_phase_lr4_wen ? dat_i[15:0] : reg_hsch2_phase_lr4_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_phase_lr5 address:7'h25
  logic reg_hsch2_phase_lr5_wen;
  logic [15:0] reg_hsch2_phase_lr5_q;
  logic [15:0] reg_hsch2_phase_lr5_rst;

  assign reg_hsch2_phase_lr5_wen = wen_i & (adr_i == 7'h25);

  assign reg_hsch2_phase_lr5_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch2_phase_lr5__phase_set_lr5 = reg_hsch2_phase_lr5_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_phase_lr5_q <= reg_hsch2_phase_lr5_rst;
    end else begin
      reg_hsch2_phase_lr5_q <= reg_hsch2_phase_lr5_wen ? dat_i[15:0] : reg_hsch2_phase_lr5_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_phase_lr6 address:7'h26
  logic reg_hsch2_phase_lr6_wen;
  logic [15:0] reg_hsch2_phase_lr6_q;
  logic [15:0] reg_hsch2_phase_lr6_rst;

  assign reg_hsch2_phase_lr6_wen = wen_i & (adr_i == 7'h26);

  assign reg_hsch2_phase_lr6_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch2_phase_lr6__phase_set_lr6 = reg_hsch2_phase_lr6_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_phase_lr6_q <= reg_hsch2_phase_lr6_rst;
    end else begin
      reg_hsch2_phase_lr6_q <= reg_hsch2_phase_lr6_wen ? dat_i[15:0] : reg_hsch2_phase_lr6_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_cfg address:7'h27
  logic reg_hsch2_cfg_wen;
  logic [9:0] reg_hsch2_cfg_q;
  logic [9:0] reg_hsch2_cfg_rst;

  assign reg_hsch2_cfg_wen = wen_i & (adr_i == 7'h27);

  assign reg_hsch2_cfg_rst[0:0] = 1'h1;
  assign reg_hsch2_cfg_rst[1:1] = 1'h1;
  assign reg_hsch2_cfg_rst[2:2] = 1'h1;
  assign reg_hsch2_cfg_rst[3:3] = 1'h0;
  assign reg_hsch2_cfg_rst[4:4] = 1'h1;
  assign reg_hsch2_cfg_rst[5:5] = 1'h1;
  assign reg_hsch2_cfg_rst[9:6] = 4'h0;

  assign cfg_rw_hsch2_cfg__data_gating_en = reg_hsch2_cfg_q[0:0];
  assign cfg_rw_hsch2_cfg__re_init_en = reg_hsch2_cfg_q[1:1];
  assign cfg_rw_hsch2_cfg__uplink_scrambler_bypass = reg_hsch2_cfg_q[2:2];
  assign cfg_rw_hsch2_cfg__uplink_scrambler_rst = reg_hsch2_cfg_q[3:3];
  assign cfg_rw_hsch2_cfg__uplink_fec_bypass = reg_hsch2_cfg_q[4:4];
  assign cfg_rw_hsch2_cfg__uplink_interleaver_bypass = reg_hsch2_cfg_q[5:5];
  assign cfg_rw_hsch2_cfg__uplink_test_pattern = reg_hsch2_cfg_q[9:6];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_cfg_q <= reg_hsch2_cfg_rst;
    end else begin
      reg_hsch2_cfg_q <= reg_hsch2_cfg_wen ? dat_i[9:0] : reg_hsch2_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_uplink_pattern_hi address:7'h28
  logic reg_hsch2_uplink_pattern_hi_wen;
  logic [15:0] reg_hsch2_uplink_pattern_hi_q;
  logic [15:0] reg_hsch2_uplink_pattern_hi_rst;

  assign reg_hsch2_uplink_pattern_hi_wen = wen_i & (adr_i == 7'h28);

  assign reg_hsch2_uplink_pattern_hi_rst[15:0] = 16'h0;

  assign cfg_rw_hsch2_uplink_pattern_hi__constant_test_pattern = reg_hsch2_uplink_pattern_hi_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_uplink_pattern_hi_q <= reg_hsch2_uplink_pattern_hi_rst;
    end else begin
      reg_hsch2_uplink_pattern_hi_q <= reg_hsch2_uplink_pattern_hi_wen ? dat_i[15:0] : reg_hsch2_uplink_pattern_hi_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_uplink_pattern_lo address:7'h29
  logic reg_hsch2_uplink_pattern_lo_wen;
  logic [15:0] reg_hsch2_uplink_pattern_lo_q;
  logic [15:0] reg_hsch2_uplink_pattern_lo_rst;

  assign reg_hsch2_uplink_pattern_lo_wen = wen_i & (adr_i == 7'h29);

  assign reg_hsch2_uplink_pattern_lo_rst[15:0] = 16'h1;

  assign cfg_rw_hsch2_uplink_pattern_lo__constant_test_pattern = reg_hsch2_uplink_pattern_lo_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_uplink_pattern_lo_q <= reg_hsch2_uplink_pattern_lo_rst;
    end else begin
      reg_hsch2_uplink_pattern_lo_q <= reg_hsch2_uplink_pattern_lo_wen ? dat_i[15:0] : reg_hsch2_uplink_pattern_lo_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_gwt_cfg address:7'h2a
  logic reg_hsch2_gwt_cfg_wen;
  logic [9:0] reg_hsch2_gwt_cfg_q;
  logic [9:0] reg_hsch2_gwt_cfg_rst;

  assign reg_hsch2_gwt_cfg_wen = wen_i & (adr_i == 7'h2a);

  assign reg_hsch2_gwt_cfg_rst[0:0] = 1'h1;
  assign reg_hsch2_gwt_cfg_rst[6:1] = 6'ha;
  assign reg_hsch2_gwt_cfg_rst[8:7] = 2'h1;
  assign reg_hsch2_gwt_cfg_rst[9:9] = 1'h1;

  assign cfg_rw_hsch2_gwt_cfg__gwt_psi_en = reg_hsch2_gwt_cfg_q[0:0];
  assign cfg_rw_hsch2_gwt_cfg__dll_lock_threshold = reg_hsch2_gwt_cfg_q[6:1];
  assign cfg_rw_hsch2_gwt_cfg__dll_confirm_count_select = reg_hsch2_gwt_cfg_q[8:7];
  assign cfg_rw_hsch2_gwt_cfg__gwt_startup_enable = reg_hsch2_gwt_cfg_q[9:9];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_gwt_cfg_q <= reg_hsch2_gwt_cfg_rst;
    end else begin
      reg_hsch2_gwt_cfg_q <= reg_hsch2_gwt_cfg_wen ? dat_i[9:0] : reg_hsch2_gwt_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_prbs_cfg address:7'h2b
  logic reg_hsch2_prbs_cfg_wen;
  logic [15:0] reg_hsch2_prbs_cfg_q;
  logic [15:0] reg_hsch2_prbs_cfg_rst;

  assign reg_hsch2_prbs_cfg_wen = wen_i & (adr_i == 7'h2b);

  assign reg_hsch2_prbs_cfg_rst[3:0] = 4'hf;
  assign reg_hsch2_prbs_cfg_rst[9:4] = 6'h0;
  assign reg_hsch2_prbs_cfg_rst[15:10] = 6'h0;

  assign cfg_rw_hsch2_prbs_cfg__prbs_cnt = reg_hsch2_prbs_cfg_q[3:0];
  assign cfg_rw_hsch2_prbs_cfg__prbs_mode = reg_hsch2_prbs_cfg_q[9:4];
  assign cfg_rw_hsch2_prbs_cfg__prbs_on = reg_hsch2_prbs_cfg_q[15:10];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch2_prbs_cfg_q <= reg_hsch2_prbs_cfg_rst;
    end else begin
      reg_hsch2_prbs_cfg_q <= reg_hsch2_prbs_cfg_wen ? dat_i[15:0] : reg_hsch2_prbs_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_start_cfg address:7'h38
  logic reg_hsch3_start_cfg_wen;
  logic [14:0] reg_hsch3_start_cfg_q;
  logic [14:0] reg_hsch3_start_cfg_rst;

  assign reg_hsch3_start_cfg_wen = wen_i & (adr_i == 7'h38);

  assign reg_hsch3_start_cfg_rst[0:0] = 1'h1;
  assign reg_hsch3_start_cfg_rst[1:1] = 1'h1;
  assign reg_hsch3_start_cfg_rst[6:2] = 5'h1e;
  assign reg_hsch3_start_cfg_rst[14:7] = 8'hfe;

  assign cfg_rw_hsch3_start_cfg__watchdog_en = reg_hsch3_start_cfg_q[0:0];
  assign cfg_rw_hsch3_start_cfg__timeout_en = reg_hsch3_start_cfg_q[1:1];
  assign cfg_rw_hsch3_start_cfg__timeout_cnt_lock_gwt = reg_hsch3_start_cfg_q[6:2];
  assign cfg_rw_hsch3_start_cfg__timeout_cnt_lock_dagg = reg_hsch3_start_cfg_q[14:7];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_start_cfg_q <= reg_hsch3_start_cfg_rst;
    end else begin
      reg_hsch3_start_cfg_q <= reg_hsch3_start_cfg_wen ? dat_i[14:0] : reg_hsch3_start_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_en_16_1 address:7'h39
  logic reg_hsch3_en_16_1_wen;
  logic [15:0] reg_hsch3_en_16_1_q;
  logic [15:0] reg_hsch3_en_16_1_rst;

  assign reg_hsch3_en_16_1_wen = wen_i & (adr_i == 7'h39);

  assign reg_hsch3_en_16_1_rst[15:0] = 16'hffff;

  assign cfg_rw_hsch3_en_16_1__enable_channel = reg_hsch3_en_16_1_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_en_16_1_q <= reg_hsch3_en_16_1_rst;
    end else begin
      reg_hsch3_en_16_1_q <= reg_hsch3_en_16_1_wen ? dat_i[15:0] : reg_hsch3_en_16_1_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_lr_mode address:7'h3a
  logic reg_hsch3_lr_mode_wen;
  logic [11:0] reg_hsch3_lr_mode_q;
  logic [11:0] reg_hsch3_lr_mode_rst;

  assign reg_hsch3_lr_mode_wen = wen_i & (adr_i == 7'h3a);

  assign reg_hsch3_lr_mode_rst[1:0] = 2'h1;
  assign reg_hsch3_lr_mode_rst[3:2] = 2'h1;
  assign reg_hsch3_lr_mode_rst[5:4] = 2'h1;
  assign reg_hsch3_lr_mode_rst[7:6] = 2'h1;
  assign reg_hsch3_lr_mode_rst[9:8] = 2'h1;
  assign reg_hsch3_lr_mode_rst[11:10] = 2'h1;

  assign cfg_rw_hsch3_lr_mode__track_mode_lr1 = reg_hsch3_lr_mode_q[1:0];
  assign cfg_rw_hsch3_lr_mode__track_mode_lr2 = reg_hsch3_lr_mode_q[3:2];
  assign cfg_rw_hsch3_lr_mode__track_mode_lr3 = reg_hsch3_lr_mode_q[5:4];
  assign cfg_rw_hsch3_lr_mode__track_mode_lr4 = reg_hsch3_lr_mode_q[7:6];
  assign cfg_rw_hsch3_lr_mode__track_mode_lr5 = reg_hsch3_lr_mode_q[9:8];
  assign cfg_rw_hsch3_lr_mode__track_mode_lr6 = reg_hsch3_lr_mode_q[11:10];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_lr_mode_q <= reg_hsch3_lr_mode_rst;
    end else begin
      reg_hsch3_lr_mode_q <= reg_hsch3_lr_mode_wen ? dat_i[11:0] : reg_hsch3_lr_mode_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_train_lr_4_1 address:7'h3b
  logic reg_hsch3_train_lr_4_1_wen;
  logic [15:0] reg_hsch3_train_lr_4_1_q;
  logic [15:0] reg_hsch3_train_lr_4_1_rst;

  assign reg_hsch3_train_lr_4_1_wen = wen_i & (adr_i == 7'h3b);

  assign reg_hsch3_train_lr_4_1_rst[3:0] = 4'h0;
  assign reg_hsch3_train_lr_4_1_rst[7:4] = 4'h0;
  assign reg_hsch3_train_lr_4_1_rst[11:8] = 4'h0;
  assign reg_hsch3_train_lr_4_1_rst[15:12] = 4'h0;

  assign cfg_rw_hsch3_train_lr_4_1__train_channel_lr1 = reg_hsch3_train_lr_4_1_q[3:0];
  assign cfg_rw_hsch3_train_lr_4_1__train_channel_lr2 = reg_hsch3_train_lr_4_1_q[7:4];
  assign cfg_rw_hsch3_train_lr_4_1__train_channel_lr3 = reg_hsch3_train_lr_4_1_q[11:8];
  assign cfg_rw_hsch3_train_lr_4_1__train_channel_lr4 = reg_hsch3_train_lr_4_1_q[15:12];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_train_lr_4_1_q <= reg_hsch3_train_lr_4_1_rst;
    end else begin
      reg_hsch3_train_lr_4_1_q <= reg_hsch3_train_lr_4_1_wen ? dat_i[15:0] : reg_hsch3_train_lr_4_1_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_train_lr_6_5_en_24_17 address:7'h3c
  logic reg_hsch3_train_lr_6_5_en_24_17_wen;
  logic [15:0] reg_hsch3_train_lr_6_5_en_24_17_q;
  logic [15:0] reg_hsch3_train_lr_6_5_en_24_17_rst;

  assign reg_hsch3_train_lr_6_5_en_24_17_wen = wen_i & (adr_i == 7'h3c);

  assign reg_hsch3_train_lr_6_5_en_24_17_rst[3:0] = 4'h0;
  assign reg_hsch3_train_lr_6_5_en_24_17_rst[7:4] = 4'h0;
  assign reg_hsch3_train_lr_6_5_en_24_17_rst[15:8] = 8'hff;

  assign cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr5 = reg_hsch3_train_lr_6_5_en_24_17_q[3:0];
  assign cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr6 = reg_hsch3_train_lr_6_5_en_24_17_q[7:4];
  assign cfg_rw_hsch3_train_lr_6_5_en_24_17__enable_channel = reg_hsch3_train_lr_6_5_en_24_17_q[15:8];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_train_lr_6_5_en_24_17_q <= reg_hsch3_train_lr_6_5_en_24_17_rst;
    end else begin
      reg_hsch3_train_lr_6_5_en_24_17_q <= reg_hsch3_train_lr_6_5_en_24_17_wen ? dat_i[15:0] : reg_hsch3_train_lr_6_5_en_24_17_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_phase_lr1 address:7'h3d
  logic reg_hsch3_phase_lr1_wen;
  logic [15:0] reg_hsch3_phase_lr1_q;
  logic [15:0] reg_hsch3_phase_lr1_rst;

  assign reg_hsch3_phase_lr1_wen = wen_i & (adr_i == 7'h3d);

  assign reg_hsch3_phase_lr1_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch3_phase_lr1__phase_set_lr1 = reg_hsch3_phase_lr1_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_phase_lr1_q <= reg_hsch3_phase_lr1_rst;
    end else begin
      reg_hsch3_phase_lr1_q <= reg_hsch3_phase_lr1_wen ? dat_i[15:0] : reg_hsch3_phase_lr1_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_phase_lr2 address:7'h3e
  logic reg_hsch3_phase_lr2_wen;
  logic [15:0] reg_hsch3_phase_lr2_q;
  logic [15:0] reg_hsch3_phase_lr2_rst;

  assign reg_hsch3_phase_lr2_wen = wen_i & (adr_i == 7'h3e);

  assign reg_hsch3_phase_lr2_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch3_phase_lr2__phase_set_lr2 = reg_hsch3_phase_lr2_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_phase_lr2_q <= reg_hsch3_phase_lr2_rst;
    end else begin
      reg_hsch3_phase_lr2_q <= reg_hsch3_phase_lr2_wen ? dat_i[15:0] : reg_hsch3_phase_lr2_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_phase_lr3 address:7'h3f
  logic reg_hsch3_phase_lr3_wen;
  logic [15:0] reg_hsch3_phase_lr3_q;
  logic [15:0] reg_hsch3_phase_lr3_rst;

  assign reg_hsch3_phase_lr3_wen = wen_i & (adr_i == 7'h3f);

  assign reg_hsch3_phase_lr3_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch3_phase_lr3__phase_set_lr3 = reg_hsch3_phase_lr3_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_phase_lr3_q <= reg_hsch3_phase_lr3_rst;
    end else begin
      reg_hsch3_phase_lr3_q <= reg_hsch3_phase_lr3_wen ? dat_i[15:0] : reg_hsch3_phase_lr3_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_phase_lr4 address:7'h40
  logic reg_hsch3_phase_lr4_wen;
  logic [15:0] reg_hsch3_phase_lr4_q;
  logic [15:0] reg_hsch3_phase_lr4_rst;

  assign reg_hsch3_phase_lr4_wen = wen_i & (adr_i == 7'h40);

  assign reg_hsch3_phase_lr4_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch3_phase_lr4__phase_set_lr4 = reg_hsch3_phase_lr4_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_phase_lr4_q <= reg_hsch3_phase_lr4_rst;
    end else begin
      reg_hsch3_phase_lr4_q <= reg_hsch3_phase_lr4_wen ? dat_i[15:0] : reg_hsch3_phase_lr4_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_phase_lr5 address:7'h41
  logic reg_hsch3_phase_lr5_wen;
  logic [15:0] reg_hsch3_phase_lr5_q;
  logic [15:0] reg_hsch3_phase_lr5_rst;

  assign reg_hsch3_phase_lr5_wen = wen_i & (adr_i == 7'h41);

  assign reg_hsch3_phase_lr5_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch3_phase_lr5__phase_set_lr5 = reg_hsch3_phase_lr5_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_phase_lr5_q <= reg_hsch3_phase_lr5_rst;
    end else begin
      reg_hsch3_phase_lr5_q <= reg_hsch3_phase_lr5_wen ? dat_i[15:0] : reg_hsch3_phase_lr5_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_phase_lr6 address:7'h42
  logic reg_hsch3_phase_lr6_wen;
  logic [15:0] reg_hsch3_phase_lr6_q;
  logic [15:0] reg_hsch3_phase_lr6_rst;

  assign reg_hsch3_phase_lr6_wen = wen_i & (adr_i == 7'h42);

  assign reg_hsch3_phase_lr6_rst[15:0] = 16'h2222;

  assign cfg_rw_hsch3_phase_lr6__phase_set_lr6 = reg_hsch3_phase_lr6_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_phase_lr6_q <= reg_hsch3_phase_lr6_rst;
    end else begin
      reg_hsch3_phase_lr6_q <= reg_hsch3_phase_lr6_wen ? dat_i[15:0] : reg_hsch3_phase_lr6_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_cfg address:7'h43
  logic reg_hsch3_cfg_wen;
  logic [9:0] reg_hsch3_cfg_q;
  logic [9:0] reg_hsch3_cfg_rst;

  assign reg_hsch3_cfg_wen = wen_i & (adr_i == 7'h43);

  assign reg_hsch3_cfg_rst[0:0] = 1'h1;
  assign reg_hsch3_cfg_rst[1:1] = 1'h1;
  assign reg_hsch3_cfg_rst[2:2] = 1'h1;
  assign reg_hsch3_cfg_rst[3:3] = 1'h0;
  assign reg_hsch3_cfg_rst[4:4] = 1'h1;
  assign reg_hsch3_cfg_rst[5:5] = 1'h1;
  assign reg_hsch3_cfg_rst[9:6] = 4'h0;

  assign cfg_rw_hsch3_cfg__data_gating_en = reg_hsch3_cfg_q[0:0];
  assign cfg_rw_hsch3_cfg__re_init_en = reg_hsch3_cfg_q[1:1];
  assign cfg_rw_hsch3_cfg__uplink_scrambler_bypass = reg_hsch3_cfg_q[2:2];
  assign cfg_rw_hsch3_cfg__uplink_scrambler_rst = reg_hsch3_cfg_q[3:3];
  assign cfg_rw_hsch3_cfg__uplink_fec_bypass = reg_hsch3_cfg_q[4:4];
  assign cfg_rw_hsch3_cfg__uplink_interleaver_bypass = reg_hsch3_cfg_q[5:5];
  assign cfg_rw_hsch3_cfg__uplink_test_pattern = reg_hsch3_cfg_q[9:6];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_cfg_q <= reg_hsch3_cfg_rst;
    end else begin
      reg_hsch3_cfg_q <= reg_hsch3_cfg_wen ? dat_i[9:0] : reg_hsch3_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_uplink_pattern_hi address:7'h44
  logic reg_hsch3_uplink_pattern_hi_wen;
  logic [15:0] reg_hsch3_uplink_pattern_hi_q;
  logic [15:0] reg_hsch3_uplink_pattern_hi_rst;

  assign reg_hsch3_uplink_pattern_hi_wen = wen_i & (adr_i == 7'h44);

  assign reg_hsch3_uplink_pattern_hi_rst[15:0] = 16'h0;

  assign cfg_rw_hsch3_uplink_pattern_hi__constant_test_pattern = reg_hsch3_uplink_pattern_hi_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_uplink_pattern_hi_q <= reg_hsch3_uplink_pattern_hi_rst;
    end else begin
      reg_hsch3_uplink_pattern_hi_q <= reg_hsch3_uplink_pattern_hi_wen ? dat_i[15:0] : reg_hsch3_uplink_pattern_hi_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_uplink_pattern_lo address:7'h45
  logic reg_hsch3_uplink_pattern_lo_wen;
  logic [15:0] reg_hsch3_uplink_pattern_lo_q;
  logic [15:0] reg_hsch3_uplink_pattern_lo_rst;

  assign reg_hsch3_uplink_pattern_lo_wen = wen_i & (adr_i == 7'h45);

  assign reg_hsch3_uplink_pattern_lo_rst[15:0] = 16'h1;

  assign cfg_rw_hsch3_uplink_pattern_lo__constant_test_pattern = reg_hsch3_uplink_pattern_lo_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_uplink_pattern_lo_q <= reg_hsch3_uplink_pattern_lo_rst;
    end else begin
      reg_hsch3_uplink_pattern_lo_q <= reg_hsch3_uplink_pattern_lo_wen ? dat_i[15:0] : reg_hsch3_uplink_pattern_lo_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_gwt_cfg address:7'h46
  logic reg_hsch3_gwt_cfg_wen;
  logic [9:0] reg_hsch3_gwt_cfg_q;
  logic [9:0] reg_hsch3_gwt_cfg_rst;

  assign reg_hsch3_gwt_cfg_wen = wen_i & (adr_i == 7'h46);

  assign reg_hsch3_gwt_cfg_rst[0:0] = 1'h1;
  assign reg_hsch3_gwt_cfg_rst[6:1] = 6'ha;
  assign reg_hsch3_gwt_cfg_rst[8:7] = 2'h1;
  assign reg_hsch3_gwt_cfg_rst[9:9] = 1'h1;

  assign cfg_rw_hsch3_gwt_cfg__gwt_psi_en = reg_hsch3_gwt_cfg_q[0:0];
  assign cfg_rw_hsch3_gwt_cfg__dll_lock_threshold = reg_hsch3_gwt_cfg_q[6:1];
  assign cfg_rw_hsch3_gwt_cfg__dll_confirm_count_select = reg_hsch3_gwt_cfg_q[8:7];
  assign cfg_rw_hsch3_gwt_cfg__gwt_startup_enable = reg_hsch3_gwt_cfg_q[9:9];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_gwt_cfg_q <= reg_hsch3_gwt_cfg_rst;
    end else begin
      reg_hsch3_gwt_cfg_q <= reg_hsch3_gwt_cfg_wen ? dat_i[9:0] : reg_hsch3_gwt_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_prbs_cfg address:7'h47
  logic reg_hsch3_prbs_cfg_wen;
  logic [15:0] reg_hsch3_prbs_cfg_q;
  logic [15:0] reg_hsch3_prbs_cfg_rst;

  assign reg_hsch3_prbs_cfg_wen = wen_i & (adr_i == 7'h47);

  assign reg_hsch3_prbs_cfg_rst[3:0] = 4'hf;
  assign reg_hsch3_prbs_cfg_rst[9:4] = 6'h0;
  assign reg_hsch3_prbs_cfg_rst[15:10] = 6'h0;

  assign cfg_rw_hsch3_prbs_cfg__prbs_cnt = reg_hsch3_prbs_cfg_q[3:0];
  assign cfg_rw_hsch3_prbs_cfg__prbs_mode = reg_hsch3_prbs_cfg_q[9:4];
  assign cfg_rw_hsch3_prbs_cfg__prbs_on = reg_hsch3_prbs_cfg_q[15:10];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_hsch3_prbs_cfg_q <= reg_hsch3_prbs_cfg_rst;
    end else begin
      reg_hsch3_prbs_cfg_q <= reg_hsch3_prbs_cfg_wen ? dat_i[15:0] : reg_hsch3_prbs_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////


  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_start_status address:7'h10
  logic [12:0] reg_hsch1_start_status_q;
  assign reg_hsch1_start_status_q[4:0] = cfg_ro_hsch1_start_status__timeout_count_gwt_psi;
  assign reg_hsch1_start_status_q[12:5] = cfg_ro_hsch1_start_status__timeout_count_data_agg;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_lr1 address:7'h11
  logic [15:0] reg_hsch1_lr1_q;
  assign reg_hsch1_lr1_q[15:0] = cfg_ro_hsch1_lr1__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_lr2 address:7'h12
  logic [15:0] reg_hsch1_lr2_q;
  assign reg_hsch1_lr2_q[15:0] = cfg_ro_hsch1_lr2__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_lr3 address:7'h13
  logic [15:0] reg_hsch1_lr3_q;
  assign reg_hsch1_lr3_q[15:0] = cfg_ro_hsch1_lr3__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_lr4 address:7'h14
  logic [15:0] reg_hsch1_lr4_q;
  assign reg_hsch1_lr4_q[15:0] = cfg_ro_hsch1_lr4__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_lr5 address:7'h15
  logic [15:0] reg_hsch1_lr5_q;
  assign reg_hsch1_lr5_q[15:0] = cfg_ro_hsch1_lr5__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_lr6 address:7'h16
  logic [15:0] reg_hsch1_lr6_q;
  assign reg_hsch1_lr6_q[15:0] = cfg_ro_hsch1_lr6__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_lock_16_1 address:7'h17
  logic [15:0] reg_hsch1_lock_16_1_q;
  assign reg_hsch1_lock_16_1_q[15:0] = cfg_ro_hsch1_lock_16_1__lock;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_lock_gwt_24_17 address:7'h18
  logic [8:0] reg_hsch1_lock_gwt_24_17_q;
  assign reg_hsch1_lock_gwt_24_17_q[0:0] = cfg_ro_hsch1_lock_gwt_24_17__lock_gwt;
  assign reg_hsch1_lock_gwt_24_17_q[8:1] = cfg_ro_hsch1_lock_gwt_24_17__lock;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_prbs_lr_4_1 address:7'h19
  logic [15:0] reg_hsch1_prbs_lr_4_1_q;
  assign reg_hsch1_prbs_lr_4_1_q[3:0] = cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr1;
  assign reg_hsch1_prbs_lr_4_1_q[7:4] = cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr2;
  assign reg_hsch1_prbs_lr_4_1_q[11:8] = cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr3;
  assign reg_hsch1_prbs_lr_4_1_q[15:12] = cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr4;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_prbs_lr_6_5_valid_24_17 address:7'h1a
  logic [15:0] reg_hsch1_prbs_lr_6_5_valid_24_17_q;
  assign reg_hsch1_prbs_lr_6_5_valid_24_17_q[3:0] = cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr5;
  assign reg_hsch1_prbs_lr_6_5_valid_24_17_q[7:4] = cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr6;
  assign reg_hsch1_prbs_lr_6_5_valid_24_17_q[15:8] = cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch1_prbs_valid_16_1 address:7'h1b
  logic [15:0] reg_hsch1_prbs_valid_16_1_q;
  assign reg_hsch1_prbs_valid_16_1_q[15:0] = cfg_ro_hsch1_prbs_valid_16_1__prbs_valid_ch16_ch1;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_start_status address:7'h2c
  logic [12:0] reg_hsch2_start_status_q;
  assign reg_hsch2_start_status_q[4:0] = cfg_ro_hsch2_start_status__timeout_count_gwt_psi;
  assign reg_hsch2_start_status_q[12:5] = cfg_ro_hsch2_start_status__timeout_count_data_agg;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_lr1 address:7'h2d
  logic [15:0] reg_hsch2_lr1_q;
  assign reg_hsch2_lr1_q[15:0] = cfg_ro_hsch2_lr1__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_lr2 address:7'h2e
  logic [15:0] reg_hsch2_lr2_q;
  assign reg_hsch2_lr2_q[15:0] = cfg_ro_hsch2_lr2__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_lr3 address:7'h2f
  logic [15:0] reg_hsch2_lr3_q;
  assign reg_hsch2_lr3_q[15:0] = cfg_ro_hsch2_lr3__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_lr4 address:7'h30
  logic [15:0] reg_hsch2_lr4_q;
  assign reg_hsch2_lr4_q[15:0] = cfg_ro_hsch2_lr4__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_lr5 address:7'h31
  logic [15:0] reg_hsch2_lr5_q;
  assign reg_hsch2_lr5_q[15:0] = cfg_ro_hsch2_lr5__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_lr6 address:7'h32
  logic [15:0] reg_hsch2_lr6_q;
  assign reg_hsch2_lr6_q[15:0] = cfg_ro_hsch2_lr6__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_lock_16_1 address:7'h33
  logic [15:0] reg_hsch2_lock_16_1_q;
  assign reg_hsch2_lock_16_1_q[15:0] = cfg_ro_hsch2_lock_16_1__lock;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_lock_gwt_24_17 address:7'h34
  logic [8:0] reg_hsch2_lock_gwt_24_17_q;
  assign reg_hsch2_lock_gwt_24_17_q[0:0] = cfg_ro_hsch2_lock_gwt_24_17__lock_gwt;
  assign reg_hsch2_lock_gwt_24_17_q[8:1] = cfg_ro_hsch2_lock_gwt_24_17__lock;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_prbs_lr_4_1 address:7'h35
  logic [15:0] reg_hsch2_prbs_lr_4_1_q;
  assign reg_hsch2_prbs_lr_4_1_q[3:0] = cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr1;
  assign reg_hsch2_prbs_lr_4_1_q[7:4] = cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr2;
  assign reg_hsch2_prbs_lr_4_1_q[11:8] = cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr3;
  assign reg_hsch2_prbs_lr_4_1_q[15:12] = cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr4;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_prbs_lr_6_5_valid_24_17 address:7'h36
  logic [15:0] reg_hsch2_prbs_lr_6_5_valid_24_17_q;
  assign reg_hsch2_prbs_lr_6_5_valid_24_17_q[3:0] = cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr5;
  assign reg_hsch2_prbs_lr_6_5_valid_24_17_q[7:4] = cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr6;
  assign reg_hsch2_prbs_lr_6_5_valid_24_17_q[15:8] = cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch2_prbs_valid_16_1 address:7'h37
  logic [15:0] reg_hsch2_prbs_valid_16_1_q;
  assign reg_hsch2_prbs_valid_16_1_q[15:0] = cfg_ro_hsch2_prbs_valid_16_1__prbs_valid_ch16_ch1;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_start_status address:7'h48
  logic [12:0] reg_hsch3_start_status_q;
  assign reg_hsch3_start_status_q[4:0] = cfg_ro_hsch3_start_status__timeout_count_gwt_psi;
  assign reg_hsch3_start_status_q[12:5] = cfg_ro_hsch3_start_status__timeout_count_data_agg;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_lr1 address:7'h49
  logic [15:0] reg_hsch3_lr1_q;
  assign reg_hsch3_lr1_q[15:0] = cfg_ro_hsch3_lr1__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_lr2 address:7'h4a
  logic [15:0] reg_hsch3_lr2_q;
  assign reg_hsch3_lr2_q[15:0] = cfg_ro_hsch3_lr2__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_lr3 address:7'h4b
  logic [15:0] reg_hsch3_lr3_q;
  assign reg_hsch3_lr3_q[15:0] = cfg_ro_hsch3_lr3__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_lr4 address:7'h4c
  logic [15:0] reg_hsch3_lr4_q;
  assign reg_hsch3_lr4_q[15:0] = cfg_ro_hsch3_lr4__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_lr5 address:7'h4d
  logic [15:0] reg_hsch3_lr5_q;
  assign reg_hsch3_lr5_q[15:0] = cfg_ro_hsch3_lr5__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_lr6 address:7'h4e
  logic [15:0] reg_hsch3_lr6_q;
  assign reg_hsch3_lr6_q[15:0] = cfg_ro_hsch3_lr6__phase_get_lr;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_lock_16_1 address:7'h4f
  logic [15:0] reg_hsch3_lock_16_1_q;
  assign reg_hsch3_lock_16_1_q[15:0] = cfg_ro_hsch3_lock_16_1__lock;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_lock_gwt_24_17 address:7'h50
  logic [8:0] reg_hsch3_lock_gwt_24_17_q;
  assign reg_hsch3_lock_gwt_24_17_q[0:0] = cfg_ro_hsch3_lock_gwt_24_17__lock_gwt;
  assign reg_hsch3_lock_gwt_24_17_q[8:1] = cfg_ro_hsch3_lock_gwt_24_17__lock;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_prbs_lr_4_1 address:7'h51
  logic [15:0] reg_hsch3_prbs_lr_4_1_q;
  assign reg_hsch3_prbs_lr_4_1_q[3:0] = cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr1;
  assign reg_hsch3_prbs_lr_4_1_q[7:4] = cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr2;
  assign reg_hsch3_prbs_lr_4_1_q[11:8] = cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr3;
  assign reg_hsch3_prbs_lr_4_1_q[15:12] = cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr4;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_prbs_lr_6_5_valid_24_17 address:7'h52
  logic [15:0] reg_hsch3_prbs_lr_6_5_valid_24_17_q;
  assign reg_hsch3_prbs_lr_6_5_valid_24_17_q[3:0] = cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr5;
  assign reg_hsch3_prbs_lr_6_5_valid_24_17_q[7:4] = cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr6;
  assign reg_hsch3_prbs_lr_6_5_valid_24_17_q[15:8] = cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: hsch3_prbs_valid_16_1 address:7'h53
  logic [15:0] reg_hsch3_prbs_valid_16_1_q;
  assign reg_hsch3_prbs_valid_16_1_q[15:0] = cfg_ro_hsch3_prbs_valid_16_1__prbs_valid_ch16_ch1;
  ////////////////////////////////////////////////////////////////////////////


  // Readout multiplexer
  logic [15:0] data_read_mux;
  always @(*)
    case (adr_i)
      7'h0: data_read_mux = {1'h0, reg_hsch1_start_cfg_q};
      7'h1: data_read_mux = reg_hsch1_en_16_1_q;
      7'h2: data_read_mux = {4'h0, reg_hsch1_lr_mode_q};
      7'h3: data_read_mux = reg_hsch1_train_lr_4_1_q;
      7'h4: data_read_mux = reg_hsch1_train_lr_6_5_en_24_17_q;
      7'h5: data_read_mux = reg_hsch1_phase_lr1_q;
      7'h6: data_read_mux = reg_hsch1_phase_lr2_q;
      7'h7: data_read_mux = reg_hsch1_phase_lr3_q;
      7'h8: data_read_mux = reg_hsch1_phase_lr4_q;
      7'h9: data_read_mux = reg_hsch1_phase_lr5_q;
      7'ha: data_read_mux = reg_hsch1_phase_lr6_q;
      7'hb: data_read_mux = {6'h0, reg_hsch1_cfg_q};
      7'hc: data_read_mux = reg_hsch1_uplink_pattern_hi_q;
      7'hd: data_read_mux = reg_hsch1_uplink_pattern_lo_q;
      7'he: data_read_mux = {6'h0, reg_hsch1_gwt_cfg_q};
      7'hf: data_read_mux = reg_hsch1_prbs_cfg_q;
      7'h10: data_read_mux = {3'h0, reg_hsch1_start_status_q};
      7'h11: data_read_mux = reg_hsch1_lr1_q;
      7'h12: data_read_mux = reg_hsch1_lr2_q;
      7'h13: data_read_mux = reg_hsch1_lr3_q;
      7'h14: data_read_mux = reg_hsch1_lr4_q;
      7'h15: data_read_mux = reg_hsch1_lr5_q;
      7'h16: data_read_mux = reg_hsch1_lr6_q;
      7'h17: data_read_mux = reg_hsch1_lock_16_1_q;
      7'h18: data_read_mux = {7'h0, reg_hsch1_lock_gwt_24_17_q};
      7'h19: data_read_mux = reg_hsch1_prbs_lr_4_1_q;
      7'h1a: data_read_mux = reg_hsch1_prbs_lr_6_5_valid_24_17_q;
      7'h1b: data_read_mux = reg_hsch1_prbs_valid_16_1_q;
      7'h1c: data_read_mux = {1'h0, reg_hsch2_start_cfg_q};
      7'h1d: data_read_mux = reg_hsch2_en_16_1_q;
      7'h1e: data_read_mux = {4'h0, reg_hsch2_lr_mode_q};
      7'h1f: data_read_mux = reg_hsch2_train_lr_4_1_q;
      7'h20: data_read_mux = reg_hsch2_train_lr_6_5_en_24_17_q;
      7'h21: data_read_mux = reg_hsch2_phase_lr1_q;
      7'h22: data_read_mux = reg_hsch2_phase_lr2_q;
      7'h23: data_read_mux = reg_hsch2_phase_lr3_q;
      7'h24: data_read_mux = reg_hsch2_phase_lr4_q;
      7'h25: data_read_mux = reg_hsch2_phase_lr5_q;
      7'h26: data_read_mux = reg_hsch2_phase_lr6_q;
      7'h27: data_read_mux = {6'h0, reg_hsch2_cfg_q};
      7'h28: data_read_mux = reg_hsch2_uplink_pattern_hi_q;
      7'h29: data_read_mux = reg_hsch2_uplink_pattern_lo_q;
      7'h2a: data_read_mux = {6'h0, reg_hsch2_gwt_cfg_q};
      7'h2b: data_read_mux = reg_hsch2_prbs_cfg_q;
      7'h2c: data_read_mux = {3'h0, reg_hsch2_start_status_q};
      7'h2d: data_read_mux = reg_hsch2_lr1_q;
      7'h2e: data_read_mux = reg_hsch2_lr2_q;
      7'h2f: data_read_mux = reg_hsch2_lr3_q;
      7'h30: data_read_mux = reg_hsch2_lr4_q;
      7'h31: data_read_mux = reg_hsch2_lr5_q;
      7'h32: data_read_mux = reg_hsch2_lr6_q;
      7'h33: data_read_mux = reg_hsch2_lock_16_1_q;
      7'h34: data_read_mux = {7'h0, reg_hsch2_lock_gwt_24_17_q};
      7'h35: data_read_mux = reg_hsch2_prbs_lr_4_1_q;
      7'h36: data_read_mux = reg_hsch2_prbs_lr_6_5_valid_24_17_q;
      7'h37: data_read_mux = reg_hsch2_prbs_valid_16_1_q;
      7'h38: data_read_mux = {1'h0, reg_hsch3_start_cfg_q};
      7'h39: data_read_mux = reg_hsch3_en_16_1_q;
      7'h3a: data_read_mux = {4'h0, reg_hsch3_lr_mode_q};
      7'h3b: data_read_mux = reg_hsch3_train_lr_4_1_q;
      7'h3c: data_read_mux = reg_hsch3_train_lr_6_5_en_24_17_q;
      7'h3d: data_read_mux = reg_hsch3_phase_lr1_q;
      7'h3e: data_read_mux = reg_hsch3_phase_lr2_q;
      7'h3f: data_read_mux = reg_hsch3_phase_lr3_q;
      7'h40: data_read_mux = reg_hsch3_phase_lr4_q;
      7'h41: data_read_mux = reg_hsch3_phase_lr5_q;
      7'h42: data_read_mux = reg_hsch3_phase_lr6_q;
      7'h43: data_read_mux = {6'h0, reg_hsch3_cfg_q};
      7'h44: data_read_mux = reg_hsch3_uplink_pattern_hi_q;
      7'h45: data_read_mux = reg_hsch3_uplink_pattern_lo_q;
      7'h46: data_read_mux = {6'h0, reg_hsch3_gwt_cfg_q};
      7'h47: data_read_mux = reg_hsch3_prbs_cfg_q;
      7'h48: data_read_mux = {3'h0, reg_hsch3_start_status_q};
      7'h49: data_read_mux = reg_hsch3_lr1_q;
      7'h4a: data_read_mux = reg_hsch3_lr2_q;
      7'h4b: data_read_mux = reg_hsch3_lr3_q;
      7'h4c: data_read_mux = reg_hsch3_lr4_q;
      7'h4d: data_read_mux = reg_hsch3_lr5_q;
      7'h4e: data_read_mux = reg_hsch3_lr6_q;
      7'h4f: data_read_mux = reg_hsch3_lock_16_1_q;
      7'h50: data_read_mux = {7'h0, reg_hsch3_lock_gwt_24_17_q};
      7'h51: data_read_mux = reg_hsch3_prbs_lr_4_1_q;
      7'h52: data_read_mux = reg_hsch3_prbs_lr_6_5_valid_24_17_q;
      7'h53: data_read_mux = reg_hsch3_prbs_valid_16_1_q;
      default: data_read_mux = 16'hDEAD;
    endcase
  assign dat_o = data_read_mux;

endmodule
