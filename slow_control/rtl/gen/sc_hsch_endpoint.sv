
//This is a generated file
module sc_hsch_endpoint (

  output logic cfg_rw_uplink_cfg__scrambler_bypass,
  output logic cfg_rw_uplink_cfg__scrambler_rst,
  output logic cfg_rw_uplink_cfg__fec_bypass,
  output logic cfg_rw_uplink_cfg__interleaver_bypass,
  output logic [3:0] cfg_rw_uplink_cfg__test_pattern,
  output logic [15:0] cfg_rw_uplink_ctp_high_cfg__constant_test_pattern,
  output logic [15:0] cfg_rw_uplink_ctp_low_cfg__constant_test_pattern,
  output logic cfg_rw_gwt_psi_cfg__enable,
  output logic [5:0] cfg_rw_gwt_psi_cfg__dll_lock_threshold,
  output logic [1:0] cfg_rw_gwt_psi_cfg__dll_confirm_count_select,
  output logic cfg_rw_gwt_psi_cfg__startup_enable,
  input  logic cfg_ro_gwt_psi_status__lock,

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
  sc_hsch_regs register_file (
    .cfg_rw_uplink_cfg__scrambler_bypass (cfg_rw_uplink_cfg__scrambler_bypass),
    .cfg_rw_uplink_cfg__scrambler_rst (cfg_rw_uplink_cfg__scrambler_rst),
    .cfg_rw_uplink_cfg__fec_bypass (cfg_rw_uplink_cfg__fec_bypass),
    .cfg_rw_uplink_cfg__interleaver_bypass (cfg_rw_uplink_cfg__interleaver_bypass),
    .cfg_rw_uplink_cfg__test_pattern (cfg_rw_uplink_cfg__test_pattern),
    .cfg_rw_uplink_ctp_high_cfg__constant_test_pattern (cfg_rw_uplink_ctp_high_cfg__constant_test_pattern),
    .cfg_rw_uplink_ctp_low_cfg__constant_test_pattern (cfg_rw_uplink_ctp_low_cfg__constant_test_pattern),
    .cfg_rw_gwt_psi_cfg__enable (cfg_rw_gwt_psi_cfg__enable),
    .cfg_rw_gwt_psi_cfg__dll_lock_threshold (cfg_rw_gwt_psi_cfg__dll_lock_threshold),
    .cfg_rw_gwt_psi_cfg__dll_confirm_count_select (cfg_rw_gwt_psi_cfg__dll_confirm_count_select),
    .cfg_rw_gwt_psi_cfg__startup_enable (cfg_rw_gwt_psi_cfg__startup_enable),
    .cfg_ro_gwt_psi_status__lock (cfg_ro_gwt_psi_status__lock),
    .clk    (slow_control_clk),
    .rst    (slow_control_rst),
    .wen_i  (rf_wen_i),
    .adr_i  (rf_adr_i),
    .dat_i  (rf_dat_i),
    .dat_o  (rf_dat_o)
  );


endmodule
