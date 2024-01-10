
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
  logic cfg_rw_timeout_wdg_cfg__watchdog_en;
  logic cfg_rw_timeout_wdg_cfg__timeout_en;
  logic [4:0] cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_gwt;
  logic [8:0] cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg;
  logic [7:0] cfg_rw_pum_cfg__cnt_rst_serializer_cfg;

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
    .cfg_rw_timeout_wdg_cfg__watchdog_en (cfg_rw_timeout_wdg_cfg__watchdog_en),
    .cfg_rw_timeout_wdg_cfg__timeout_en (cfg_rw_timeout_wdg_cfg__timeout_en),
    .cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_gwt (cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_gwt),
    .cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg (cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg),
    .cfg_rw_pum_cfg__cnt_rst_serializer_cfg (cfg_rw_pum_cfg__cnt_rst_serializer_cfg),
    .slow_control_endpoint_address_i            (sc_lec_endpoint_address),
    .slow_control_endpoint_bcast_address_i      (sc_lec_endpoint_bcast_address),
    .slow_control_endpoint_bcast_enable_i       (sc_lec_endpoint_bcast_enable),
    .slow_control_endpoint_bcast_address_mask_i (sc_lec_endpoint_bcast_address_mask),
    .slow_control_clk_i                         (sc_lec_clk),
    .slow_control_rst_i                         (sc_lec_rst),
    .slow_control_wr_i                          (sc_lec_wr),
    .slow_control_rd_o                          (sc_lec_rd)
  );
