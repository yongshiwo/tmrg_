
//This is a generated file

  logic [8:0] sc_lec_address;
  logic [8:0] sc_lec_bcast_address;
  logic sc_lec_bcast_enable;
  logic sc_lec_clk;
  logic sc_lec_rst;
  logic sc_lec_wr;
  logic sc_lec_rd;
  logic [2:0] cfg_rw_data_router_4_0_cfg__mux0;
  logic [2:0] cfg_rw_data_router_4_0_cfg__mux1;
  logic [2:0] cfg_rw_data_router_4_0_cfg__mux2;
  logic [2:0] cfg_rw_data_router_4_0_cfg__mux3;
  logic [2:0] cfg_rw_data_router_4_0_cfg__mux4;
  logic [2:0] cfg_rw_data_router_5_cfg__mux5;
  logic cfg_rw_timeout_wdg_cfg__watchdog_en;
  logic cfg_rw_timeout_wdg_cfg__timeout_en;
  logic [4:0] cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_gwt;
  logic [7:0] cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg;
  logic cfg_rw_hsch1_cfg__uplink_scrambler_bypass;
  logic cfg_rw_hsch1_cfg__uplink_scrambler_rst;
  logic cfg_rw_hsch1_cfg__uplink_fec_bypass;
  logic cfg_rw_hsch1_cfg__uplink_interleaver_bypass;
  logic [3:0] cfg_rw_hsch1_cfg__uplink_test_pattern;
  logic [15:0] cfg_rw_hsch1_uplink_pattern_hi_cfg__constant_test_pattern;
  logic [15:0] cfg_rw_hsch1_uplink_pattern_lo_cfg__constant_test_pattern;
  logic cfg_rw_hsch1_gwt_cfg__gwt_psi_en;
  logic [5:0] cfg_rw_hsch1_gwt_cfg__dll_lock_threshold;
  logic [1:0] cfg_rw_hsch1_gwt_cfg__dll_confirm_count_select;
  logic cfg_rw_hsch1_gwt_cfg__gwt_startup_enable;
  logic cfg_ro_hsch1_gwt_lock_status__lock_gwt;
  logic cfg_rw_hsch2_cfg__uplink_scrambler_bypass;
  logic cfg_rw_hsch2_cfg__uplink_scrambler_rst;
  logic cfg_rw_hsch2_cfg__uplink_fec_bypass;
  logic cfg_rw_hsch2_cfg__uplink_interleaver_bypass;
  logic [3:0] cfg_rw_hsch2_cfg__uplink_test_pattern;
  logic [15:0] cfg_rw_hsch2_uplink_pattern_hi_cfg__constant_test_pattern;
  logic [15:0] cfg_rw_hsch2_uplink_pattern_lo_cfg__constant_test_pattern;
  logic cfg_rw_hsch2_gwt_cfg__gwt_psi_en;
  logic [5:0] cfg_rw_hsch2_gwt_cfg__dll_lock_threshold;
  logic [1:0] cfg_rw_hsch2_gwt_cfg__dll_confirm_count_select;
  logic cfg_rw_hsch2_gwt_cfg__gwt_startup_enable;
  logic cfg_ro_hsch2_gwt_lock_status__lock_gwt;
  logic cfg_rw_hsch3_cfg__uplink_scrambler_bypass;
  logic cfg_rw_hsch3_cfg__uplink_scrambler_rst;
  logic cfg_rw_hsch3_cfg__uplink_fec_bypass;
  logic cfg_rw_hsch3_cfg__uplink_interleaver_bypass;
  logic [3:0] cfg_rw_hsch3_cfg__uplink_test_pattern;
  logic [15:0] cfg_rw_hsch3_uplink_pattern_hi_cfg__constant_test_pattern;
  logic [15:0] cfg_rw_hsch3_uplink_pattern_lo_cfg__constant_test_pattern;
  logic cfg_rw_hsch3_gwt_cfg__gwt_psi_en;
  logic [5:0] cfg_rw_hsch3_gwt_cfg__dll_lock_threshold;
  logic [1:0] cfg_rw_hsch3_gwt_cfg__dll_confirm_count_select;
  logic cfg_rw_hsch3_gwt_cfg__gwt_startup_enable;
  logic cfg_ro_hsch3_gwt_lock_status__lock_gwt;
  logic cfg_rw_hsch4_cfg__uplink_scrambler_bypass;
  logic cfg_rw_hsch4_cfg__uplink_scrambler_rst;
  logic cfg_rw_hsch4_cfg__uplink_fec_bypass;
  logic cfg_rw_hsch4_cfg__uplink_interleaver_bypass;
  logic [3:0] cfg_rw_hsch4_cfg__uplink_test_pattern;
  logic [15:0] cfg_rw_hsch4_uplink_pattern_hi_cfg__constant_test_pattern;
  logic [15:0] cfg_rw_hsch4_uplink_pattern_lo_cfg__constant_test_pattern;
  logic cfg_rw_hsch4_gwt_cfg__gwt_psi_en;
  logic [5:0] cfg_rw_hsch4_gwt_cfg__dll_lock_threshold;
  logic [1:0] cfg_rw_hsch4_gwt_cfg__dll_confirm_count_select;
  logic cfg_rw_hsch4_gwt_cfg__gwt_startup_enable;
  logic cfg_ro_hsch4_gwt_lock_status__lock_gwt;
  logic cfg_rw_hsch5_cfg__uplink_scrambler_bypass;
  logic cfg_rw_hsch5_cfg__uplink_scrambler_rst;
  logic cfg_rw_hsch5_cfg__uplink_fec_bypass;
  logic cfg_rw_hsch5_cfg__uplink_interleaver_bypass;
  logic [3:0] cfg_rw_hsch5_cfg__uplink_test_pattern;
  logic [15:0] cfg_rw_hsch5_uplink_pattern_hi_cfg__constant_test_pattern;
  logic [15:0] cfg_rw_hsch5_uplink_pattern_lo_cfg__constant_test_pattern;
  logic cfg_rw_hsch5_gwt_cfg__gwt_psi_en;
  logic [5:0] cfg_rw_hsch5_gwt_cfg__dll_lock_threshold;
  logic [1:0] cfg_rw_hsch5_gwt_cfg__dll_confirm_count_select;
  logic cfg_rw_hsch5_gwt_cfg__gwt_startup_enable;
  logic cfg_ro_hsch5_gwt_lock_status__lock_gwt;
  logic cfg_rw_hsch6_cfg__uplink_scrambler_bypass;
  logic cfg_rw_hsch6_cfg__uplink_scrambler_rst;
  logic cfg_rw_hsch6_cfg__uplink_fec_bypass;
  logic cfg_rw_hsch6_cfg__uplink_interleaver_bypass;
  logic [3:0] cfg_rw_hsch6_cfg__uplink_test_pattern;
  logic [15:0] cfg_rw_hsch6_uplink_pattern_hi_cfg__constant_test_pattern;
  logic [15:0] cfg_rw_hsch6_uplink_pattern_lo_cfg__constant_test_pattern;
  logic cfg_rw_hsch6_gwt_cfg__gwt_psi_en;
  logic [5:0] cfg_rw_hsch6_gwt_cfg__dll_lock_threshold;
  logic [1:0] cfg_rw_hsch6_gwt_cfg__dll_confirm_count_select;
  logic cfg_rw_hsch6_gwt_cfg__gwt_startup_enable;
  logic cfg_ro_hsch6_gwt_lock_status__lock_gwt;

  sc_lec_endpoint sc_lec_endpoint (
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
    .cfg_rw_hsch1_cfg__uplink_scrambler_bypass (cfg_rw_hsch1_cfg__uplink_scrambler_bypass),
    .cfg_rw_hsch1_cfg__uplink_scrambler_rst (cfg_rw_hsch1_cfg__uplink_scrambler_rst),
    .cfg_rw_hsch1_cfg__uplink_fec_bypass (cfg_rw_hsch1_cfg__uplink_fec_bypass),
    .cfg_rw_hsch1_cfg__uplink_interleaver_bypass (cfg_rw_hsch1_cfg__uplink_interleaver_bypass),
    .cfg_rw_hsch1_cfg__uplink_test_pattern (cfg_rw_hsch1_cfg__uplink_test_pattern),
    .cfg_rw_hsch1_uplink_pattern_hi_cfg__constant_test_pattern (cfg_rw_hsch1_uplink_pattern_hi_cfg__constant_test_pattern),
    .cfg_rw_hsch1_uplink_pattern_lo_cfg__constant_test_pattern (cfg_rw_hsch1_uplink_pattern_lo_cfg__constant_test_pattern),
    .cfg_rw_hsch1_gwt_cfg__gwt_psi_en (cfg_rw_hsch1_gwt_cfg__gwt_psi_en),
    .cfg_rw_hsch1_gwt_cfg__dll_lock_threshold (cfg_rw_hsch1_gwt_cfg__dll_lock_threshold),
    .cfg_rw_hsch1_gwt_cfg__dll_confirm_count_select (cfg_rw_hsch1_gwt_cfg__dll_confirm_count_select),
    .cfg_rw_hsch1_gwt_cfg__gwt_startup_enable (cfg_rw_hsch1_gwt_cfg__gwt_startup_enable),
    .cfg_ro_hsch1_gwt_lock_status__lock_gwt (cfg_ro_hsch1_gwt_lock_status__lock_gwt),
    .cfg_rw_hsch2_cfg__uplink_scrambler_bypass (cfg_rw_hsch2_cfg__uplink_scrambler_bypass),
    .cfg_rw_hsch2_cfg__uplink_scrambler_rst (cfg_rw_hsch2_cfg__uplink_scrambler_rst),
    .cfg_rw_hsch2_cfg__uplink_fec_bypass (cfg_rw_hsch2_cfg__uplink_fec_bypass),
    .cfg_rw_hsch2_cfg__uplink_interleaver_bypass (cfg_rw_hsch2_cfg__uplink_interleaver_bypass),
    .cfg_rw_hsch2_cfg__uplink_test_pattern (cfg_rw_hsch2_cfg__uplink_test_pattern),
    .cfg_rw_hsch2_uplink_pattern_hi_cfg__constant_test_pattern (cfg_rw_hsch2_uplink_pattern_hi_cfg__constant_test_pattern),
    .cfg_rw_hsch2_uplink_pattern_lo_cfg__constant_test_pattern (cfg_rw_hsch2_uplink_pattern_lo_cfg__constant_test_pattern),
    .cfg_rw_hsch2_gwt_cfg__gwt_psi_en (cfg_rw_hsch2_gwt_cfg__gwt_psi_en),
    .cfg_rw_hsch2_gwt_cfg__dll_lock_threshold (cfg_rw_hsch2_gwt_cfg__dll_lock_threshold),
    .cfg_rw_hsch2_gwt_cfg__dll_confirm_count_select (cfg_rw_hsch2_gwt_cfg__dll_confirm_count_select),
    .cfg_rw_hsch2_gwt_cfg__gwt_startup_enable (cfg_rw_hsch2_gwt_cfg__gwt_startup_enable),
    .cfg_ro_hsch2_gwt_lock_status__lock_gwt (cfg_ro_hsch2_gwt_lock_status__lock_gwt),
    .cfg_rw_hsch3_cfg__uplink_scrambler_bypass (cfg_rw_hsch3_cfg__uplink_scrambler_bypass),
    .cfg_rw_hsch3_cfg__uplink_scrambler_rst (cfg_rw_hsch3_cfg__uplink_scrambler_rst),
    .cfg_rw_hsch3_cfg__uplink_fec_bypass (cfg_rw_hsch3_cfg__uplink_fec_bypass),
    .cfg_rw_hsch3_cfg__uplink_interleaver_bypass (cfg_rw_hsch3_cfg__uplink_interleaver_bypass),
    .cfg_rw_hsch3_cfg__uplink_test_pattern (cfg_rw_hsch3_cfg__uplink_test_pattern),
    .cfg_rw_hsch3_uplink_pattern_hi_cfg__constant_test_pattern (cfg_rw_hsch3_uplink_pattern_hi_cfg__constant_test_pattern),
    .cfg_rw_hsch3_uplink_pattern_lo_cfg__constant_test_pattern (cfg_rw_hsch3_uplink_pattern_lo_cfg__constant_test_pattern),
    .cfg_rw_hsch3_gwt_cfg__gwt_psi_en (cfg_rw_hsch3_gwt_cfg__gwt_psi_en),
    .cfg_rw_hsch3_gwt_cfg__dll_lock_threshold (cfg_rw_hsch3_gwt_cfg__dll_lock_threshold),
    .cfg_rw_hsch3_gwt_cfg__dll_confirm_count_select (cfg_rw_hsch3_gwt_cfg__dll_confirm_count_select),
    .cfg_rw_hsch3_gwt_cfg__gwt_startup_enable (cfg_rw_hsch3_gwt_cfg__gwt_startup_enable),
    .cfg_ro_hsch3_gwt_lock_status__lock_gwt (cfg_ro_hsch3_gwt_lock_status__lock_gwt),
    .cfg_rw_hsch4_cfg__uplink_scrambler_bypass (cfg_rw_hsch4_cfg__uplink_scrambler_bypass),
    .cfg_rw_hsch4_cfg__uplink_scrambler_rst (cfg_rw_hsch4_cfg__uplink_scrambler_rst),
    .cfg_rw_hsch4_cfg__uplink_fec_bypass (cfg_rw_hsch4_cfg__uplink_fec_bypass),
    .cfg_rw_hsch4_cfg__uplink_interleaver_bypass (cfg_rw_hsch4_cfg__uplink_interleaver_bypass),
    .cfg_rw_hsch4_cfg__uplink_test_pattern (cfg_rw_hsch4_cfg__uplink_test_pattern),
    .cfg_rw_hsch4_uplink_pattern_hi_cfg__constant_test_pattern (cfg_rw_hsch4_uplink_pattern_hi_cfg__constant_test_pattern),
    .cfg_rw_hsch4_uplink_pattern_lo_cfg__constant_test_pattern (cfg_rw_hsch4_uplink_pattern_lo_cfg__constant_test_pattern),
    .cfg_rw_hsch4_gwt_cfg__gwt_psi_en (cfg_rw_hsch4_gwt_cfg__gwt_psi_en),
    .cfg_rw_hsch4_gwt_cfg__dll_lock_threshold (cfg_rw_hsch4_gwt_cfg__dll_lock_threshold),
    .cfg_rw_hsch4_gwt_cfg__dll_confirm_count_select (cfg_rw_hsch4_gwt_cfg__dll_confirm_count_select),
    .cfg_rw_hsch4_gwt_cfg__gwt_startup_enable (cfg_rw_hsch4_gwt_cfg__gwt_startup_enable),
    .cfg_ro_hsch4_gwt_lock_status__lock_gwt (cfg_ro_hsch4_gwt_lock_status__lock_gwt),
    .cfg_rw_hsch5_cfg__uplink_scrambler_bypass (cfg_rw_hsch5_cfg__uplink_scrambler_bypass),
    .cfg_rw_hsch5_cfg__uplink_scrambler_rst (cfg_rw_hsch5_cfg__uplink_scrambler_rst),
    .cfg_rw_hsch5_cfg__uplink_fec_bypass (cfg_rw_hsch5_cfg__uplink_fec_bypass),
    .cfg_rw_hsch5_cfg__uplink_interleaver_bypass (cfg_rw_hsch5_cfg__uplink_interleaver_bypass),
    .cfg_rw_hsch5_cfg__uplink_test_pattern (cfg_rw_hsch5_cfg__uplink_test_pattern),
    .cfg_rw_hsch5_uplink_pattern_hi_cfg__constant_test_pattern (cfg_rw_hsch5_uplink_pattern_hi_cfg__constant_test_pattern),
    .cfg_rw_hsch5_uplink_pattern_lo_cfg__constant_test_pattern (cfg_rw_hsch5_uplink_pattern_lo_cfg__constant_test_pattern),
    .cfg_rw_hsch5_gwt_cfg__gwt_psi_en (cfg_rw_hsch5_gwt_cfg__gwt_psi_en),
    .cfg_rw_hsch5_gwt_cfg__dll_lock_threshold (cfg_rw_hsch5_gwt_cfg__dll_lock_threshold),
    .cfg_rw_hsch5_gwt_cfg__dll_confirm_count_select (cfg_rw_hsch5_gwt_cfg__dll_confirm_count_select),
    .cfg_rw_hsch5_gwt_cfg__gwt_startup_enable (cfg_rw_hsch5_gwt_cfg__gwt_startup_enable),
    .cfg_ro_hsch5_gwt_lock_status__lock_gwt (cfg_ro_hsch5_gwt_lock_status__lock_gwt),
    .cfg_rw_hsch6_cfg__uplink_scrambler_bypass (cfg_rw_hsch6_cfg__uplink_scrambler_bypass),
    .cfg_rw_hsch6_cfg__uplink_scrambler_rst (cfg_rw_hsch6_cfg__uplink_scrambler_rst),
    .cfg_rw_hsch6_cfg__uplink_fec_bypass (cfg_rw_hsch6_cfg__uplink_fec_bypass),
    .cfg_rw_hsch6_cfg__uplink_interleaver_bypass (cfg_rw_hsch6_cfg__uplink_interleaver_bypass),
    .cfg_rw_hsch6_cfg__uplink_test_pattern (cfg_rw_hsch6_cfg__uplink_test_pattern),
    .cfg_rw_hsch6_uplink_pattern_hi_cfg__constant_test_pattern (cfg_rw_hsch6_uplink_pattern_hi_cfg__constant_test_pattern),
    .cfg_rw_hsch6_uplink_pattern_lo_cfg__constant_test_pattern (cfg_rw_hsch6_uplink_pattern_lo_cfg__constant_test_pattern),
    .cfg_rw_hsch6_gwt_cfg__gwt_psi_en (cfg_rw_hsch6_gwt_cfg__gwt_psi_en),
    .cfg_rw_hsch6_gwt_cfg__dll_lock_threshold (cfg_rw_hsch6_gwt_cfg__dll_lock_threshold),
    .cfg_rw_hsch6_gwt_cfg__dll_confirm_count_select (cfg_rw_hsch6_gwt_cfg__dll_confirm_count_select),
    .cfg_rw_hsch6_gwt_cfg__gwt_startup_enable (cfg_rw_hsch6_gwt_cfg__gwt_startup_enable),
    .cfg_ro_hsch6_gwt_lock_status__lock_gwt (cfg_ro_hsch6_gwt_lock_status__lock_gwt),
    .slow_control_address       (sc_lec_address),
    .slow_control_bcast_address (sc_lec_bcast_address),
    .slow_control_bcast_enable  (sc_lec_bcast_enable),
    .slow_control_clk           (sc_lec_clk),
    .slow_control_rst           (sc_lec_rst),
    .slow_control_wr            (sc_lec_wr),
    .slow_control_rd            (sc_lec_rd)
  );
