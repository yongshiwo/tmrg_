`timescale 1ps / 1ps


module sensor_tile_sanity_test;


  localparam NumbersOfDoubleColumns = 32;
  localparam NumbersOfRows = 512;
  localparam FifoDepth = 100;
  localparam SensorTileIndex = 4;

  localparam Clk2usPer = 2_010_000;
  localparam Clk160MPeriod = 6_250;
  localparam Clk2M5Period = 400_000;

  // clock definition
  reg clk160M;
  always #(Clk160MPeriod / 2) clk160M = !clk160M;
  initial clk160M = 0;

  // strobe sync
  reg clk_2u_clk;
  always #(Clk2usPer / 2) clk_2u_clk = !clk_2u_clk;
  initial clk_2u_clk = 0;

  // slow control clk
  reg clk2M5;
  always #(Clk2M5Period / 2) clk2M5 = !clk2M5;
  initial clk2M5 = 0;

  reg  [4:0] addr_local;
  wire [4:0] addr_local_p;
  assign addr_local_p = addr_local;
  wire [4:0] addr_local_n;
  assign addr_local_n = ~addr_local;

  wire clk_local_p;
  assign clk_local_p = clk160M;
  wire clk_local_n;
  assign clk_local_n = ~clk160M;

  reg  rst_bar_local;
  wire rst_bar_local_p;
  assign rst_bar_local_p = rst_bar_local;
  wire rst_bar_local_n;
  assign rst_bar_local_n = ~rst_bar_local;

  reg  sync_local;
  wire sync_local_p;
  assign sync_local_p = clk_2u_clk;
  wire sync_local_n;
  assign sync_local_n = ~clk_2u_clk;

  reg  scclk_local;
  wire scclk_local_p;
  assign scclk_local_p = clk2M5;
  wire scclk_local_n;
  assign scclk_local_n = ~clk2M5;

  reg  scwr_local;
  wire scwr_local_p;
  assign scwr_local_p = ~scwr_local;
  wire scwr_local_n;
  assign scwr_local_n = scwr_local;

  wire scrd_local_p;
  wire scrd_local_n;

  wire tx_data_local_p;
  wire tx_data_local_n;

  wire pmclk_local_p;
  assign pmclk_local_p = clk2M5;
  wire pmclk_local_n;
  assign pmclk_local_n = ~clk2M5;

  reg  pmrstb_local;
  wire pmrstb_local_p;
  assign pmrstb_local_p = pmrstb_local;
  wire pmrstb_local_n;
  assign pmrstb_local_n = ~pmrstb_local;

  reg  pmwr_local;
  wire pmwr_local_p;
  assign pmwr_local_p = pmwr_local;
  wire pmwr_local_n;
  assign pmwr_local_n = ~pmwr_local;

  wire pmrd_local_p;
  wire pmrd_local_n;

  wire imon_pad_io;
  wire vmon_pad_io;
  wire vref_pad_io;

  // sensor unit instantiation
  sensor_tile #(
      .SensorTileIndex(SensorTileIndex),
      .Top1Bottom0(SensorTileIndex < 6),
      .NumbersOfDoubleColumns(NumbersOfDoubleColumns),
      .NumbersOfRows(NumbersOfRows),
      .FifoDepth(FifoDepth)
  ) dut (
      .sbb_addr_p_i(addr_local_p),
      .sbb_addr_n_i(addr_local_n),
      .sbb_clk_p_i(clk_local_p),
      .sbb_clk_n_i(clk_local_n),
      .sbb_rst_bar_p_i(rst_bar_local_p),
      .sbb_rst_bar_n_i(rst_bar_local_n),
      .sbb_sync_p_i(sync_local_p),
      .sbb_sync_n_i(sync_local_n),
      .sbb_scclk_p_i(scclk_local_p),
      .sbb_scclk_n_i(scclk_local_n),
      .sbb_scwr_p_i(scwr_local_p),
      .sbb_scwr_n_i(scwr_local_n),
      .sbb_scrd_p_o(scrd_local_p),
      .sbb_scrd_n_o(scrd_local_n),
      .sbb_tx_data_p_o(tx_data_local_p),
      .sbb_tx_data_n_o(tx_data_local_n),
      .sbb_pmclk_p_i(pmclk_local_p),
      .sbb_pmclk_n_i(pmclk_local_n),
      .sbb_pmrstb_p_i(pmrstb_local_p),
      .sbb_pmrstb_n_i(pmrstb_local_n),
      .sbb_pmwr_p_i(pmwr_local_p),
      .sbb_pmwr_n_i(pmwr_local_n),
      .sbb_pmrd_p_o(pmrd_local_p),
      .sbb_pmrd_n_o(pmrd_local_n),
      .imon_pad_io(imon_pad_io),
      .vmon_pad_io(vmon_pad_io),
      .vref_pad_io(vref_pad_io)
  );

  initial begin
    addr_local = 3;
    rst_bar_local = 0;
    pmrstb_local = 0;
    sync_local = 0;
    scclk_local = 0;
    scwr_local = 0;
    pmwr_local = 0;

    repeat (10) @(posedge clk2M5);
    rst_bar_local = 1;

    repeat (10) @(posedge clk2M5);
    pmrstb_local = 1;

    repeat (50000) @(posedge clk2M5);
    $finish();

  end


endmodule
