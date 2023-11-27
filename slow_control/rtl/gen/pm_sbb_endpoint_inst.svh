
//This is a generated file

  logic [8:0] pm_sbb_address;
  logic [8:0] pm_sbb_bcast_address;
  logic pm_sbb_bcast_enable;
  logic pm_sbb_clk;
  logic pm_sbb_rst;
  logic pm_sbb_wr;
  logic pm_sbb_rd;
  logic [15:0] cfg_rw_rw_1__f;
  logic [15:0] cfg_rw_rw_2__f;
  logic [15:0] cfg_rw_rw_3__f;
  logic [15:0] cfg_rw_rw_4__f;
  logic [15:0] cfg_rw_rw_5__f;
  logic [15:0] cfg_rw_rw_6__f;
  logic [15:0] cfg_rw_rw_7__f;
  logic [15:0] cfg_rw_rw_8__f;
  logic [15:0] cfg_ro_ro_1__f;
  logic [15:0] cfg_ro_ro_2__f;
  logic [15:0] cfg_ro_ro_3__f;
  logic [15:0] cfg_ro_ro_4__f;
  logic [15:0] cfg_ro_ro_5__f;
  logic [15:0] cfg_ro_ro_6__f;
  logic [15:0] cfg_ro_ro_7__f;
  logic [15:0] cfg_ro_ro_8__f;

  pm_sbb_endpoint pm_sbb_endpoint (
    .cfg_rw_rw_1__f (cfg_rw_rw_1__f),
    .cfg_rw_rw_2__f (cfg_rw_rw_2__f),
    .cfg_rw_rw_3__f (cfg_rw_rw_3__f),
    .cfg_rw_rw_4__f (cfg_rw_rw_4__f),
    .cfg_rw_rw_5__f (cfg_rw_rw_5__f),
    .cfg_rw_rw_6__f (cfg_rw_rw_6__f),
    .cfg_rw_rw_7__f (cfg_rw_rw_7__f),
    .cfg_rw_rw_8__f (cfg_rw_rw_8__f),
    .cfg_ro_ro_1__f (cfg_ro_ro_1__f),
    .cfg_ro_ro_2__f (cfg_ro_ro_2__f),
    .cfg_ro_ro_3__f (cfg_ro_ro_3__f),
    .cfg_ro_ro_4__f (cfg_ro_ro_4__f),
    .cfg_ro_ro_5__f (cfg_ro_ro_5__f),
    .cfg_ro_ro_6__f (cfg_ro_ro_6__f),
    .cfg_ro_ro_7__f (cfg_ro_ro_7__f),
    .cfg_ro_ro_8__f (cfg_ro_ro_8__f),
    .slow_control_address_i       (pm_sbb_address),
    .slow_control_bcast_address_i (pm_sbb_bcast_address),
    .slow_control_bcast_enable_i  (pm_sbb_bcast_enable),
    .slow_control_clk_i           (pm_sbb_clk),
    .slow_control_rst_i           (pm_sbb_rst),
    .slow_control_wr_i            (pm_sbb_wr),
    .slow_control_rd_o            (pm_sbb_rd)
  );
