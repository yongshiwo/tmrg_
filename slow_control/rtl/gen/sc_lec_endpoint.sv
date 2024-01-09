
//This is a generated file
module sc_lec_endpoint (

  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink0,
  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink1,
  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink2,
  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink3,
  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink4,
  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink5,
  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink6,
  output logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink7,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink0,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink1,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink2,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink3,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink4,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink5,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink6,
  output logic [2:0] cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink7,
  output logic cfg_rw_data_router_cfg__mux_80Mbs_2bit,
  output logic [1:0] cfg_rw_data_router_cfg__mux_40Mbs_1bit,
  output logic [1:0] cfg_rw_data_router_cfg__sbb_data_rate,
  output logic cfg_rw_data_router_cfg__uplink_mode_10G,
  output logic cfg_rw_timeout_wdg_cfg__watchdog_en,
  output logic cfg_rw_timeout_wdg_cfg__timeout_en,
  output logic [4:0] cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_gwt,
  output logic [8:0] cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg,
  output logic [7:0] cfg_rw_pum_cfg__cnt_rst_serializer_cfg,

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
  sc_lec_regs register_file (
    .cfg_rw_data_router_10G_mode_mux_cfg__uplink0 (cfg_rw_data_router_10G_mode_mux_cfg__uplink0),
    .cfg_rw_data_router_10G_mode_mux_cfg__uplink1 (cfg_rw_data_router_10G_mode_mux_cfg__uplink1),
    .cfg_rw_data_router_10G_mode_mux_cfg__uplink2 (cfg_rw_data_router_10G_mode_mux_cfg__uplink2),
    .cfg_rw_data_router_10G_mode_mux_cfg__uplink3 (cfg_rw_data_router_10G_mode_mux_cfg__uplink3),
    .cfg_rw_data_router_10G_mode_mux_cfg__uplink4 (cfg_rw_data_router_10G_mode_mux_cfg__uplink4),
    .cfg_rw_data_router_10G_mode_mux_cfg__uplink5 (cfg_rw_data_router_10G_mode_mux_cfg__uplink5),
    .cfg_rw_data_router_10G_mode_mux_cfg__uplink6 (cfg_rw_data_router_10G_mode_mux_cfg__uplink6),
    .cfg_rw_data_router_10G_mode_mux_cfg__uplink7 (cfg_rw_data_router_10G_mode_mux_cfg__uplink7),
    .cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink0 (cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink0),
    .cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink1 (cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink1),
    .cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink2 (cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink2),
    .cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink3 (cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink3),
    .cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink4 (cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink4),
    .cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink5 (cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink5),
    .cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink6 (cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink6),
    .cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink7 (cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink7),
    .cfg_rw_data_router_cfg__mux_80Mbs_2bit (cfg_rw_data_router_cfg__mux_80Mbs_2bit),
    .cfg_rw_data_router_cfg__mux_40Mbs_1bit (cfg_rw_data_router_cfg__mux_40Mbs_1bit),
    .cfg_rw_data_router_cfg__sbb_data_rate (cfg_rw_data_router_cfg__sbb_data_rate),
    .cfg_rw_data_router_cfg__uplink_mode_10G (cfg_rw_data_router_cfg__uplink_mode_10G),
    .cfg_rw_timeout_wdg_cfg__watchdog_en (cfg_rw_timeout_wdg_cfg__watchdog_en),
    .cfg_rw_timeout_wdg_cfg__timeout_en (cfg_rw_timeout_wdg_cfg__timeout_en),
    .cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_gwt (cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_gwt),
    .cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg (cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg),
    .cfg_rw_pum_cfg__cnt_rst_serializer_cfg (cfg_rw_pum_cfg__cnt_rst_serializer_cfg),
    .clk_i (slow_control_clk_i),
    .rst_i (slow_control_rst_i),
    .wen_i (rf_wen_i),
    .adr_i (rf_adr_i),
    .dat_i (rf_dat_i),
    .dat_o (rf_dat_o)
  );


endmodule
