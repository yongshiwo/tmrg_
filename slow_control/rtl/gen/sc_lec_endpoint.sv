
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
  output logic [3:0] cfg_rw_prbs_cfg__prbs_cnt,
  output logic [15:0] cfg_rw_prbs_144_129_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_128_113_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_112_97_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_96_81_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_80_65_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_64_49_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_48_33_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_32_17_cfg__prbs_on,
  output logic [15:0] cfg_rw_prbs_16_1_cfg__prbs_on,
  input  logic [15:0] cfg_ro_prbs_error_144_129_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_128_113_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_112_97_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_96_81_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_80_65_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_64_49_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_48_33_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_32_17_status__ch16,
  input  logic [15:0] cfg_ro_prbs_error_16_1_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_144_129_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_128_113_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_112_97_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_96_81_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_80_65_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_64_49_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_48_33_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_32_17_status__ch16,
  input  logic [15:0] cfg_ro_prbs_valid_16_1_status__ch16,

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
    .cfg_rw_prbs_cfg__prbs_cnt (cfg_rw_prbs_cfg__prbs_cnt),
    .cfg_rw_prbs_144_129_cfg__prbs_on (cfg_rw_prbs_144_129_cfg__prbs_on),
    .cfg_rw_prbs_128_113_cfg__prbs_on (cfg_rw_prbs_128_113_cfg__prbs_on),
    .cfg_rw_prbs_112_97_cfg__prbs_on (cfg_rw_prbs_112_97_cfg__prbs_on),
    .cfg_rw_prbs_96_81_cfg__prbs_on (cfg_rw_prbs_96_81_cfg__prbs_on),
    .cfg_rw_prbs_80_65_cfg__prbs_on (cfg_rw_prbs_80_65_cfg__prbs_on),
    .cfg_rw_prbs_64_49_cfg__prbs_on (cfg_rw_prbs_64_49_cfg__prbs_on),
    .cfg_rw_prbs_48_33_cfg__prbs_on (cfg_rw_prbs_48_33_cfg__prbs_on),
    .cfg_rw_prbs_32_17_cfg__prbs_on (cfg_rw_prbs_32_17_cfg__prbs_on),
    .cfg_rw_prbs_16_1_cfg__prbs_on (cfg_rw_prbs_16_1_cfg__prbs_on),
    .cfg_ro_prbs_error_144_129_status__ch16 (cfg_ro_prbs_error_144_129_status__ch16),
    .cfg_ro_prbs_error_128_113_status__ch16 (cfg_ro_prbs_error_128_113_status__ch16),
    .cfg_ro_prbs_error_112_97_status__ch16 (cfg_ro_prbs_error_112_97_status__ch16),
    .cfg_ro_prbs_error_96_81_status__ch16 (cfg_ro_prbs_error_96_81_status__ch16),
    .cfg_ro_prbs_error_80_65_status__ch16 (cfg_ro_prbs_error_80_65_status__ch16),
    .cfg_ro_prbs_error_64_49_status__ch16 (cfg_ro_prbs_error_64_49_status__ch16),
    .cfg_ro_prbs_error_48_33_status__ch16 (cfg_ro_prbs_error_48_33_status__ch16),
    .cfg_ro_prbs_error_32_17_status__ch16 (cfg_ro_prbs_error_32_17_status__ch16),
    .cfg_ro_prbs_error_16_1_status__ch16 (cfg_ro_prbs_error_16_1_status__ch16),
    .cfg_ro_prbs_valid_144_129_status__ch16 (cfg_ro_prbs_valid_144_129_status__ch16),
    .cfg_ro_prbs_valid_128_113_status__ch16 (cfg_ro_prbs_valid_128_113_status__ch16),
    .cfg_ro_prbs_valid_112_97_status__ch16 (cfg_ro_prbs_valid_112_97_status__ch16),
    .cfg_ro_prbs_valid_96_81_status__ch16 (cfg_ro_prbs_valid_96_81_status__ch16),
    .cfg_ro_prbs_valid_80_65_status__ch16 (cfg_ro_prbs_valid_80_65_status__ch16),
    .cfg_ro_prbs_valid_64_49_status__ch16 (cfg_ro_prbs_valid_64_49_status__ch16),
    .cfg_ro_prbs_valid_48_33_status__ch16 (cfg_ro_prbs_valid_48_33_status__ch16),
    .cfg_ro_prbs_valid_32_17_status__ch16 (cfg_ro_prbs_valid_32_17_status__ch16),
    .cfg_ro_prbs_valid_16_1_status__ch16 (cfg_ro_prbs_valid_16_1_status__ch16),
    .clk_i (slow_control_clk_i),
    .rst_i (slow_control_rst_i),
    .wen_i (rf_wen_i),
    .adr_i (rf_adr_i),
    .dat_i (rf_dat_i),
    .dat_o (rf_dat_o)
  );


endmodule
