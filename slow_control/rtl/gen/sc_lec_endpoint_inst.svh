
//This is a generated file

  logic [7:0] sc_lec_endpoint_address;
  logic [7:0] sc_lec_endpoint_bcast_address;
  logic       sc_lec_endpoint_bcast_enable;
  logic [7:0] sc_lec_endpoint_bcast_address_mask;
  logic       sc_lec_clk;
  logic       sc_lec_rst;
  logic       sc_lec_wr;
  logic       sc_lec_rd;
  logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink0;
  logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink1;
  logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink2;
  logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink3;
  logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink4;
  logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink5;
  logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink6;
  logic [1:0] cfg_rw_data_router_10G_mode_mux_cfg__uplink7;
  logic [2:0] cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink0;
  logic [2:0] cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink1;
  logic [2:0] cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink2;
  logic [2:0] cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink3;
  logic [2:0] cfg_rw_data_router_5G_mode_mux_4_0_cfg__uplink4;
  logic [2:0] cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink5;
  logic [2:0] cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink6;
  logic [2:0] cfg_rw_data_router_5G_mode_mux_7_5_cfg__uplink7;
  logic cfg_rw_data_router_cfg__mux_80Mbs_2bit;
  logic [1:0] cfg_rw_data_router_cfg__mux_40Mbs_1bit;
  logic [1:0] cfg_rw_data_router_cfg__sbb_data_rate;
  logic cfg_rw_data_router_cfg__uplink_mode_10G;
  logic [3:0] cfg_rw_prbs_cfg__prbs_cnt;
  logic [15:0] cfg_rw_prbs_144_129_cfg__prbs_on;
  logic [15:0] cfg_rw_prbs_128_113_cfg__prbs_on;
  logic [15:0] cfg_rw_prbs_112_97_cfg__prbs_on;
  logic [15:0] cfg_rw_prbs_96_81_cfg__prbs_on;
  logic [15:0] cfg_rw_prbs_80_65_cfg__prbs_on;
  logic [15:0] cfg_rw_prbs_64_49_cfg__prbs_on;
  logic [15:0] cfg_rw_prbs_48_33_cfg__prbs_on;
  logic [15:0] cfg_rw_prbs_32_17_cfg__prbs_on;
  logic [15:0] cfg_rw_prbs_16_1_cfg__prbs_on;
  logic [15:0] cfg_ro_prbs_error_144_129_status__ch16;
  logic [15:0] cfg_ro_prbs_error_128_113_status__ch16;
  logic [15:0] cfg_ro_prbs_error_112_97_status__ch16;
  logic [15:0] cfg_ro_prbs_error_96_81_status__ch16;
  logic [15:0] cfg_ro_prbs_error_80_65_status__ch16;
  logic [15:0] cfg_ro_prbs_error_64_49_status__ch16;
  logic [15:0] cfg_ro_prbs_error_48_33_status__ch16;
  logic [15:0] cfg_ro_prbs_error_32_17_status__ch16;
  logic [15:0] cfg_ro_prbs_error_16_1_status__ch16;
  logic [15:0] cfg_ro_prbs_valid_144_129_status__ch16;
  logic [15:0] cfg_ro_prbs_valid_128_113_status__ch16;
  logic [15:0] cfg_ro_prbs_valid_112_97_status__ch16;
  logic [15:0] cfg_ro_prbs_valid_96_81_status__ch16;
  logic [15:0] cfg_ro_prbs_valid_80_65_status__ch16;
  logic [15:0] cfg_ro_prbs_valid_64_49_status__ch16;
  logic [15:0] cfg_ro_prbs_valid_48_33_status__ch16;
  logic [15:0] cfg_ro_prbs_valid_32_17_status__ch16;
  logic [15:0] cfg_ro_prbs_valid_16_1_status__ch16;

  sc_lec_endpoint sc_lec_endpoint (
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
    .slow_control_endpoint_address_i            (sc_lec_endpoint_address),
    .slow_control_endpoint_bcast_address_i      (sc_lec_endpoint_bcast_address),
    .slow_control_endpoint_bcast_enable_i       (sc_lec_endpoint_bcast_enable),
    .slow_control_endpoint_bcast_address_mask_i (sc_lec_endpoint_bcast_address_mask),
    .slow_control_clk_i                         (sc_lec_clk),
    .slow_control_rst_i                         (sc_lec_rst),
    .slow_control_wr_i                          (sc_lec_wr),
    .slow_control_rd_o                          (sc_lec_rd)
  );
