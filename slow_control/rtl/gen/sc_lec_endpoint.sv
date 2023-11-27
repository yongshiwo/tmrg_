
//This is a generated file
module sc_lec_endpoint (

  output logic [2:0] cfg_rw_data_router_4_0_cfg__mux0,
  output logic [2:0] cfg_rw_data_router_4_0_cfg__mux1,
  output logic [2:0] cfg_rw_data_router_4_0_cfg__mux2,
  output logic [2:0] cfg_rw_data_router_4_0_cfg__mux3,
  output logic [2:0] cfg_rw_data_router_4_0_cfg__mux4,
  output logic [2:0] cfg_rw_data_router_5_cfg__mux5,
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
    .clk_i            (slow_control_clk),
    .rst_i            (slow_control_rst),
    .address_i        (slow_control_address),
    .bcast_address_i  (slow_control_bcast_address),
    .bcast_enable_i   (slow_control_bcast_enable),
    .wr_i             (slow_control_wr),
    .rd_o             (slow_control_rd),
    .rf_wen_o         (rf_wen_i),
    .rf_addr_o        (rf_adr_i),
    .rf_wdata_o       (rf_dat_i),
    .rf_rdata_i       (rf_dat_o)
  );

  ////////////////////////////////////////////////////////////////////////////
  // register file
  sc_lec_regs register_file (
    .cfg_rw_data_router_4_0_cfg__mux0 (cfg_rw_data_router_4_0_cfg__mux0),
    .cfg_rw_data_router_4_0_cfg__mux1 (cfg_rw_data_router_4_0_cfg__mux1),
    .cfg_rw_data_router_4_0_cfg__mux2 (cfg_rw_data_router_4_0_cfg__mux2),
    .cfg_rw_data_router_4_0_cfg__mux3 (cfg_rw_data_router_4_0_cfg__mux3),
    .cfg_rw_data_router_4_0_cfg__mux4 (cfg_rw_data_router_4_0_cfg__mux4),
    .cfg_rw_data_router_5_cfg__mux5 (cfg_rw_data_router_5_cfg__mux5),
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
