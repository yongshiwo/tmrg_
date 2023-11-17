`timescale 1ps / 1ps


module sensor_tile_sanity_test;

  localparam NumberOfDoubleCols = 18;
  localparam NumberOfRows = 478;
  localparam FifoDepth = 160;
  localparam SensorTileIndex = 3;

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

  reg  [4:0] sbb_addr;
  wire       sbb_clk;
  reg        sbb_rst_bar;
  wire       sbb_sync;
  reg        sbb_scwr;
  wire       sbb_scrd;
  wire       sbb_tx_data;

  wire [4:0] sbb_addr_p = sbb_addr;
  wire [4:0] sbb_addr_n = ~sbb_addr;
  wire       sbb_clk_p = sbb_clk;
  wire       sbb_clk_n = ~sbb_clk;
  wire       sbb_rst_bar_p = sbb_rst_bar;
  wire       sbb_rst_bar_n = ~sbb_rst_bar;
  wire       sbb_sync_p = sbb_sync;
  wire       sbb_sync_n = ~sbb_sync;
  wire       sbb_scwr_p = sbb_scwr;
  wire       sbb_scwr_n = ~sbb_scwr;
  wire       sbb_tx_data_p;
  wire       sbb_tx_data_n;
  reg  [2:0] tile_pm_en_switch;
  wire [2:0] pm_en_switch;
  wire       ubias_mon_tile_sel;
  wire [4:0] ubias_mon_curr_sel;
  wire [8:0] ubias_mon_volt_sel;
  wire       ubias_mon_volt_mon_io;
  wire       ubias_mon_curr_mon_io;

  assign sbb_clk  = clk160M;
  assign sbb_sync = clk_2u_clk;

  // sensor unit instantiation
  sensor_tile #(
      .Top1Bottom0(SensorTileIndex < 6),
      .SensorTileIndex(SensorTileIndex),
      .FifoDepth(FifoDepth),
      .NumberOfCols(NumberOfDoubleCols / 2),
      .NumberOfRows(NumberOfRows)
  ) dut (
      .sbb_addr_p_i(sbb_addr_p),
      .sbb_addr_n_i(sbb_addr_n),
      .sbb_clk_p_i(sbb_clk_p),
      .sbb_clk_n_i(sbb_clk_n),
      .sbb_rst_bar_p_i(sbb_rst_bar_p),
      .sbb_rst_bar_n_i(sbb_rst_bar_n),
      .sbb_sync_p_i(sbb_sync_p),
      .sbb_sync_n_i(sbb_sync_n),
      .sbb_scwr_p_i(sbb_scwr_p),
      .sbb_scwr_n_i(sbb_scwr_n),
      .sbb_scrd_p_o(sbb_scrd_p),
      .sbb_scrd_n_o(sbb_scrd_n),
      .sbb_tx_data_p_o(sbb_tx_data_p),
      .sbb_tx_data_n_o(sbb_tx_data_n),
      .pm_en_switch_i(pm_en_switch),
      .ubias_mon_tile_sel_i(ubias_mon_tile_sel),
      .ubias_mon_volt_sel_i(ubias_mon_volt_sel),
      .ubias_mon_curr_sel_i(ubias_mon_curr_sel),
      .ubias_mon_volt_mon_io(ubias_mon_volt_mon_io),
      .ubias_mon_curr_mon_io(ubias_mon_curr_mon_io)
  );

  reg tb_tile_rx_rst;
  initial begin
    sbb_addr = 3;
    sbb_rst_bar = 0;
    sbb_scwr = 0;
    tile_pm_en_switch = 3'b111;
    tb_tile_rx_rst = 1;

    repeat (10) @(posedge clk2M5);
    sbb_rst_bar = 1;
    tb_tile_rx_rst = 0;

    repeat (10) @(posedge clk2M5);
    sbb_rst_bar = 1;

    repeat (100) @(posedge clk2M5);
    $finish();

  end

  // receiver
  wire tb_tile_rx_lock;
  tb_tile_rx tb_tile_rx_inst (
      .clk160M(clk160M),
      .rst_i  (tb_tile_rx_rst),
      .data_i (sbb_tx_data_p),
      .lock_o (tb_tile_rx_lock)
  );
  final assert (tb_tile_rx_lock);  // only checks that at the end of time simulation it is '1'


endmodule
