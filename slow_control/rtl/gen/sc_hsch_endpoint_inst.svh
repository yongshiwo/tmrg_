
//This is a generated file

  logic [8:0] sc_hsch_address;
  logic [8:0] sc_hsch_bcast_address;
  logic sc_hsch_bcast_enable;
  logic sc_hsch_clk;
  logic sc_hsch_rst;
  logic sc_hsch_wr;
  logic sc_hsch_rd;
  logic cfg_rw_uplink_cfg__scrambler_bypass;
  logic cfg_rw_uplink_cfg__scrambler_rst;
  logic cfg_rw_uplink_cfg__fec_bypass;
  logic cfg_rw_uplink_cfg__interleaver_bypass;
  logic [3:0] cfg_rw_uplink_cfg__test_pattern;
  logic [15:0] cfg_rw_uplink_ctp_high_cfg__constant_test_pattern;
  logic [15:0] cfg_rw_uplink_ctp_low_cfg__constant_test_pattern;
  logic cfg_rw_gwt_psi_cfg__enable;
  logic [5:0] cfg_rw_gwt_psi_cfg__dll_lock_threshold;
  logic [1:0] cfg_rw_gwt_psi_cfg__dll_confirm_count_select;
  logic cfg_rw_gwt_psi_cfg__startup_enable;
  logic cfg_ro_gwt_psi_status__lock;

  sc_hsch_endpoint sc_hsch_endpoint (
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
    .slow_control_address       (sc_hsch_address),
    .slow_control_bcast_address (sc_hsch_bcast_address),
    .slow_control_bcast_enable  (sc_hsch_bcast_enable),
    .slow_control_clk           (sc_hsch_clk),
    .slow_control_rst           (sc_hsch_rst),
    .slow_control_wr            (sc_hsch_wr),
    .slow_control_rd            (sc_hsch_rd)
  );
