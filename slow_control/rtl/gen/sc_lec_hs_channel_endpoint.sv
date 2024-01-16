
//This is a generated file
module sc_lec_hs_channel_endpoint (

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
  output logic [7:0] cfg_rw_gwt_psi_fsm_part1__cnt_rst_bgr_cfg,
  output logic [7:0] cfg_rw_gwt_psi_fsm_part1__cnt_rst_start_pll_cfg,
  output logic [7:0] cfg_rw_gwt_psi_fsm_part2__cnt_rst_wait_pll_cfg,
  output logic [7:0] cfg_rw_gwt_psi_fsm_part2__cnt_rst_wait_dll_cfg,
  output logic cfg_rw_prbs_cfg__rst,
  output logic cfg_rw_prbs_cfg__prbs_on,
  output logic [5:0] cfg_rw_prbs_cfg__channel_mux,
  input  logic [15:0] cfg_ro_prbs_error_counter__cnt_16bit,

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
  sc_lec_hs_channel_regs register_file (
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
    .cfg_rw_gwt_psi_fsm_part1__cnt_rst_bgr_cfg (cfg_rw_gwt_psi_fsm_part1__cnt_rst_bgr_cfg),
    .cfg_rw_gwt_psi_fsm_part1__cnt_rst_start_pll_cfg (cfg_rw_gwt_psi_fsm_part1__cnt_rst_start_pll_cfg),
    .cfg_rw_gwt_psi_fsm_part2__cnt_rst_wait_pll_cfg (cfg_rw_gwt_psi_fsm_part2__cnt_rst_wait_pll_cfg),
    .cfg_rw_gwt_psi_fsm_part2__cnt_rst_wait_dll_cfg (cfg_rw_gwt_psi_fsm_part2__cnt_rst_wait_dll_cfg),
    .cfg_rw_prbs_cfg__rst (cfg_rw_prbs_cfg__rst),
    .cfg_rw_prbs_cfg__prbs_on (cfg_rw_prbs_cfg__prbs_on),
    .cfg_rw_prbs_cfg__channel_mux (cfg_rw_prbs_cfg__channel_mux),
    .cfg_ro_prbs_error_counter__cnt_16bit (cfg_ro_prbs_error_counter__cnt_16bit),
    .clk_i (slow_control_clk_i),
    .rst_i (slow_control_rst_i),
    .wen_i (rf_wen_i),
    .adr_i (rf_adr_i),
    .dat_i (rf_dat_i),
    .dat_o (rf_dat_o)
  );


endmodule
