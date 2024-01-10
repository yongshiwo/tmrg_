
//This is a generated file
module sc_lec_data_aggregator_endpoint (

  output logic [15:0] cfg_rw_enable_channel_16_1_cfg__ch_16_1,
  output logic [7:0] cfg_rw_enable_channel_24_17_cfg__ch_24_17,
  output logic [11:0] cfg_rw_track_mode_cfg__lr_all,
  output logic [3:0] cfg_rw_train_channel_4_1_cfg__lr1,
  output logic [3:0] cfg_rw_train_channel_4_1_cfg__lr2,
  output logic [3:0] cfg_rw_train_channel_4_1_cfg__lr3,
  output logic [3:0] cfg_rw_train_channel_4_1_cfg__lr4,
  output logic [3:0] cfg_rw_train_channel_6_5_cfg__lr5,
  output logic [3:0] cfg_rw_train_channel_6_5_cfg__lr6,
  output logic [15:0] cfg_rw_phase_set_lr1_cfg__lr1,
  output logic [15:0] cfg_rw_phase_set_lr2_cfg__lr2,
  output logic [15:0] cfg_rw_phase_set_lr3_cfg__lr3,
  output logic [15:0] cfg_rw_phase_set_lr4_cfg__lr4,
  output logic [15:0] cfg_rw_phase_set_lr5_cfg__lr5,
  output logic [15:0] cfg_rw_phase_set_lr6_cfg__lr6,
  output logic cfg_rw_control_cfg__data_gating_en,
  output logic cfg_rw_control_cfg__re_init_en,
  output logic [3:0] cfg_rw_prbs_cfg__prbs_cnt,
  output logic [5:0] cfg_rw_prbs_cfg__prbs_mode,
  output logic [5:0] cfg_rw_prbs_cfg__prbs_on,
  input  logic [15:0] cfg_ro_phase_get_lr1_status__lr1,
  input  logic [15:0] cfg_ro_phase_get_lr2_status__lr2,
  input  logic [15:0] cfg_ro_phase_get_lr3_status__lr3,
  input  logic [15:0] cfg_ro_phase_get_lr4_status__lr4,
  input  logic [15:0] cfg_ro_phase_get_lr5_status__lr5,
  input  logic [15:0] cfg_ro_phase_get_lr6_status__lr6,
  input  logic [15:0] cfg_ro_lock_16_1_status__ch_16_1,
  input  logic [7:0] cfg_ro_lock_24_17_status_status__lock,
  input  logic [15:0] cfg_ro_prbs_error_4_1_status__lr_4_1,
  input  logic [7:0] cfg_ro_prbs_error_6_5_status__lr_6_5,
  input  logic [7:0] cfg_ro_prbs_valid_24_17_status__ch_24_17,
  input  logic [15:0] cfg_ro_prbs_valid_16_1_status__ch_16_1,

  input  logic [7:0] slow_control_endpoint_address_i,
  input  logic [7:0] slow_control_endpoint_bcast_address_i,
  input  logic [7:0] slow_control_endpoint_bcast_address_mask_i,
  input  logic       slow_control_endpoint_bcast_enable_i,  //If 0 then endpoint doesn't participate in broadcast
  input  logic       slow_control_clk_i,
  input  logic       slow_control_rst_i,
  input  logic       slow_control_wr_i,
  output logic       slow_control_rd_o
);


  ////////////////////////////////////////////////////////////////////////////
  // slow_control_serdes
  logic rf_wen_i;
  logic [7:0] rf_adr_i;
  logic [15:0] rf_dat_i;
  logic [15:0] rf_dat_o;

  slow_control_serdes serdes (
    .clk_i                      (slow_control_clk_i),
    .rst_i                      (slow_control_rst_i),
    .ep_address_i               (slow_control_endpoint_address_i),
    .ep_bcast_address_i         (slow_control_endpoint_bcast_address_i),
    .ep_bcast_address_mask_i    (slow_control_endpoint_bcast_address_mask_i),
    .ep_bcast_enable_i          (slow_control_endpoint_bcast_enable_i),
    .wr_i                       (slow_control_wr_i),
    .rd_o                       (slow_control_rd_o),
    .rf_wen_o                   (rf_wen_i),
    .rf_addr_o                  (rf_adr_i),
    .rf_wdata_o                 (rf_dat_i),
    .rf_rdata_i                 (rf_dat_o)
  );

  ////////////////////////////////////////////////////////////////////////////
  // register file
  sc_lec_data_aggregator_regs register_file (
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
    .clk_i (slow_control_clk_i),
    .rst_i (slow_control_rst_i),
    .wen_i (rf_wen_i),
    .adr_i (rf_adr_i),
    .dat_i (rf_dat_i),
    .dat_o (rf_dat_o)
  );


endmodule
