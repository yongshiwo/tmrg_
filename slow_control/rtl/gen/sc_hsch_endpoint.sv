
//This is a generated file
module sc_hsch_endpoint (

  output logic cfg_rw_uplink_cfg__scrambler_bypass,
  output logic cfg_rw_uplink_cfg__scrambler_rst,
  output logic cfg_rw_uplink_cfg__fec_bypass,
  output logic cfg_rw_uplink_cfg__interleaver_bypass,
  output logic [3:0] cfg_rw_uplink_cfg__test_pattern,
  output logic cfg_rw_uplink_cfg__data_rate,
  output logic cfg_rw_uplink_cfg__enable,
  output logic [15:0] cfg_rw_uplink_ctp_high_cfg__constant_test_pattern,
  output logic [15:0] cfg_rw_uplink_ctp_low_cfg__constant_test_pattern,
  output logic cfg_rw_gwt_psi_cfg_part1__en,
  output logic cfg_rw_gwt_psi_cfg_part1__rst,
  output logic [1:0] cfg_rw_gwt_psi_cfg_part1__cfg_dll_su,
  output logic cfg_rw_gwt_psi_cfg_part1__en_dll_su,
  output logic cfg_rw_gwt_psi_cfg_part1__rst_pll_ref,
  output logic cfg_rw_gwt_psi_cfg_part1__rst_dll,
  output logic [2:0] cfg_rw_gwt_psi_cfg_part1__cfg_dll,
  output logic cfg_rw_gwt_psi_cfg_part1__rst_bgr,
  output logic [1:0] cfg_rw_gwt_psi_cfg_part1__cfg_ldo,
  output logic [2:0] cfg_rw_gwt_psi_cfg_part1__cfg_pll_hi,
  output logic [15:0] cfg_rw_gwt_psi_cfg_part2__cfg_pll_lo,
  output logic [7:0] cfg_rw_gwt_psi_cfg_part3__cfg_bgr,
  input  logic cfg_ro_gwt_psi_status__lock_pll,
  input  logic cfg_ro_gwt_psi_status__lock_dll,
  input  logic [5:0] cfg_ro_gwt_psi_status__monitor,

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
    .cfg_rw_uplink_cfg__data_rate (cfg_rw_uplink_cfg__data_rate),
    .cfg_rw_uplink_cfg__enable (cfg_rw_uplink_cfg__enable),
    .cfg_rw_uplink_ctp_high_cfg__constant_test_pattern (cfg_rw_uplink_ctp_high_cfg__constant_test_pattern),
    .cfg_rw_uplink_ctp_low_cfg__constant_test_pattern (cfg_rw_uplink_ctp_low_cfg__constant_test_pattern),
    .cfg_rw_gwt_psi_cfg_part1__en (cfg_rw_gwt_psi_cfg_part1__en),
    .cfg_rw_gwt_psi_cfg_part1__rst (cfg_rw_gwt_psi_cfg_part1__rst),
    .cfg_rw_gwt_psi_cfg_part1__cfg_dll_su (cfg_rw_gwt_psi_cfg_part1__cfg_dll_su),
    .cfg_rw_gwt_psi_cfg_part1__en_dll_su (cfg_rw_gwt_psi_cfg_part1__en_dll_su),
    .cfg_rw_gwt_psi_cfg_part1__rst_pll_ref (cfg_rw_gwt_psi_cfg_part1__rst_pll_ref),
    .cfg_rw_gwt_psi_cfg_part1__rst_dll (cfg_rw_gwt_psi_cfg_part1__rst_dll),
    .cfg_rw_gwt_psi_cfg_part1__cfg_dll (cfg_rw_gwt_psi_cfg_part1__cfg_dll),
    .cfg_rw_gwt_psi_cfg_part1__rst_bgr (cfg_rw_gwt_psi_cfg_part1__rst_bgr),
    .cfg_rw_gwt_psi_cfg_part1__cfg_ldo (cfg_rw_gwt_psi_cfg_part1__cfg_ldo),
    .cfg_rw_gwt_psi_cfg_part1__cfg_pll_hi (cfg_rw_gwt_psi_cfg_part1__cfg_pll_hi),
    .cfg_rw_gwt_psi_cfg_part2__cfg_pll_lo (cfg_rw_gwt_psi_cfg_part2__cfg_pll_lo),
    .cfg_rw_gwt_psi_cfg_part3__cfg_bgr (cfg_rw_gwt_psi_cfg_part3__cfg_bgr),
    .cfg_ro_gwt_psi_status__lock_pll (cfg_ro_gwt_psi_status__lock_pll),
    .cfg_ro_gwt_psi_status__lock_dll (cfg_ro_gwt_psi_status__lock_dll),
    .cfg_ro_gwt_psi_status__monitor (cfg_ro_gwt_psi_status__monitor),
    .clk    (slow_control_clk),
    .rst    (slow_control_rst),
    .wen_i  (rf_wen_i),
    .adr_i  (rf_adr_i),
    .dat_i  (rf_dat_i),
    .dat_o  (rf_dat_o)
  );


endmodule
