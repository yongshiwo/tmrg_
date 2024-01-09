
//This is a generated file

  logic [7:0] sc_tile_periphery_endpoint_address;
  logic [7:0] sc_tile_periphery_endpoint_bcast_address;
  logic       sc_tile_periphery_endpoint_bcast_enable;
  logic       sc_tile_periphery_endpoint_bcast_address_mask;
  logic       sc_tile_periphery_clk;
  logic       sc_tile_periphery_rst;
  logic       sc_tile_periphery_wr;
  logic       sc_tile_periphery_rd;
  logic cfg_rw_readout_config__rru_mode;
  logic cfg_rw_integration_window_config__intg_window_mode;
  logic [14:0] cfg_rw_integration_window_config__intg_window_gen_counter_threshold;
  logic [15:0] cfg_ro_integration_window_readout__intg_window_counter;
  logic [9:0] cfg_rw_bgr_set__bgr_set;
  logic [3:0] cfg_rw_bgr_dac__tune_curr;
  logic [3:0] cfg_rw_bgr_dac__tune_volt;
  logic [6:0] cfg_rw_ndac_ibias__ndac_ibias;
  logic [6:0] cfg_rw_ndac_ireset__ndac_ireset;
  logic cfg_rw_en_hr_ireset__en_hr_ireset;
  logic [6:0] cfg_rw_ndac_idb__ndac_idb;
  logic [6:0] cfg_rw_ndac_vs__ndac_vs;
  logic [8:0] cfg_rw_ndac_vcasb__ndac_vcasb;
  logic [8:0] cfg_rw_ndac_vpulseh__ndac_vpulseh;
  logic cfg_rw_en_amp_pwr_boost__en_amp_pwr_boost;
  logic cfg_rw_mon_tile_sel__mon_tile_sel;
  logic [4:0] cfg_rw_mon_curr_sel__mon_curr_sel;
  logic [8:0] cfg_rw_mon_volt_sel__mon_volt_sel;

  sc_tile_periphery_endpoint sc_tile_periphery_endpoint (
    .cfg_rw_readout_config__rru_mode (cfg_rw_readout_config__rru_mode),
    .cfg_rw_integration_window_config__intg_window_mode (cfg_rw_integration_window_config__intg_window_mode),
    .cfg_rw_integration_window_config__intg_window_gen_counter_threshold (cfg_rw_integration_window_config__intg_window_gen_counter_threshold),
    .cfg_ro_integration_window_readout__intg_window_counter (cfg_ro_integration_window_readout__intg_window_counter),
    .cfg_rw_bgr_set__bgr_set (cfg_rw_bgr_set__bgr_set),
    .cfg_rw_bgr_dac__tune_curr (cfg_rw_bgr_dac__tune_curr),
    .cfg_rw_bgr_dac__tune_volt (cfg_rw_bgr_dac__tune_volt),
    .cfg_rw_ndac_ibias__ndac_ibias (cfg_rw_ndac_ibias__ndac_ibias),
    .cfg_rw_ndac_ireset__ndac_ireset (cfg_rw_ndac_ireset__ndac_ireset),
    .cfg_rw_en_hr_ireset__en_hr_ireset (cfg_rw_en_hr_ireset__en_hr_ireset),
    .cfg_rw_ndac_idb__ndac_idb (cfg_rw_ndac_idb__ndac_idb),
    .cfg_rw_ndac_vs__ndac_vs (cfg_rw_ndac_vs__ndac_vs),
    .cfg_rw_ndac_vcasb__ndac_vcasb (cfg_rw_ndac_vcasb__ndac_vcasb),
    .cfg_rw_ndac_vpulseh__ndac_vpulseh (cfg_rw_ndac_vpulseh__ndac_vpulseh),
    .cfg_rw_en_amp_pwr_boost__en_amp_pwr_boost (cfg_rw_en_amp_pwr_boost__en_amp_pwr_boost),
    .cfg_rw_mon_tile_sel__mon_tile_sel (cfg_rw_mon_tile_sel__mon_tile_sel),
    .cfg_rw_mon_curr_sel__mon_curr_sel (cfg_rw_mon_curr_sel__mon_curr_sel),
    .cfg_rw_mon_volt_sel__mon_volt_sel (cfg_rw_mon_volt_sel__mon_volt_sel),
    .slow_control_endpoint_address_i            (sc_tile_periphery_endpoint_address),
    .slow_control_endpoint_bcast_address_i      (sc_tile_periphery_endpoint_bcast_address),
    .slow_control_endpoint_bcast_enable_i       (sc_tile_periphery_endpoint_bcast_enable),
    .slow_control_endpoint_bcast_address_mask_i (sc_tile_periphery_endpoint_bcast_address_mask),
    .slow_control_clk_i                         (sc_tile_periphery_clk),
    .slow_control_rst_i                         (sc_tile_periphery_rst),
    .slow_control_wr_i                          (sc_tile_periphery_wr),
    .slow_control_rd_o                          (sc_tile_periphery_rd)
  );
