
//This is a generated file

  logic [7:0] pm_lec_endpoint_address;
  logic [7:0] pm_lec_endpoint_bcast_address;
  logic       pm_lec_endpoint_bcast_enable;
  logic [7:0] pm_lec_endpoint_bcast_address_mask;
  logic       pm_lec_clk;
  logic       pm_lec_rst;
  logic       pm_lec_wr;
  logic       pm_lec_rd;
  logic [15:0] cfg_rw_dummy_rw_1__f;
  logic [15:0] cfg_rw_dummy_rw_2__f;
  logic [15:0] cfg_rw_dummy_rw_3__f;
  logic [15:0] cfg_rw_dummy_rw_4__f;
  logic [15:0] cfg_rw_dummy_rw_5__f;
  logic [15:0] cfg_rw_dummy_rw_6__f;
  logic [15:0] cfg_rw_dummy_rw_7__f;
  logic [15:0] cfg_rw_dummy_rw_8__f;
  logic [15:0] cfg_ro_ro_1__f;
  logic [15:0] cfg_ro_ro_2__f;
  logic [15:0] cfg_ro_ro_3__f;
  logic [15:0] cfg_ro_ro_4__f;
  logic [15:0] cfg_ro_ro_5__f;
  logic [15:0] cfg_ro_ro_6__f;
  logic [15:0] cfg_ro_ro_7__f;
  logic [15:0] cfg_ro_ro_8__f;

  pm_lec_endpoint pm_lec_endpoint (
    .cfg_rw_dummy_rw_1__f (cfg_rw_dummy_rw_1__f),
    .cfg_rw_dummy_rw_2__f (cfg_rw_dummy_rw_2__f),
    .cfg_rw_dummy_rw_3__f (cfg_rw_dummy_rw_3__f),
    .cfg_rw_dummy_rw_4__f (cfg_rw_dummy_rw_4__f),
    .cfg_rw_dummy_rw_5__f (cfg_rw_dummy_rw_5__f),
    .cfg_rw_dummy_rw_6__f (cfg_rw_dummy_rw_6__f),
    .cfg_rw_dummy_rw_7__f (cfg_rw_dummy_rw_7__f),
    .cfg_rw_dummy_rw_8__f (cfg_rw_dummy_rw_8__f),
    .cfg_ro_ro_1__f (cfg_ro_ro_1__f),
    .cfg_ro_ro_2__f (cfg_ro_ro_2__f),
    .cfg_ro_ro_3__f (cfg_ro_ro_3__f),
    .cfg_ro_ro_4__f (cfg_ro_ro_4__f),
    .cfg_ro_ro_5__f (cfg_ro_ro_5__f),
    .cfg_ro_ro_6__f (cfg_ro_ro_6__f),
    .cfg_ro_ro_7__f (cfg_ro_ro_7__f),
    .cfg_ro_ro_8__f (cfg_ro_ro_8__f),
    .slow_control_endpoint_address_i            (pm_lec_endpoint_address),
    .slow_control_endpoint_bcast_address_i      (pm_lec_endpoint_bcast_address),
    .slow_control_endpoint_bcast_enable_i       (pm_lec_endpoint_bcast_enable),
    .slow_control_endpoint_bcast_address_mask_i (pm_lec_endpoint_bcast_address_mask),
    .slow_control_clk_i                         (pm_lec_clk),
    .slow_control_rst_i                         (pm_lec_rst),
    .slow_control_wr_i                          (pm_lec_wr),
    .slow_control_rd_o                          (pm_lec_rd)
  );
