
//This is a generated file
module sc_tile_periphery_endpoint (

  output logic cfg_rw_readout_config__rru_mode,
  output logic cfg_rw_integration_window_config__intg_window_mode,
  output logic [14:0] cfg_rw_integration_window_config__intg_window_gen_counter_threshold,
  input  logic [15:0] cfg_ro_integration_window_readout__intg_window_counter,
  output logic [9:0] cfg_rw_bgr_set__bgr_set,
  output logic [3:0] cfg_rw_bgr_dac__tune_curr,
  output logic [3:0] cfg_rw_bgr_dac__tune_volt,
  output logic [6:0] cfg_rw_ndac_ibias__ndac_ibias,
  output logic [6:0] cfg_rw_ndac_ireset__ndac_ireset,
  output logic cfg_rw_en_hr_ireset__en_hr_ireset,
  output logic [6:0] cfg_rw_ndac_idb__ndac_idb,
  output logic [6:0] cfg_rw_ndac_vs__ndac_vs,
  output logic [8:0] cfg_rw_ndac_vcasb__ndac_vcasb,
  output logic [8:0] cfg_rw_ndac_vpulseh__ndac_vpulseh,
  output logic cfg_rw_en_amp_pwr_boost__en_amp_pwr_boost,
  output logic cfg_rw_mon_tile_sel__mon_tile_sel,
  output logic [4:0] cfg_rw_mon_curr_sel__mon_curr_sel,
  output logic [8:0] cfg_rw_mon_volt_sel__mon_volt_sel,

  input  logic [7:0] slow_control_endpoint_address_i,
  input  logic [7:0] slow_control_endpoint_bcast_address_i,
  input  logic [7:0] slow_control_endpoint_bcast_address_mask_i,
  input  logic       slow_control_endpoint_bcast_enable_i,  //If 0 then endpoint doesn't participate in broadcast
  input  logic       slow_control_clk_i,
  input  logic       slow_control_rst_i,
  input  logic       slow_control_wr_i,
  output logic       slow_control_rd_o
);


  ////////////////////////////////////////////////////////////////////////////
  // slow_control_serdes
  logic rf_wen_i;
  logic [7:0] rf_adr_i;
  logic [15:0] rf_dat_i;
  logic [15:0] rf_dat_o;

  slow_control_serdes serdes (
    .clk_i                      (slow_control_clk_i),
    .rst_i                      (slow_control_rst_i),
    .ep_address_i               (slow_control_endpoint_address_i),
    .ep_bcast_address_i         (slow_control_endpoint_bcast_address_i),
    .ep_bcast_address_mask_i    (slow_control_endpoint_bcast_address_mask_i),
    .ep_bcast_enable_i          (slow_control_endpoint_bcast_enable_i),
    .wr_i                       (slow_control_wr_i),
    .rd_o                       (slow_control_rd_o),
    .rf_wen_o                   (rf_wen_i),
    .rf_addr_o                  (rf_adr_i),
    .rf_wdata_o                 (rf_dat_i),
    .rf_rdata_i                 (rf_dat_o)
  );

  ////////////////////////////////////////////////////////////////////////////
  // register file
  sc_tile_periphery_regs register_file (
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
    .clk_i (slow_control_clk_i),
    .rst_i (slow_control_rst_i),
    .wen_i (rf_wen_i),
    .adr_i (rf_adr_i),
    .dat_i (rf_dat_i),
    .dat_o (rf_dat_o)
  );


endmodule
