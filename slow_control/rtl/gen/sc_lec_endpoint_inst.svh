
//This is a generated file

  logic [8:0] sc_lec_address;
  logic [8:0] sc_lec_bcast_address;
  logic sc_lec_bcast_enable;
  logic sc_lec_clk;
  logic sc_lec_rst;
  logic sc_lec_wr;
  logic sc_lec_rd;
  logic cfg_rw_hsch1_start_cfg__watchdog_en;
  logic cfg_rw_hsch1_start_cfg__timeout_en;
  logic [4:0] cfg_rw_hsch1_start_cfg__timeout_cnt_lock_gwt;
  logic [7:0] cfg_rw_hsch1_start_cfg__timeout_cnt_lock_dagg;
  logic [15:0] cfg_rw_hsch1_en_16_1__enable_channel;
  logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr1;
  logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr2;
  logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr3;
  logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr4;
  logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr5;
  logic [1:0] cfg_rw_hsch1_lr_mode__track_mode_lr6;
  logic [3:0] cfg_rw_hsch1_train_lr_4_1__train_channel_lr1;
  logic [3:0] cfg_rw_hsch1_train_lr_4_1__train_channel_lr2;
  logic [3:0] cfg_rw_hsch1_train_lr_4_1__train_channel_lr3;
  logic [3:0] cfg_rw_hsch1_train_lr_4_1__train_channel_lr4;
  logic [3:0] cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr5;
  logic [3:0] cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr6;
  logic [7:0] cfg_rw_hsch1_train_lr_6_5_en_24_17__enable_channel;
  logic [15:0] cfg_rw_hsch1_phase_lr1__phase_set_lr1;
  logic [15:0] cfg_rw_hsch1_phase_lr2__phase_set_lr2;
  logic [15:0] cfg_rw_hsch1_phase_lr3__phase_set_lr3;
  logic [15:0] cfg_rw_hsch1_phase_lr4__phase_set_lr4;
  logic [15:0] cfg_rw_hsch1_phase_lr5__phase_set_lr5;
  logic [15:0] cfg_rw_hsch1_phase_lr6__phase_set_lr6;
  logic cfg_rw_hsch1_cfg__data_gating_en;
  logic cfg_rw_hsch1_cfg__re_init_en;
  logic cfg_rw_hsch1_cfg__uplink_scrambler_bypass;
  logic cfg_rw_hsch1_cfg__uplink_scrambler_rst;
  logic cfg_rw_hsch1_cfg__uplink_fec_bypass;
  logic cfg_rw_hsch1_cfg__uplink_interleaver_bypass;
  logic [3:0] cfg_rw_hsch1_cfg__uplink_test_pattern;
  logic [15:0] cfg_rw_hsch1_uplink_pattern_hi__constant_test_pattern;
  logic [15:0] cfg_rw_hsch1_uplink_pattern_lo__constant_test_pattern;
  logic cfg_rw_hsch1_gwt_cfg__gwt_psi_en;
  logic [5:0] cfg_rw_hsch1_gwt_cfg__dll_lock_threshold;
  logic [1:0] cfg_rw_hsch1_gwt_cfg__dll_confirm_count_select;
  logic cfg_rw_hsch1_gwt_cfg__gwt_startup_enable;
  logic [3:0] cfg_rw_hsch1_prbs_cfg__prbs_cnt;
  logic [5:0] cfg_rw_hsch1_prbs_cfg__prbs_mode;
  logic [5:0] cfg_rw_hsch1_prbs_cfg__prbs_on;
  logic [4:0] cfg_ro_hsch1_start_status__timeout_count_gwt_psi;
  logic [7:0] cfg_ro_hsch1_start_status__timeout_count_data_agg;
  logic [15:0] cfg_ro_hsch1_lr1__phase_get_lr;
  logic [15:0] cfg_ro_hsch1_lr2__phase_get_lr;
  logic [15:0] cfg_ro_hsch1_lr3__phase_get_lr;
  logic [15:0] cfg_ro_hsch1_lr4__phase_get_lr;
  logic [15:0] cfg_ro_hsch1_lr5__phase_get_lr;
  logic [15:0] cfg_ro_hsch1_lr6__phase_get_lr;
  logic [15:0] cfg_ro_hsch1_lock_16_1__lock;
  logic cfg_ro_hsch1_lock_gwt_24_17__lock_gwt;
  logic [7:0] cfg_ro_hsch1_lock_gwt_24_17__lock;
  logic [3:0] cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr1;
  logic [3:0] cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr2;
  logic [3:0] cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr3;
  logic [3:0] cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr4;
  logic [3:0] cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr5;
  logic [3:0] cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr6;
  logic [7:0] cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17;
  logic [15:0] cfg_ro_hsch1_prbs_valid_16_1__prbs_valid_ch16_ch1;
  logic cfg_rw_hsch2_start_cfg__watchdog_en;
  logic cfg_rw_hsch2_start_cfg__timeout_en;
  logic [4:0] cfg_rw_hsch2_start_cfg__timeout_cnt_lock_gwt;
  logic [7:0] cfg_rw_hsch2_start_cfg__timeout_cnt_lock_dagg;
  logic [15:0] cfg_rw_hsch2_en_16_1__enable_channel;
  logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr1;
  logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr2;
  logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr3;
  logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr4;
  logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr5;
  logic [1:0] cfg_rw_hsch2_lr_mode__track_mode_lr6;
  logic [3:0] cfg_rw_hsch2_train_lr_4_1__train_channel_lr1;
  logic [3:0] cfg_rw_hsch2_train_lr_4_1__train_channel_lr2;
  logic [3:0] cfg_rw_hsch2_train_lr_4_1__train_channel_lr3;
  logic [3:0] cfg_rw_hsch2_train_lr_4_1__train_channel_lr4;
  logic [3:0] cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr5;
  logic [3:0] cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr6;
  logic [7:0] cfg_rw_hsch2_train_lr_6_5_en_24_17__enable_channel;
  logic [15:0] cfg_rw_hsch2_phase_lr1__phase_set_lr1;
  logic [15:0] cfg_rw_hsch2_phase_lr2__phase_set_lr2;
  logic [15:0] cfg_rw_hsch2_phase_lr3__phase_set_lr3;
  logic [15:0] cfg_rw_hsch2_phase_lr4__phase_set_lr4;
  logic [15:0] cfg_rw_hsch2_phase_lr5__phase_set_lr5;
  logic [15:0] cfg_rw_hsch2_phase_lr6__phase_set_lr6;
  logic cfg_rw_hsch2_cfg__data_gating_en;
  logic cfg_rw_hsch2_cfg__re_init_en;
  logic cfg_rw_hsch2_cfg__uplink_scrambler_bypass;
  logic cfg_rw_hsch2_cfg__uplink_scrambler_rst;
  logic cfg_rw_hsch2_cfg__uplink_fec_bypass;
  logic cfg_rw_hsch2_cfg__uplink_interleaver_bypass;
  logic [3:0] cfg_rw_hsch2_cfg__uplink_test_pattern;
  logic [15:0] cfg_rw_hsch2_uplink_pattern_hi__constant_test_pattern;
  logic [15:0] cfg_rw_hsch2_uplink_pattern_lo__constant_test_pattern;
  logic cfg_rw_hsch2_gwt_cfg__gwt_psi_en;
  logic [5:0] cfg_rw_hsch2_gwt_cfg__dll_lock_threshold;
  logic [1:0] cfg_rw_hsch2_gwt_cfg__dll_confirm_count_select;
  logic cfg_rw_hsch2_gwt_cfg__gwt_startup_enable;
  logic [3:0] cfg_rw_hsch2_prbs_cfg__prbs_cnt;
  logic [5:0] cfg_rw_hsch2_prbs_cfg__prbs_mode;
  logic [5:0] cfg_rw_hsch2_prbs_cfg__prbs_on;
  logic [4:0] cfg_ro_hsch2_start_status__timeout_count_gwt_psi;
  logic [7:0] cfg_ro_hsch2_start_status__timeout_count_data_agg;
  logic [15:0] cfg_ro_hsch2_lr1__phase_get_lr;
  logic [15:0] cfg_ro_hsch2_lr2__phase_get_lr;
  logic [15:0] cfg_ro_hsch2_lr3__phase_get_lr;
  logic [15:0] cfg_ro_hsch2_lr4__phase_get_lr;
  logic [15:0] cfg_ro_hsch2_lr5__phase_get_lr;
  logic [15:0] cfg_ro_hsch2_lr6__phase_get_lr;
  logic [15:0] cfg_ro_hsch2_lock_16_1__lock;
  logic cfg_ro_hsch2_lock_gwt_24_17__lock_gwt;
  logic [7:0] cfg_ro_hsch2_lock_gwt_24_17__lock;
  logic [3:0] cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr1;
  logic [3:0] cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr2;
  logic [3:0] cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr3;
  logic [3:0] cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr4;
  logic [3:0] cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr5;
  logic [3:0] cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr6;
  logic [7:0] cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17;
  logic [15:0] cfg_ro_hsch2_prbs_valid_16_1__prbs_valid_ch16_ch1;
  logic cfg_rw_hsch3_start_cfg__watchdog_en;
  logic cfg_rw_hsch3_start_cfg__timeout_en;
  logic [4:0] cfg_rw_hsch3_start_cfg__timeout_cnt_lock_gwt;
  logic [7:0] cfg_rw_hsch3_start_cfg__timeout_cnt_lock_dagg;
  logic [15:0] cfg_rw_hsch3_en_16_1__enable_channel;
  logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr1;
  logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr2;
  logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr3;
  logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr4;
  logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr5;
  logic [1:0] cfg_rw_hsch3_lr_mode__track_mode_lr6;
  logic [3:0] cfg_rw_hsch3_train_lr_4_1__train_channel_lr1;
  logic [3:0] cfg_rw_hsch3_train_lr_4_1__train_channel_lr2;
  logic [3:0] cfg_rw_hsch3_train_lr_4_1__train_channel_lr3;
  logic [3:0] cfg_rw_hsch3_train_lr_4_1__train_channel_lr4;
  logic [3:0] cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr5;
  logic [3:0] cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr6;
  logic [7:0] cfg_rw_hsch3_train_lr_6_5_en_24_17__enable_channel;
  logic [15:0] cfg_rw_hsch3_phase_lr1__phase_set_lr1;
  logic [15:0] cfg_rw_hsch3_phase_lr2__phase_set_lr2;
  logic [15:0] cfg_rw_hsch3_phase_lr3__phase_set_lr3;
  logic [15:0] cfg_rw_hsch3_phase_lr4__phase_set_lr4;
  logic [15:0] cfg_rw_hsch3_phase_lr5__phase_set_lr5;
  logic [15:0] cfg_rw_hsch3_phase_lr6__phase_set_lr6;
  logic cfg_rw_hsch3_cfg__data_gating_en;
  logic cfg_rw_hsch3_cfg__re_init_en;
  logic cfg_rw_hsch3_cfg__uplink_scrambler_bypass;
  logic cfg_rw_hsch3_cfg__uplink_scrambler_rst;
  logic cfg_rw_hsch3_cfg__uplink_fec_bypass;
  logic cfg_rw_hsch3_cfg__uplink_interleaver_bypass;
  logic [3:0] cfg_rw_hsch3_cfg__uplink_test_pattern;
  logic [15:0] cfg_rw_hsch3_uplink_pattern_hi__constant_test_pattern;
  logic [15:0] cfg_rw_hsch3_uplink_pattern_lo__constant_test_pattern;
  logic cfg_rw_hsch3_gwt_cfg__gwt_psi_en;
  logic [5:0] cfg_rw_hsch3_gwt_cfg__dll_lock_threshold;
  logic [1:0] cfg_rw_hsch3_gwt_cfg__dll_confirm_count_select;
  logic cfg_rw_hsch3_gwt_cfg__gwt_startup_enable;
  logic [3:0] cfg_rw_hsch3_prbs_cfg__prbs_cnt;
  logic [5:0] cfg_rw_hsch3_prbs_cfg__prbs_mode;
  logic [5:0] cfg_rw_hsch3_prbs_cfg__prbs_on;
  logic [4:0] cfg_ro_hsch3_start_status__timeout_count_gwt_psi;
  logic [7:0] cfg_ro_hsch3_start_status__timeout_count_data_agg;
  logic [15:0] cfg_ro_hsch3_lr1__phase_get_lr;
  logic [15:0] cfg_ro_hsch3_lr2__phase_get_lr;
  logic [15:0] cfg_ro_hsch3_lr3__phase_get_lr;
  logic [15:0] cfg_ro_hsch3_lr4__phase_get_lr;
  logic [15:0] cfg_ro_hsch3_lr5__phase_get_lr;
  logic [15:0] cfg_ro_hsch3_lr6__phase_get_lr;
  logic [15:0] cfg_ro_hsch3_lock_16_1__lock;
  logic cfg_ro_hsch3_lock_gwt_24_17__lock_gwt;
  logic [7:0] cfg_ro_hsch3_lock_gwt_24_17__lock;
  logic [3:0] cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr1;
  logic [3:0] cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr2;
  logic [3:0] cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr3;
  logic [3:0] cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr4;
  logic [3:0] cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr5;
  logic [3:0] cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr6;
  logic [7:0] cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17;
  logic [15:0] cfg_ro_hsch3_prbs_valid_16_1__prbs_valid_ch16_ch1;

  sc_lec_endpoint sc_lec_endpoint (
    .cfg_rw_hsch1_start_cfg__watchdog_en (cfg_rw_hsch1_start_cfg__watchdog_en),
    .cfg_rw_hsch1_start_cfg__timeout_en (cfg_rw_hsch1_start_cfg__timeout_en),
    .cfg_rw_hsch1_start_cfg__timeout_cnt_lock_gwt (cfg_rw_hsch1_start_cfg__timeout_cnt_lock_gwt),
    .cfg_rw_hsch1_start_cfg__timeout_cnt_lock_dagg (cfg_rw_hsch1_start_cfg__timeout_cnt_lock_dagg),
    .cfg_rw_hsch1_en_16_1__enable_channel (cfg_rw_hsch1_en_16_1__enable_channel),
    .cfg_rw_hsch1_lr_mode__track_mode_lr1 (cfg_rw_hsch1_lr_mode__track_mode_lr1),
    .cfg_rw_hsch1_lr_mode__track_mode_lr2 (cfg_rw_hsch1_lr_mode__track_mode_lr2),
    .cfg_rw_hsch1_lr_mode__track_mode_lr3 (cfg_rw_hsch1_lr_mode__track_mode_lr3),
    .cfg_rw_hsch1_lr_mode__track_mode_lr4 (cfg_rw_hsch1_lr_mode__track_mode_lr4),
    .cfg_rw_hsch1_lr_mode__track_mode_lr5 (cfg_rw_hsch1_lr_mode__track_mode_lr5),
    .cfg_rw_hsch1_lr_mode__track_mode_lr6 (cfg_rw_hsch1_lr_mode__track_mode_lr6),
    .cfg_rw_hsch1_train_lr_4_1__train_channel_lr1 (cfg_rw_hsch1_train_lr_4_1__train_channel_lr1),
    .cfg_rw_hsch1_train_lr_4_1__train_channel_lr2 (cfg_rw_hsch1_train_lr_4_1__train_channel_lr2),
    .cfg_rw_hsch1_train_lr_4_1__train_channel_lr3 (cfg_rw_hsch1_train_lr_4_1__train_channel_lr3),
    .cfg_rw_hsch1_train_lr_4_1__train_channel_lr4 (cfg_rw_hsch1_train_lr_4_1__train_channel_lr4),
    .cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr5 (cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr5),
    .cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr6 (cfg_rw_hsch1_train_lr_6_5_en_24_17__train_channel_lr6),
    .cfg_rw_hsch1_train_lr_6_5_en_24_17__enable_channel (cfg_rw_hsch1_train_lr_6_5_en_24_17__enable_channel),
    .cfg_rw_hsch1_phase_lr1__phase_set_lr1 (cfg_rw_hsch1_phase_lr1__phase_set_lr1),
    .cfg_rw_hsch1_phase_lr2__phase_set_lr2 (cfg_rw_hsch1_phase_lr2__phase_set_lr2),
    .cfg_rw_hsch1_phase_lr3__phase_set_lr3 (cfg_rw_hsch1_phase_lr3__phase_set_lr3),
    .cfg_rw_hsch1_phase_lr4__phase_set_lr4 (cfg_rw_hsch1_phase_lr4__phase_set_lr4),
    .cfg_rw_hsch1_phase_lr5__phase_set_lr5 (cfg_rw_hsch1_phase_lr5__phase_set_lr5),
    .cfg_rw_hsch1_phase_lr6__phase_set_lr6 (cfg_rw_hsch1_phase_lr6__phase_set_lr6),
    .cfg_rw_hsch1_cfg__data_gating_en (cfg_rw_hsch1_cfg__data_gating_en),
    .cfg_rw_hsch1_cfg__re_init_en (cfg_rw_hsch1_cfg__re_init_en),
    .cfg_rw_hsch1_cfg__uplink_scrambler_bypass (cfg_rw_hsch1_cfg__uplink_scrambler_bypass),
    .cfg_rw_hsch1_cfg__uplink_scrambler_rst (cfg_rw_hsch1_cfg__uplink_scrambler_rst),
    .cfg_rw_hsch1_cfg__uplink_fec_bypass (cfg_rw_hsch1_cfg__uplink_fec_bypass),
    .cfg_rw_hsch1_cfg__uplink_interleaver_bypass (cfg_rw_hsch1_cfg__uplink_interleaver_bypass),
    .cfg_rw_hsch1_cfg__uplink_test_pattern (cfg_rw_hsch1_cfg__uplink_test_pattern),
    .cfg_rw_hsch1_uplink_pattern_hi__constant_test_pattern (cfg_rw_hsch1_uplink_pattern_hi__constant_test_pattern),
    .cfg_rw_hsch1_uplink_pattern_lo__constant_test_pattern (cfg_rw_hsch1_uplink_pattern_lo__constant_test_pattern),
    .cfg_rw_hsch1_gwt_cfg__gwt_psi_en (cfg_rw_hsch1_gwt_cfg__gwt_psi_en),
    .cfg_rw_hsch1_gwt_cfg__dll_lock_threshold (cfg_rw_hsch1_gwt_cfg__dll_lock_threshold),
    .cfg_rw_hsch1_gwt_cfg__dll_confirm_count_select (cfg_rw_hsch1_gwt_cfg__dll_confirm_count_select),
    .cfg_rw_hsch1_gwt_cfg__gwt_startup_enable (cfg_rw_hsch1_gwt_cfg__gwt_startup_enable),
    .cfg_rw_hsch1_prbs_cfg__prbs_cnt (cfg_rw_hsch1_prbs_cfg__prbs_cnt),
    .cfg_rw_hsch1_prbs_cfg__prbs_mode (cfg_rw_hsch1_prbs_cfg__prbs_mode),
    .cfg_rw_hsch1_prbs_cfg__prbs_on (cfg_rw_hsch1_prbs_cfg__prbs_on),
    .cfg_ro_hsch1_start_status__timeout_count_gwt_psi (cfg_ro_hsch1_start_status__timeout_count_gwt_psi),
    .cfg_ro_hsch1_start_status__timeout_count_data_agg (cfg_ro_hsch1_start_status__timeout_count_data_agg),
    .cfg_ro_hsch1_lr1__phase_get_lr (cfg_ro_hsch1_lr1__phase_get_lr),
    .cfg_ro_hsch1_lr2__phase_get_lr (cfg_ro_hsch1_lr2__phase_get_lr),
    .cfg_ro_hsch1_lr3__phase_get_lr (cfg_ro_hsch1_lr3__phase_get_lr),
    .cfg_ro_hsch1_lr4__phase_get_lr (cfg_ro_hsch1_lr4__phase_get_lr),
    .cfg_ro_hsch1_lr5__phase_get_lr (cfg_ro_hsch1_lr5__phase_get_lr),
    .cfg_ro_hsch1_lr6__phase_get_lr (cfg_ro_hsch1_lr6__phase_get_lr),
    .cfg_ro_hsch1_lock_16_1__lock (cfg_ro_hsch1_lock_16_1__lock),
    .cfg_ro_hsch1_lock_gwt_24_17__lock_gwt (cfg_ro_hsch1_lock_gwt_24_17__lock_gwt),
    .cfg_ro_hsch1_lock_gwt_24_17__lock (cfg_ro_hsch1_lock_gwt_24_17__lock),
    .cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr1 (cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr1),
    .cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr2 (cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr2),
    .cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr3 (cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr3),
    .cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr4 (cfg_ro_hsch1_prbs_lr_4_1__prbs_error_lr4),
    .cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr5 (cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr5),
    .cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr6 (cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_error_lr6),
    .cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17 (cfg_ro_hsch1_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17),
    .cfg_ro_hsch1_prbs_valid_16_1__prbs_valid_ch16_ch1 (cfg_ro_hsch1_prbs_valid_16_1__prbs_valid_ch16_ch1),
    .cfg_rw_hsch2_start_cfg__watchdog_en (cfg_rw_hsch2_start_cfg__watchdog_en),
    .cfg_rw_hsch2_start_cfg__timeout_en (cfg_rw_hsch2_start_cfg__timeout_en),
    .cfg_rw_hsch2_start_cfg__timeout_cnt_lock_gwt (cfg_rw_hsch2_start_cfg__timeout_cnt_lock_gwt),
    .cfg_rw_hsch2_start_cfg__timeout_cnt_lock_dagg (cfg_rw_hsch2_start_cfg__timeout_cnt_lock_dagg),
    .cfg_rw_hsch2_en_16_1__enable_channel (cfg_rw_hsch2_en_16_1__enable_channel),
    .cfg_rw_hsch2_lr_mode__track_mode_lr1 (cfg_rw_hsch2_lr_mode__track_mode_lr1),
    .cfg_rw_hsch2_lr_mode__track_mode_lr2 (cfg_rw_hsch2_lr_mode__track_mode_lr2),
    .cfg_rw_hsch2_lr_mode__track_mode_lr3 (cfg_rw_hsch2_lr_mode__track_mode_lr3),
    .cfg_rw_hsch2_lr_mode__track_mode_lr4 (cfg_rw_hsch2_lr_mode__track_mode_lr4),
    .cfg_rw_hsch2_lr_mode__track_mode_lr5 (cfg_rw_hsch2_lr_mode__track_mode_lr5),
    .cfg_rw_hsch2_lr_mode__track_mode_lr6 (cfg_rw_hsch2_lr_mode__track_mode_lr6),
    .cfg_rw_hsch2_train_lr_4_1__train_channel_lr1 (cfg_rw_hsch2_train_lr_4_1__train_channel_lr1),
    .cfg_rw_hsch2_train_lr_4_1__train_channel_lr2 (cfg_rw_hsch2_train_lr_4_1__train_channel_lr2),
    .cfg_rw_hsch2_train_lr_4_1__train_channel_lr3 (cfg_rw_hsch2_train_lr_4_1__train_channel_lr3),
    .cfg_rw_hsch2_train_lr_4_1__train_channel_lr4 (cfg_rw_hsch2_train_lr_4_1__train_channel_lr4),
    .cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr5 (cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr5),
    .cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr6 (cfg_rw_hsch2_train_lr_6_5_en_24_17__train_channel_lr6),
    .cfg_rw_hsch2_train_lr_6_5_en_24_17__enable_channel (cfg_rw_hsch2_train_lr_6_5_en_24_17__enable_channel),
    .cfg_rw_hsch2_phase_lr1__phase_set_lr1 (cfg_rw_hsch2_phase_lr1__phase_set_lr1),
    .cfg_rw_hsch2_phase_lr2__phase_set_lr2 (cfg_rw_hsch2_phase_lr2__phase_set_lr2),
    .cfg_rw_hsch2_phase_lr3__phase_set_lr3 (cfg_rw_hsch2_phase_lr3__phase_set_lr3),
    .cfg_rw_hsch2_phase_lr4__phase_set_lr4 (cfg_rw_hsch2_phase_lr4__phase_set_lr4),
    .cfg_rw_hsch2_phase_lr5__phase_set_lr5 (cfg_rw_hsch2_phase_lr5__phase_set_lr5),
    .cfg_rw_hsch2_phase_lr6__phase_set_lr6 (cfg_rw_hsch2_phase_lr6__phase_set_lr6),
    .cfg_rw_hsch2_cfg__data_gating_en (cfg_rw_hsch2_cfg__data_gating_en),
    .cfg_rw_hsch2_cfg__re_init_en (cfg_rw_hsch2_cfg__re_init_en),
    .cfg_rw_hsch2_cfg__uplink_scrambler_bypass (cfg_rw_hsch2_cfg__uplink_scrambler_bypass),
    .cfg_rw_hsch2_cfg__uplink_scrambler_rst (cfg_rw_hsch2_cfg__uplink_scrambler_rst),
    .cfg_rw_hsch2_cfg__uplink_fec_bypass (cfg_rw_hsch2_cfg__uplink_fec_bypass),
    .cfg_rw_hsch2_cfg__uplink_interleaver_bypass (cfg_rw_hsch2_cfg__uplink_interleaver_bypass),
    .cfg_rw_hsch2_cfg__uplink_test_pattern (cfg_rw_hsch2_cfg__uplink_test_pattern),
    .cfg_rw_hsch2_uplink_pattern_hi__constant_test_pattern (cfg_rw_hsch2_uplink_pattern_hi__constant_test_pattern),
    .cfg_rw_hsch2_uplink_pattern_lo__constant_test_pattern (cfg_rw_hsch2_uplink_pattern_lo__constant_test_pattern),
    .cfg_rw_hsch2_gwt_cfg__gwt_psi_en (cfg_rw_hsch2_gwt_cfg__gwt_psi_en),
    .cfg_rw_hsch2_gwt_cfg__dll_lock_threshold (cfg_rw_hsch2_gwt_cfg__dll_lock_threshold),
    .cfg_rw_hsch2_gwt_cfg__dll_confirm_count_select (cfg_rw_hsch2_gwt_cfg__dll_confirm_count_select),
    .cfg_rw_hsch2_gwt_cfg__gwt_startup_enable (cfg_rw_hsch2_gwt_cfg__gwt_startup_enable),
    .cfg_rw_hsch2_prbs_cfg__prbs_cnt (cfg_rw_hsch2_prbs_cfg__prbs_cnt),
    .cfg_rw_hsch2_prbs_cfg__prbs_mode (cfg_rw_hsch2_prbs_cfg__prbs_mode),
    .cfg_rw_hsch2_prbs_cfg__prbs_on (cfg_rw_hsch2_prbs_cfg__prbs_on),
    .cfg_ro_hsch2_start_status__timeout_count_gwt_psi (cfg_ro_hsch2_start_status__timeout_count_gwt_psi),
    .cfg_ro_hsch2_start_status__timeout_count_data_agg (cfg_ro_hsch2_start_status__timeout_count_data_agg),
    .cfg_ro_hsch2_lr1__phase_get_lr (cfg_ro_hsch2_lr1__phase_get_lr),
    .cfg_ro_hsch2_lr2__phase_get_lr (cfg_ro_hsch2_lr2__phase_get_lr),
    .cfg_ro_hsch2_lr3__phase_get_lr (cfg_ro_hsch2_lr3__phase_get_lr),
    .cfg_ro_hsch2_lr4__phase_get_lr (cfg_ro_hsch2_lr4__phase_get_lr),
    .cfg_ro_hsch2_lr5__phase_get_lr (cfg_ro_hsch2_lr5__phase_get_lr),
    .cfg_ro_hsch2_lr6__phase_get_lr (cfg_ro_hsch2_lr6__phase_get_lr),
    .cfg_ro_hsch2_lock_16_1__lock (cfg_ro_hsch2_lock_16_1__lock),
    .cfg_ro_hsch2_lock_gwt_24_17__lock_gwt (cfg_ro_hsch2_lock_gwt_24_17__lock_gwt),
    .cfg_ro_hsch2_lock_gwt_24_17__lock (cfg_ro_hsch2_lock_gwt_24_17__lock),
    .cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr1 (cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr1),
    .cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr2 (cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr2),
    .cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr3 (cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr3),
    .cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr4 (cfg_ro_hsch2_prbs_lr_4_1__prbs_error_lr4),
    .cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr5 (cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr5),
    .cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr6 (cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_error_lr6),
    .cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17 (cfg_ro_hsch2_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17),
    .cfg_ro_hsch2_prbs_valid_16_1__prbs_valid_ch16_ch1 (cfg_ro_hsch2_prbs_valid_16_1__prbs_valid_ch16_ch1),
    .cfg_rw_hsch3_start_cfg__watchdog_en (cfg_rw_hsch3_start_cfg__watchdog_en),
    .cfg_rw_hsch3_start_cfg__timeout_en (cfg_rw_hsch3_start_cfg__timeout_en),
    .cfg_rw_hsch3_start_cfg__timeout_cnt_lock_gwt (cfg_rw_hsch3_start_cfg__timeout_cnt_lock_gwt),
    .cfg_rw_hsch3_start_cfg__timeout_cnt_lock_dagg (cfg_rw_hsch3_start_cfg__timeout_cnt_lock_dagg),
    .cfg_rw_hsch3_en_16_1__enable_channel (cfg_rw_hsch3_en_16_1__enable_channel),
    .cfg_rw_hsch3_lr_mode__track_mode_lr1 (cfg_rw_hsch3_lr_mode__track_mode_lr1),
    .cfg_rw_hsch3_lr_mode__track_mode_lr2 (cfg_rw_hsch3_lr_mode__track_mode_lr2),
    .cfg_rw_hsch3_lr_mode__track_mode_lr3 (cfg_rw_hsch3_lr_mode__track_mode_lr3),
    .cfg_rw_hsch3_lr_mode__track_mode_lr4 (cfg_rw_hsch3_lr_mode__track_mode_lr4),
    .cfg_rw_hsch3_lr_mode__track_mode_lr5 (cfg_rw_hsch3_lr_mode__track_mode_lr5),
    .cfg_rw_hsch3_lr_mode__track_mode_lr6 (cfg_rw_hsch3_lr_mode__track_mode_lr6),
    .cfg_rw_hsch3_train_lr_4_1__train_channel_lr1 (cfg_rw_hsch3_train_lr_4_1__train_channel_lr1),
    .cfg_rw_hsch3_train_lr_4_1__train_channel_lr2 (cfg_rw_hsch3_train_lr_4_1__train_channel_lr2),
    .cfg_rw_hsch3_train_lr_4_1__train_channel_lr3 (cfg_rw_hsch3_train_lr_4_1__train_channel_lr3),
    .cfg_rw_hsch3_train_lr_4_1__train_channel_lr4 (cfg_rw_hsch3_train_lr_4_1__train_channel_lr4),
    .cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr5 (cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr5),
    .cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr6 (cfg_rw_hsch3_train_lr_6_5_en_24_17__train_channel_lr6),
    .cfg_rw_hsch3_train_lr_6_5_en_24_17__enable_channel (cfg_rw_hsch3_train_lr_6_5_en_24_17__enable_channel),
    .cfg_rw_hsch3_phase_lr1__phase_set_lr1 (cfg_rw_hsch3_phase_lr1__phase_set_lr1),
    .cfg_rw_hsch3_phase_lr2__phase_set_lr2 (cfg_rw_hsch3_phase_lr2__phase_set_lr2),
    .cfg_rw_hsch3_phase_lr3__phase_set_lr3 (cfg_rw_hsch3_phase_lr3__phase_set_lr3),
    .cfg_rw_hsch3_phase_lr4__phase_set_lr4 (cfg_rw_hsch3_phase_lr4__phase_set_lr4),
    .cfg_rw_hsch3_phase_lr5__phase_set_lr5 (cfg_rw_hsch3_phase_lr5__phase_set_lr5),
    .cfg_rw_hsch3_phase_lr6__phase_set_lr6 (cfg_rw_hsch3_phase_lr6__phase_set_lr6),
    .cfg_rw_hsch3_cfg__data_gating_en (cfg_rw_hsch3_cfg__data_gating_en),
    .cfg_rw_hsch3_cfg__re_init_en (cfg_rw_hsch3_cfg__re_init_en),
    .cfg_rw_hsch3_cfg__uplink_scrambler_bypass (cfg_rw_hsch3_cfg__uplink_scrambler_bypass),
    .cfg_rw_hsch3_cfg__uplink_scrambler_rst (cfg_rw_hsch3_cfg__uplink_scrambler_rst),
    .cfg_rw_hsch3_cfg__uplink_fec_bypass (cfg_rw_hsch3_cfg__uplink_fec_bypass),
    .cfg_rw_hsch3_cfg__uplink_interleaver_bypass (cfg_rw_hsch3_cfg__uplink_interleaver_bypass),
    .cfg_rw_hsch3_cfg__uplink_test_pattern (cfg_rw_hsch3_cfg__uplink_test_pattern),
    .cfg_rw_hsch3_uplink_pattern_hi__constant_test_pattern (cfg_rw_hsch3_uplink_pattern_hi__constant_test_pattern),
    .cfg_rw_hsch3_uplink_pattern_lo__constant_test_pattern (cfg_rw_hsch3_uplink_pattern_lo__constant_test_pattern),
    .cfg_rw_hsch3_gwt_cfg__gwt_psi_en (cfg_rw_hsch3_gwt_cfg__gwt_psi_en),
    .cfg_rw_hsch3_gwt_cfg__dll_lock_threshold (cfg_rw_hsch3_gwt_cfg__dll_lock_threshold),
    .cfg_rw_hsch3_gwt_cfg__dll_confirm_count_select (cfg_rw_hsch3_gwt_cfg__dll_confirm_count_select),
    .cfg_rw_hsch3_gwt_cfg__gwt_startup_enable (cfg_rw_hsch3_gwt_cfg__gwt_startup_enable),
    .cfg_rw_hsch3_prbs_cfg__prbs_cnt (cfg_rw_hsch3_prbs_cfg__prbs_cnt),
    .cfg_rw_hsch3_prbs_cfg__prbs_mode (cfg_rw_hsch3_prbs_cfg__prbs_mode),
    .cfg_rw_hsch3_prbs_cfg__prbs_on (cfg_rw_hsch3_prbs_cfg__prbs_on),
    .cfg_ro_hsch3_start_status__timeout_count_gwt_psi (cfg_ro_hsch3_start_status__timeout_count_gwt_psi),
    .cfg_ro_hsch3_start_status__timeout_count_data_agg (cfg_ro_hsch3_start_status__timeout_count_data_agg),
    .cfg_ro_hsch3_lr1__phase_get_lr (cfg_ro_hsch3_lr1__phase_get_lr),
    .cfg_ro_hsch3_lr2__phase_get_lr (cfg_ro_hsch3_lr2__phase_get_lr),
    .cfg_ro_hsch3_lr3__phase_get_lr (cfg_ro_hsch3_lr3__phase_get_lr),
    .cfg_ro_hsch3_lr4__phase_get_lr (cfg_ro_hsch3_lr4__phase_get_lr),
    .cfg_ro_hsch3_lr5__phase_get_lr (cfg_ro_hsch3_lr5__phase_get_lr),
    .cfg_ro_hsch3_lr6__phase_get_lr (cfg_ro_hsch3_lr6__phase_get_lr),
    .cfg_ro_hsch3_lock_16_1__lock (cfg_ro_hsch3_lock_16_1__lock),
    .cfg_ro_hsch3_lock_gwt_24_17__lock_gwt (cfg_ro_hsch3_lock_gwt_24_17__lock_gwt),
    .cfg_ro_hsch3_lock_gwt_24_17__lock (cfg_ro_hsch3_lock_gwt_24_17__lock),
    .cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr1 (cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr1),
    .cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr2 (cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr2),
    .cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr3 (cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr3),
    .cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr4 (cfg_ro_hsch3_prbs_lr_4_1__prbs_error_lr4),
    .cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr5 (cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr5),
    .cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr6 (cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_error_lr6),
    .cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17 (cfg_ro_hsch3_prbs_lr_6_5_valid_24_17__prbs_valid_ch24_ch17),
    .cfg_ro_hsch3_prbs_valid_16_1__prbs_valid_ch16_ch1 (cfg_ro_hsch3_prbs_valid_16_1__prbs_valid_ch16_ch1),
    .slow_control_address       (sc_lec_address),
    .slow_control_bcast_address (sc_lec_bcast_address),
    .slow_control_bcast_enable  (sc_lec_bcast_enable),
    .slow_control_clk           (sc_lec_clk),
    .slow_control_rst           (sc_lec_rst),
    .slow_control_wr            (sc_lec_wr),
    .slow_control_rd            (sc_lec_rd)
  );
