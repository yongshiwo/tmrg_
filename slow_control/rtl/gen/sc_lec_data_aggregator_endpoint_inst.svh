
//This is a generated file

  logic [7:0] sc_lec_data_aggregator_endpoint_address;
  logic [7:0] sc_lec_data_aggregator_endpoint_bcast_address;
  logic       sc_lec_data_aggregator_endpoint_bcast_enable;
  logic [7:0] sc_lec_data_aggregator_endpoint_bcast_address_mask;
  logic       sc_lec_data_aggregator_clk;
  logic       sc_lec_data_aggregator_rst;
  logic       sc_lec_data_aggregator_wr;
  logic       sc_lec_data_aggregator_rd;
  logic [15:0] cfg_rw_enable_channel_16_1_cfg__ch_16_1;
  logic [7:0] cfg_rw_enable_channel_24_17_cfg__ch_24_17;
  logic [11:0] cfg_rw_track_mode_cfg__lr_all;
  logic [3:0] cfg_rw_train_channel_4_1_cfg__lr1;
  logic [3:0] cfg_rw_train_channel_4_1_cfg__lr2;
  logic [3:0] cfg_rw_train_channel_4_1_cfg__lr3;
  logic [3:0] cfg_rw_train_channel_4_1_cfg__lr4;
  logic [3:0] cfg_rw_train_channel_6_5_cfg__lr5;
  logic [3:0] cfg_rw_train_channel_6_5_cfg__lr6;
  logic [15:0] cfg_rw_phase_set_lr1_cfg__lr1;
  logic [15:0] cfg_rw_phase_set_lr2_cfg__lr2;
  logic [15:0] cfg_rw_phase_set_lr3_cfg__lr3;
  logic [15:0] cfg_rw_phase_set_lr4_cfg__lr4;
  logic [15:0] cfg_rw_phase_set_lr5_cfg__lr5;
  logic [15:0] cfg_rw_phase_set_lr6_cfg__lr6;
  logic cfg_rw_control_cfg__data_gating_en;
  logic cfg_rw_control_cfg__re_init_en;
  logic [3:0] cfg_rw_prbs_cfg__prbs_cnt;
  logic [5:0] cfg_rw_prbs_cfg__prbs_mode;
  logic [5:0] cfg_rw_prbs_cfg__prbs_on;
  logic [15:0] cfg_ro_phase_get_lr1_status__lr1;
  logic [15:0] cfg_ro_phase_get_lr2_status__lr2;
  logic [15:0] cfg_ro_phase_get_lr3_status__lr3;
  logic [15:0] cfg_ro_phase_get_lr4_status__lr4;
  logic [15:0] cfg_ro_phase_get_lr5_status__lr5;
  logic [15:0] cfg_ro_phase_get_lr6_status__lr6;
  logic [15:0] cfg_ro_lock_16_1_status__ch_16_1;
  logic [7:0] cfg_ro_lock_24_17_status_status__lock;
  logic [15:0] cfg_ro_prbs_error_4_1_status__lr_4_1;
  logic [7:0] cfg_ro_prbs_error_6_5_status__lr_6_5;
  logic [7:0] cfg_ro_prbs_valid_24_17_status__ch_24_17;
  logic [15:0] cfg_ro_prbs_valid_16_1_status__ch_16_1;

  sc_lec_data_aggregator_endpoint sc_lec_data_aggregator_endpoint (
    .cfg_rw_enable_channel_16_1_cfg__ch_16_1 (cfg_rw_enable_channel_16_1_cfg__ch_16_1),
    .cfg_rw_enable_channel_24_17_cfg__ch_24_17 (cfg_rw_enable_channel_24_17_cfg__ch_24_17),
    .cfg_rw_track_mode_cfg__lr_all (cfg_rw_track_mode_cfg__lr_all),
    .cfg_rw_train_channel_4_1_cfg__lr1 (cfg_rw_train_channel_4_1_cfg__lr1),
    .cfg_rw_train_channel_4_1_cfg__lr2 (cfg_rw_train_channel_4_1_cfg__lr2),
    .cfg_rw_train_channel_4_1_cfg__lr3 (cfg_rw_train_channel_4_1_cfg__lr3),
    .cfg_rw_train_channel_4_1_cfg__lr4 (cfg_rw_train_channel_4_1_cfg__lr4),
    .cfg_rw_train_channel_6_5_cfg__lr5 (cfg_rw_train_channel_6_5_cfg__lr5),
    .cfg_rw_train_channel_6_5_cfg__lr6 (cfg_rw_train_channel_6_5_cfg__lr6),
    .cfg_rw_phase_set_lr1_cfg__lr1 (cfg_rw_phase_set_lr1_cfg__lr1),
    .cfg_rw_phase_set_lr2_cfg__lr2 (cfg_rw_phase_set_lr2_cfg__lr2),
    .cfg_rw_phase_set_lr3_cfg__lr3 (cfg_rw_phase_set_lr3_cfg__lr3),
    .cfg_rw_phase_set_lr4_cfg__lr4 (cfg_rw_phase_set_lr4_cfg__lr4),
    .cfg_rw_phase_set_lr5_cfg__lr5 (cfg_rw_phase_set_lr5_cfg__lr5),
    .cfg_rw_phase_set_lr6_cfg__lr6 (cfg_rw_phase_set_lr6_cfg__lr6),
    .cfg_rw_control_cfg__data_gating_en (cfg_rw_control_cfg__data_gating_en),
    .cfg_rw_control_cfg__re_init_en (cfg_rw_control_cfg__re_init_en),
    .cfg_rw_prbs_cfg__prbs_cnt (cfg_rw_prbs_cfg__prbs_cnt),
    .cfg_rw_prbs_cfg__prbs_mode (cfg_rw_prbs_cfg__prbs_mode),
    .cfg_rw_prbs_cfg__prbs_on (cfg_rw_prbs_cfg__prbs_on),
    .cfg_ro_phase_get_lr1_status__lr1 (cfg_ro_phase_get_lr1_status__lr1),
    .cfg_ro_phase_get_lr2_status__lr2 (cfg_ro_phase_get_lr2_status__lr2),
    .cfg_ro_phase_get_lr3_status__lr3 (cfg_ro_phase_get_lr3_status__lr3),
    .cfg_ro_phase_get_lr4_status__lr4 (cfg_ro_phase_get_lr4_status__lr4),
    .cfg_ro_phase_get_lr5_status__lr5 (cfg_ro_phase_get_lr5_status__lr5),
    .cfg_ro_phase_get_lr6_status__lr6 (cfg_ro_phase_get_lr6_status__lr6),
    .cfg_ro_lock_16_1_status__ch_16_1 (cfg_ro_lock_16_1_status__ch_16_1),
    .cfg_ro_lock_24_17_status_status__lock (cfg_ro_lock_24_17_status_status__lock),
    .cfg_ro_prbs_error_4_1_status__lr_4_1 (cfg_ro_prbs_error_4_1_status__lr_4_1),
    .cfg_ro_prbs_error_6_5_status__lr_6_5 (cfg_ro_prbs_error_6_5_status__lr_6_5),
    .cfg_ro_prbs_valid_24_17_status__ch_24_17 (cfg_ro_prbs_valid_24_17_status__ch_24_17),
    .cfg_ro_prbs_valid_16_1_status__ch_16_1 (cfg_ro_prbs_valid_16_1_status__ch_16_1),
    .slow_control_endpoint_address_i            (sc_lec_data_aggregator_endpoint_address),
    .slow_control_endpoint_bcast_address_i      (sc_lec_data_aggregator_endpoint_bcast_address),
    .slow_control_endpoint_bcast_enable_i       (sc_lec_data_aggregator_endpoint_bcast_enable),
    .slow_control_endpoint_bcast_address_mask_i (sc_lec_data_aggregator_endpoint_bcast_address_mask),
    .slow_control_clk_i                         (sc_lec_data_aggregator_clk),
    .slow_control_rst_i                         (sc_lec_data_aggregator_rst),
    .slow_control_wr_i                          (sc_lec_data_aggregator_wr),
    .slow_control_rd_o                          (sc_lec_data_aggregator_rd)
  );
