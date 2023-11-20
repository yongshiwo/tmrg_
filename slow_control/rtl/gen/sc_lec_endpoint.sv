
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
  output logic [1:0] cfg_rw_data_router_cfg__onchip_speed,
  output logic [8:0] cfg_rw_data_router_cfg__uplink_mode_10G,
  output logic cfg_rw_timeout_wdg_cfg__watchdog_en,
  output logic cfg_rw_timeout_wdg_cfg__timeout_en,
  output logic [4:0] cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_gwt,
  output logic [8:0] cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg,

  input  logic [8:0] slow_control_address, //{rsu(4b), top_bottom(1b), tile(3b), endpoint_id(1b)}
  input  logic [8:0] slow_control_bcast_address,
  input  logic slow_control_bcast_enable,  //If 0 then endpoint doesn't participate in broadcast
  input  logic slow_control_clk,
  input  logic slow_control_rst,
  input  logic slow_control_wr,
  output logic slow_control_rd
);


  ////////////////////////////////////////////////////////////////////////////
  // slow_control_serdes
  logic rf_wen_i;
  logic [6:0] rf_adr_i;
  logic [15:0] rf_dat_i;
  logic [15:0] rf_dat_o;

  slow_control_serdes #(
    .ADDR_W (7),
    .DATA_W (16)
  ) serdes (
    .clk            (slow_control_clk),
    .rst            (slow_control_rst),
    .address        (slow_control_address),
    .bcast_address  (slow_control_bcast_address),
    .bcast_enable   (slow_control_bcast_enable),
    .wr             (slow_control_wr),
    .rd             (slow_control_rd),
    .rf_wen         (rf_wen_i),
    .rf_addr        (rf_adr_i),
    .rf_wdata       (rf_dat_i),
    .rf_rdata       (rf_dat_o)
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
    .cfg_rw_data_router_cfg__onchip_speed (cfg_rw_data_router_cfg__onchip_speed),
    .cfg_rw_data_router_cfg__uplink_mode_10G (cfg_rw_data_router_cfg__uplink_mode_10G),
    .cfg_rw_timeout_wdg_cfg__watchdog_en (cfg_rw_timeout_wdg_cfg__watchdog_en),
    .cfg_rw_timeout_wdg_cfg__timeout_en (cfg_rw_timeout_wdg_cfg__timeout_en),
    .cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_gwt (cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_gwt),
    .cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg (cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg),
    .clk    (slow_control_clk),
    .rst    (slow_control_rst),
    .wen_i  (rf_wen_i),
    .adr_i  (rf_adr_i),
    .dat_i  (rf_dat_i),
    .dat_o  (rf_dat_o)
  );


endmodule
