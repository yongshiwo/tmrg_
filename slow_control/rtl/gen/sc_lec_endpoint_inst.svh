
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
  logic [8:0] cfg_rw_timeout_wdg_cfg__timeout_cnt_lock_dagg;
  logic [7:0] cfg_rw_pum_cfg__cnt_rst_serializer_cfg;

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
    .cfg_rw_pum_cfg__cnt_rst_serializer_cfg (cfg_rw_pum_cfg__cnt_rst_serializer_cfg),
    .slow_control_address_i       (sc_lec_address),
    .slow_control_bcast_address_i (sc_lec_bcast_address),
    .slow_control_bcast_enable_i  (sc_lec_bcast_enable),
    .slow_control_clk_i           (sc_lec_clk),
    .slow_control_rst_i           (sc_lec_rst),
    .slow_control_wr_i            (sc_lec_wr),
    .slow_control_rd_o            (sc_lec_rd)
  );
