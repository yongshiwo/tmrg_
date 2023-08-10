
//This is a generated file
module sc_tile_periphery_endpoint (

  output logic cfg_rw_clock_config__base_clk_rate,
  output logic cfg_rw_readout_config__rru_mode,
  output logic cfg_rw_integration_window_config__intg_window_mode,
  output logic [14:0] cfg_rw_integration_window_config__intg_window_gen_counter_threshold,
  input  logic [15:0] cfg_ro_integration_window_readout__intg_window_counter,

  input  logic [8:0] slow_control_address, //{rsu(4b), top_bottom(1b), tile(3b), endpoint_id(1b)}
  input  logic [8:0] slow_control_bcast_address,
  input  logic slow_control_bcast_enable,  //If 0 then endpoint doesn't participate in broadcast
  input  logic slow_control_clk,
  input  logic slow_control_rst,
  input  logic slow_control_wr,
  output logic slow_control_rd
);


  ////////////////////////////////////////////////////////////////////////////
  // slow_control_serdes
  logic rf_wen_i;
  logic [6:0] rf_adr_i;
  logic [15:0] rf_dat_i;
  logic [15:0] rf_dat_o;

  slow_control_serdes #(
    .ADDR_W (7),
    .DATA_W (16)
  ) serdes (
    .clk            (slow_control_clk),
    .rst            (slow_control_rst),
    .address        (slow_control_address),
    .bcast_address  (slow_control_bcast_address),
    .bcast_enable   (slow_control_bcast_enable),
    .wr             (slow_control_wr),
    .rd             (slow_control_rd),
    .rf_wen         (rf_wen_i),
    .rf_addr        (rf_adr_i),
    .rf_wdata       (rf_dat_i),
    .rf_rdata       (rf_dat_o)
  );

  ////////////////////////////////////////////////////////////////////////////
  // register file
  sc_tile_periphery_regs register_file (
    .cfg_rw_clock_config__base_clk_rate (cfg_rw_clock_config__base_clk_rate),
    .cfg_rw_readout_config__rru_mode (cfg_rw_readout_config__rru_mode),
    .cfg_rw_integration_window_config__intg_window_mode (cfg_rw_integration_window_config__intg_window_mode),
    .cfg_rw_integration_window_config__intg_window_gen_counter_threshold (cfg_rw_integration_window_config__intg_window_gen_counter_threshold),
    .cfg_ro_integration_window_readout__intg_window_counter (cfg_ro_integration_window_readout__intg_window_counter),
    .clk    (slow_control_clk),
    .rst    (slow_control_rst),
    .wen_i  (rf_wen_i),
    .adr_i  (rf_adr_i),
    .dat_i  (rf_dat_i),
    .dat_o  (rf_dat_o)
  );


endmodule
