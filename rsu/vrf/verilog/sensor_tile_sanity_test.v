`timescale 1ps / 1ps


module sensor_tile_sanity_test;

  localparam NumberOfDoubleCols = 78;
  localparam NumberOfRows = 444;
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
  wire       sbb_clk_p = clk160M;
  wire       sbb_clk_n = ~clk160M;
  reg        sc_rst;
  wire       sc_sync = clk_2u_clk;
  reg        sc_wr;
  wire       sc_rd;
  wire       sbb_tx_data_p;
  wire       sbb_tx_data_n;
  reg        sw_avdd_en;
  reg        sw_dvdd_en;
  reg        sw_psub_en;
  reg        ubias_mon_tile_sel;
  wire       ubias_mon_volt_mon_io;
  wire       ubias_mon_curr_mon_io;

  // sensor unit instantiation
  sensor_tile #(
      .Top1Bottom0(SensorTileIndex < 6),
      .SensorTileIndex(SensorTileIndex),
      .FifoDepth(FifoDepth),
      .NumberOfCols(NumberOfDoubleCols / 2),
      .NumberOfRows(NumberOfRows)
  ) dut (
      .sbb_addr_i(sbb_addr),
      .sbb_clk_p_i(sbb_clk_p),
      .sbb_clk_n_i(sbb_clk_n),
      .sc_rst_i(sc_rst),
      .sc_sync_i(sc_sync),
      .sc_wr_i(sc_wr),
      .sc_rd_o(sc_rd),
      .sbb_tx_data_p_o(sbb_tx_data_p),
      .sbb_tx_data_n_o(sbb_tx_data_n),
      .sw_avdd_en_i(sw_avdd_en),
      .sw_dvdd_en_i(sw_dvdd_en),
      .sw_psub_en_i(sw_psub_en),
      .ubias_mon_tile_sel_i(ubias_mon_tile_sel),
      .ubias_mon_volt_mon_io(ubias_mon_volt_mon_io),
      .ubias_mon_curr_mon_io(ubias_mon_curr_mon_io)
  );

  reg tb_tile_rx_rst;
  initial begin
    tb_tile_rx_rst     = 1'b1;
    sbb_addr           = 5'b1_0000;
    sc_rst             = 1'b0;
    sc_wr              = 1'b0;
    sw_avdd_en         = 1'b0;
    sw_dvdd_en         = 1'b0;
    sw_psub_en         = 1'b0;
    ubias_mon_tile_sel = 1'b0;

    repeat (10) @(posedge clk2M5);
    sc_rst = 1;

    repeat (10) @(posedge clk2M5);
    sc_rst = 0;

    repeat (10) @(posedge clk2M5);
    tb_tile_rx_rst = 0;

    repeat (10) @(posedge clk_2u_clk);
    $finish();

  end

  // receiver
  wire tb_tile_rx_lock;
  tb_tile_rx #(
      .Filename($sformatf("tb_tile_rx.txt"))
  ) tb_tile_rx_inst (
      .clk160M(clk160M),
      .rst_i  (tb_tile_rx_rst),
      .data_i (sbb_tx_data_p),
      .lock_o (tb_tile_rx_lock)
  );
  final assert (tb_tile_rx_lock);  // only checks that at the end of time simulation it is '1'


endmodule
