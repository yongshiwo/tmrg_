
//This is a generated file

  logic [8:0] sc_tile_periphery_address;
  logic [8:0] sc_tile_periphery_bcast_address;
  logic sc_tile_periphery_bcast_enable;
  logic sc_tile_periphery_clk;
  logic sc_tile_periphery_rst;
  logic sc_tile_periphery_wr;
  logic sc_tile_periphery_rd;
  logic cfg_rw_readout_config__rru_mode;
  logic cfg_rw_integration_window_config__intg_window_mode;
  logic [14:0] cfg_rw_integration_window_config__intg_window_gen_counter_threshold;
  logic [15:0] cfg_ro_integration_window_readout__intg_window_counter;
  logic [9:0] cfg_ro_bgr_set__bgr_set;
  logic [3:0] cfg_ro_bgr_dac__tune_curr;
  logic [3:0] cfg_ro_bgr_dac__tune_volt;
  logic [6:0] cfg_ro_ndac_ibias__ndac_ibias;
  logic [6:0] cfg_ro_ndac_ireset__ndac_ireset;
  logic cfg_ro_en_hr_ireset__en_hr_ireset;
  logic [6:0] cfg_ro_ndac_idb__ndac_idb;
  logic [6:0] cfg_ro_ndac_vs__ndac_vs;
  logic [8:0] cfg_ro_ndac_vcasb__ndac_vcasb;
  logic [8:0] cfg_ro_ndac_vpulseh__ndac_vpulseh;
  logic cfg_ro_en_amp_pwr_boost__en_amp_pwr_boost;
  logic cfg_ro_mon_tile_sel__mon_tile_sel;
  logic [4:0] cfg_ro_mon_curr_sel__mon_curr_sel;
  logic [8:0] cfg_ro_mon_volt_sel__mon_volt_sel;

  sc_tile_periphery_endpoint sc_tile_periphery_endpoint (
    .cfg_rw_readout_config__rru_mode (cfg_rw_readout_config__rru_mode),
    .cfg_rw_integration_window_config__intg_window_mode (cfg_rw_integration_window_config__intg_window_mode),
    .cfg_rw_integration_window_config__intg_window_gen_counter_threshold (cfg_rw_integration_window_config__intg_window_gen_counter_threshold),
    .cfg_ro_integration_window_readout__intg_window_counter (cfg_ro_integration_window_readout__intg_window_counter),
    .cfg_ro_bgr_set__bgr_set (cfg_ro_bgr_set__bgr_set),
    .cfg_ro_bgr_dac__tune_curr (cfg_ro_bgr_dac__tune_curr),
    .cfg_ro_bgr_dac__tune_volt (cfg_ro_bgr_dac__tune_volt),
    .cfg_ro_ndac_ibias__ndac_ibias (cfg_ro_ndac_ibias__ndac_ibias),
    .cfg_ro_ndac_ireset__ndac_ireset (cfg_ro_ndac_ireset__ndac_ireset),
    .cfg_ro_en_hr_ireset__en_hr_ireset (cfg_ro_en_hr_ireset__en_hr_ireset),
    .cfg_ro_ndac_idb__ndac_idb (cfg_ro_ndac_idb__ndac_idb),
    .cfg_ro_ndac_vs__ndac_vs (cfg_ro_ndac_vs__ndac_vs),
    .cfg_ro_ndac_vcasb__ndac_vcasb (cfg_ro_ndac_vcasb__ndac_vcasb),
    .cfg_ro_ndac_vpulseh__ndac_vpulseh (cfg_ro_ndac_vpulseh__ndac_vpulseh),
    .cfg_ro_en_amp_pwr_boost__en_amp_pwr_boost (cfg_ro_en_amp_pwr_boost__en_amp_pwr_boost),
    .cfg_ro_mon_tile_sel__mon_tile_sel (cfg_ro_mon_tile_sel__mon_tile_sel),
    .cfg_ro_mon_curr_sel__mon_curr_sel (cfg_ro_mon_curr_sel__mon_curr_sel),
    .cfg_ro_mon_volt_sel__mon_volt_sel (cfg_ro_mon_volt_sel__mon_volt_sel),
    .slow_control_address       (sc_tile_periphery_address),
    .slow_control_bcast_address (sc_tile_periphery_bcast_address),
    .slow_control_bcast_enable  (sc_tile_periphery_bcast_enable),
    .slow_control_clk           (sc_tile_periphery_clk),
    .slow_control_rst           (sc_tile_periphery_rst),
    .slow_control_wr            (sc_tile_periphery_wr),
    .slow_control_rd            (sc_tile_periphery_rd)
  );
