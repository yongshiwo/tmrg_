
//This is a generated file
module sc_tile_bias_endpoint (

  output logic cfg_rw_rw_1__f,
  output logic cfg_rw_rw_2__f,
  output logic cfg_rw_rw_3__f,
  output logic cfg_rw_rw_4__f,
  output logic cfg_rw_rw_5__f,
  output logic cfg_rw_rw_6__f,
  output logic [1:0] cfg_rw_rw_mf__f0,
  output logic [1:0] cfg_rw_rw_mf__f1,
  output logic [1:0] cfg_rw_rw_mf__f2,
  output logic [3:0] cfg_wo_wo__cmd,
  input  logic [15:0] cfg_ro_ro_1__f,
  input  logic [15:0] cfg_ro_ro_2__f,
  input  logic [15:0] cfg_ro_ro_3__f,
  input  logic [15:0] cfg_ro_ro_4__f,
  input  logic [15:0] cfg_ro_ro_5__f,
  input  logic [15:0] cfg_ro_ro_6__f,
  input  logic [15:0] cfg_ro_ro_7__f,
  input  logic [15:0] cfg_ro_ro_8__f,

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
  sc_tile_bias_regs register_file (
    .cfg_rw_rw_1__f (cfg_rw_rw_1__f),
    .cfg_rw_rw_2__f (cfg_rw_rw_2__f),
    .cfg_rw_rw_3__f (cfg_rw_rw_3__f),
    .cfg_rw_rw_4__f (cfg_rw_rw_4__f),
    .cfg_rw_rw_5__f (cfg_rw_rw_5__f),
    .cfg_rw_rw_6__f (cfg_rw_rw_6__f),
    .cfg_rw_rw_mf__f0 (cfg_rw_rw_mf__f0),
    .cfg_rw_rw_mf__f1 (cfg_rw_rw_mf__f1),
    .cfg_rw_rw_mf__f2 (cfg_rw_rw_mf__f2),
    .cfg_wo_wo__cmd (cfg_wo_wo__cmd),
    .cfg_ro_ro_1__f (cfg_ro_ro_1__f),
    .cfg_ro_ro_2__f (cfg_ro_ro_2__f),
    .cfg_ro_ro_3__f (cfg_ro_ro_3__f),
    .cfg_ro_ro_4__f (cfg_ro_ro_4__f),
    .cfg_ro_ro_5__f (cfg_ro_ro_5__f),
    .cfg_ro_ro_6__f (cfg_ro_ro_6__f),
    .cfg_ro_ro_7__f (cfg_ro_ro_7__f),
    .cfg_ro_ro_8__f (cfg_ro_ro_8__f),
    .clk    (slow_control_clk),
    .rst    (slow_control_rst),
    .wen_i  (rf_wen_i),
    .adr_i  (rf_adr_i),
    .dat_i  (rf_dat_i),
    .dat_o  (rf_dat_o)
  );


endmodule
