
//This is a generated file

  logic [8:0] sc_tile_bias_address;
  logic [8:0] sc_tile_bias_bcast_address;
  logic sc_tile_bias_bcast_enable;
  logic sc_tile_bias_clk;
  logic sc_tile_bias_rst;
  logic sc_tile_bias_wr;
  logic sc_tile_bias_rd;
  logic cfg_rw_rw_1__f;
  logic cfg_rw_rw_2__f;
  logic cfg_rw_rw_3__f;
  logic cfg_rw_rw_4__f;
  logic cfg_rw_rw_5__f;
  logic cfg_rw_rw_6__f;
  logic [1:0] cfg_rw_rw_mf__f0;
  logic [1:0] cfg_rw_rw_mf__f1;
  logic [1:0] cfg_rw_rw_mf__f2;
  logic [3:0] cfg_rw_wo__cmd;
  logic [15:0] cfg_ro_ro_1__f;
  logic [15:0] cfg_ro_ro_2__f;
  logic [15:0] cfg_ro_ro_3__f;
  logic [15:0] cfg_ro_ro_4__f;
  logic [15:0] cfg_ro_ro_5__f;
  logic [15:0] cfg_ro_ro_6__f;
  logic [15:0] cfg_ro_ro_7__f;
  logic [15:0] cfg_ro_ro_8__f;

  sc_tile_bias_endpoint sc_tile_bias_endpoint (
    .cfg_rw_rw_1__f (cfg_rw_rw_1__f),
    .cfg_rw_rw_2__f (cfg_rw_rw_2__f),
    .cfg_rw_rw_3__f (cfg_rw_rw_3__f),
    .cfg_rw_rw_4__f (cfg_rw_rw_4__f),
    .cfg_rw_rw_5__f (cfg_rw_rw_5__f),
    .cfg_rw_rw_6__f (cfg_rw_rw_6__f),
    .cfg_rw_rw_mf__f0 (cfg_rw_rw_mf__f0),
    .cfg_rw_rw_mf__f1 (cfg_rw_rw_mf__f1),
    .cfg_rw_rw_mf__f2 (cfg_rw_rw_mf__f2),
    .cfg_rw_wo__cmd (cfg_rw_wo__cmd),
    .cfg_ro_ro_1__f (cfg_ro_ro_1__f),
    .cfg_ro_ro_2__f (cfg_ro_ro_2__f),
    .cfg_ro_ro_3__f (cfg_ro_ro_3__f),
    .cfg_ro_ro_4__f (cfg_ro_ro_4__f),
    .cfg_ro_ro_5__f (cfg_ro_ro_5__f),
    .cfg_ro_ro_6__f (cfg_ro_ro_6__f),
    .cfg_ro_ro_7__f (cfg_ro_ro_7__f),
    .cfg_ro_ro_8__f (cfg_ro_ro_8__f),
    .slow_control_address       (sc_tile_bias_address),
    .slow_control_bcast_address (sc_tile_bias_bcast_address),
    .slow_control_bcast_enable  (sc_tile_bias_bcast_enable),
    .slow_control_clk           (sc_tile_bias_clk),
    .slow_control_rst           (sc_tile_bias_rst),
    .slow_control_wr            (sc_tile_bias_wr),
    .slow_control_rd            (sc_tile_bias_rd)
  );
