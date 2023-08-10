
//This is a generated file

  logic [8:0] sc_tile_periphery_address;
  logic [8:0] sc_tile_periphery_bcast_address;
  logic sc_tile_periphery_bcast_enable;
  logic sc_tile_periphery_clk;
  logic sc_tile_periphery_rst;
  logic sc_tile_periphery_wr;
  logic sc_tile_periphery_rd;
  logic cfg_rw_clock_config__base_clk_rate;
  logic cfg_rw_readout_config__rru_mode;
  logic cfg_rw_integration_window_config__intg_window_mode;
  logic [14:0] cfg_rw_integration_window_config__intg_window_gen_counter_threshold;
  logic [15:0] cfg_ro_integration_window_readout__intg_window_counter;

  sc_tile_periphery_endpoint sc_tile_periphery_endpoint (
    .cfg_rw_clock_config__base_clk_rate (cfg_rw_clock_config__base_clk_rate),
    .cfg_rw_readout_config__rru_mode (cfg_rw_readout_config__rru_mode),
    .cfg_rw_integration_window_config__intg_window_mode (cfg_rw_integration_window_config__intg_window_mode),
    .cfg_rw_integration_window_config__intg_window_gen_counter_threshold (cfg_rw_integration_window_config__intg_window_gen_counter_threshold),
    .cfg_ro_integration_window_readout__intg_window_counter (cfg_ro_integration_window_readout__intg_window_counter),
    .slow_control_address       (sc_tile_periphery_address),
    .slow_control_bcast_address (sc_tile_periphery_bcast_address),
    .slow_control_bcast_enable  (sc_tile_periphery_bcast_enable),
    .slow_control_clk           (sc_tile_periphery_clk),
    .slow_control_rst           (sc_tile_periphery_rst),
    .slow_control_wr            (sc_tile_periphery_wr),
    .slow_control_rd            (sc_tile_periphery_rd)
  );
