
//This is a generated file

  logic [7:0] sc_lec_hs_channel_endpoint_address;
  logic [7:0] sc_lec_hs_channel_endpoint_bcast_address;
  logic       sc_lec_hs_channel_endpoint_bcast_enable;
  logic [7:0] sc_lec_hs_channel_endpoint_bcast_address_mask;
  logic       sc_lec_hs_channel_clk;
  logic       sc_lec_hs_channel_rst;
  logic       sc_lec_hs_channel_wr;
  logic       sc_lec_hs_channel_rd;
  logic cfg_rw_uplink_cfg__scrambler_bypass;
  logic cfg_rw_uplink_cfg__scrambler_rst;
  logic cfg_rw_uplink_cfg__fec_bypass;
  logic cfg_rw_uplink_cfg__interleaver_bypass;
  logic [3:0] cfg_rw_uplink_cfg__test_pattern;
  logic cfg_rw_uplink_cfg__data_rate;
  logic cfg_rw_uplink_cfg__enable;
  logic [15:0] cfg_rw_uplink_ctp_high_cfg__constant_test_pattern;
  logic [15:0] cfg_rw_uplink_ctp_low_cfg__constant_test_pattern;
  logic cfg_rw_gwt_psi_cfg_part1__en;
  logic cfg_rw_gwt_psi_cfg_part1__rst;
  logic [1:0] cfg_rw_gwt_psi_cfg_part1__cfg_dll_su;
  logic cfg_rw_gwt_psi_cfg_part1__en_dll_su;
  logic cfg_rw_gwt_psi_cfg_part1__rst_pll_ref;
  logic cfg_rw_gwt_psi_cfg_part1__rst_dll;
  logic [2:0] cfg_rw_gwt_psi_cfg_part1__cfg_dll;
  logic cfg_rw_gwt_psi_cfg_part1__rst_bgr;
  logic [1:0] cfg_rw_gwt_psi_cfg_part1__cfg_ldo;
  logic [2:0] cfg_rw_gwt_psi_cfg_part1__cfg_pll_hi;
  logic [15:0] cfg_rw_gwt_psi_cfg_part2__cfg_pll_lo;
  logic [7:0] cfg_rw_gwt_psi_cfg_part3__cfg_bgr;
  logic cfg_ro_gwt_psi_status__lock_pll;
  logic cfg_ro_gwt_psi_status__lock_dll;
  logic [5:0] cfg_ro_gwt_psi_status__monitor;
  logic [7:0] cfg_rw_gwt_psi_fsm_part1__cnt_rst_bgr_cfg;
  logic [7:0] cfg_rw_gwt_psi_fsm_part1__cnt_rst_start_pll_cfg;
  logic [7:0] cfg_rw_gwt_psi_fsm_part2__cnt_rst_wait_pll_cfg;
  logic [7:0] cfg_rw_gwt_psi_fsm_part2__cnt_rst_wait_dll_cfg;
  logic cfg_rw_prbs_cfg__rst;
  logic cfg_rw_prbs_cfg__prbs_on;
  logic [5:0] cfg_rw_prbs_cfg__channel_mux;
  logic [15:0] cfg_ro_prbs_error_counter__cnt_16bit;

  sc_lec_hs_channel_endpoint sc_lec_hs_channel_endpoint (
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
    .slow_control_endpoint_address_i            (sc_lec_hs_channel_endpoint_address),
    .slow_control_endpoint_bcast_address_i      (sc_lec_hs_channel_endpoint_bcast_address),
    .slow_control_endpoint_bcast_enable_i       (sc_lec_hs_channel_endpoint_bcast_enable),
    .slow_control_endpoint_bcast_address_mask_i (sc_lec_hs_channel_endpoint_bcast_address_mask),
    .slow_control_clk_i                         (sc_lec_hs_channel_clk),
    .slow_control_rst_i                         (sc_lec_hs_channel_rst),
    .slow_control_wr_i                          (sc_lec_hs_channel_wr),
    .slow_control_rd_o                          (sc_lec_hs_channel_rd)
  );
