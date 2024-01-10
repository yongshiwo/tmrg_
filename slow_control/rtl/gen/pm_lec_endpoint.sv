
//This is a generated file
module pm_lec_endpoint (

  output logic [15:0] cfg_rw_dummy_rw_1__f,
  output logic [15:0] cfg_rw_dummy_rw_2__f,
  output logic [15:0] cfg_rw_dummy_rw_3__f,
  output logic [15:0] cfg_rw_dummy_rw_4__f,
  output logic [15:0] cfg_rw_dummy_rw_5__f,
  output logic [15:0] cfg_rw_dummy_rw_6__f,
  output logic [15:0] cfg_rw_dummy_rw_7__f,
  output logic [15:0] cfg_rw_dummy_rw_8__f,
  input  logic [15:0] cfg_ro_ro_1__f,
  input  logic [15:0] cfg_ro_ro_2__f,
  input  logic [15:0] cfg_ro_ro_3__f,
  input  logic [15:0] cfg_ro_ro_4__f,
  input  logic [15:0] cfg_ro_ro_5__f,
  input  logic [15:0] cfg_ro_ro_6__f,
  input  logic [15:0] cfg_ro_ro_7__f,
  input  logic [15:0] cfg_ro_ro_8__f,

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
  pm_lec_regs register_file (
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
    .clk_i (slow_control_clk_i),
    .rst_i (slow_control_rst_i),
    .wen_i (rf_wen_i),
    .adr_i (rf_adr_i),
    .dat_i (rf_dat_i),
    .dat_o (rf_dat_o)
  );


endmodule
