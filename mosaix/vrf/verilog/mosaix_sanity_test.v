`timescale 1ps / 1ps

module mosaix_sanity_test;

  localparam NumberOfDoubleCols = 32;
  localparam NumberOfRows = 512;
  localparam FifoDepth = 100;
  localparam SensorTileIndex = 4;

  localparam Clk160MPeriod = 6_250;
  localparam Clk320MPeriod = 3_125;
  localparam Clk2M5Period = 400_000;
  localparam Clk2usPer = 2_010_000;

  // clock definition
  reg clk320M;
  always #(Clk320MPeriod / 2) clk320M = !clk320M;
  initial clk320M = 0;

  reg clk160M;
  always @(posedge clk320M) clk160M = !clk160M;
  initial clk160M = 0;

  // strobe sync
  reg clk_2u_clk;
  always #(Clk2usPer / 2) clk_2u_clk = !clk_2u_clk;
  initial clk_2u_clk = 0;

  // slow control clk
  reg clk2M5;
  always #(Clk2M5Period / 2) clk2M5 = !clk2M5;
  initial clk2M5 = 0;

  wire [3:0] HSDATATOP_p_o;
  wire [3:0] HSDATATOP_n_o;

  reg PMWR;
  wire PMWR_p_i;
  assign PMWR_p_i = PMWR;
  wire PMWR_n_i;
  assign PMWR_n_i = ~PMWR;

  wire PMRD_p_o;
  wire PMRD_n_o;

  reg  GCLK;
  wire GCLK_p_i;
  assign GCLK_p_i = GCLK;
  wire GCLK_n_i;
  assign GCLK_n_i = ~GCLK;

  reg  GRSTB;
  wire GRSTB_p_i;
  assign GRSTB_p_i = GRSTB;
  wire GRSTB_n_i;
  assign GRSTB_n_i = ~GRSTB;

  reg  SYNC;
  wire SYNC_p_i;
  assign SYNC_p_i = SYNC;
  wire SYNC_n_i;
  assign SYNC_n_i = ~SYNC;

  reg  SCWR;
  wire SCWR_p_i;
  assign SCWR_p_i = SCWR;
  wire SCWR_n_i;
  assign SCWR_n_i = ~SCWR;

  wire SCRD_p_o;
  wire SCRD_n_o;
  wire [3:0] HSDATABOT_p_o;
  wire [3:0] HSDATABOT_n_o;

  // sensor unit instantiation
  `ifdef SMOSAIXFP
    smosaixfp
  `elsif MOSAIXFP
    mosaixfp
  `elsif SMOSAIX
    smosaix
  `elsif MOSAIX
    mosaix
  `else
  `endif
  dut (
      .HSDATATOP_p_o(HSDATATOP_p_o),
      .HSDATATOP_n_o(HSDATATOP_n_o),
      .PMWR_p_i(PMWR_p_i),
      .PMWR_n_i(PMWR_n_i),
      .PMRD_p_o(PMRD_p_o),
      .PMRD_n_o(PMRD_n_o),
      .GCLK_p_i(GCLK_p_i),
      .GCLK_n_i(GCLK_n_i),
      .GRSTB_p_i(GRSTB_p_i),
      .GRSTB_n_i(GRSTB_n_i),
      .SYNC_p_i(SYNC_p_i),
      .SYNC_n_i(SYNC_n_i),
      .SCWR_p_i(SCWR_p_i),
      .SCWR_n_i(SCWR_n_i),
      .SCRD_p_o(SCRD_p_o),
      .SCRD_n_o(SCRD_n_o),
      .HSDATABOT_p_o(HSDATABOT_p_o),
      .HSDATABOT_n_o(HSDATABOT_n_o)
  );

  assign GCLK = clk320M;
  assign SYNC = clk_2u_clk;

  initial begin
    PMWR  = 1'b0;
    GRSTB = 1'b0;
    SCWR  = 1'b0;

    repeat (10) @(posedge clk2M5);
    GRSTB = 1'b1;

    // missing stimuli

    repeat (250) @(posedge clk2M5);
    $finish();

  end


  // spy the tile's output
  // tile receivers
  reg tb_tile_rx_rst;
  initial begin
    tb_tile_rx_rst = 1;
    repeat (100) @(posedge clk2M5);
    tb_tile_rx_rst = 1'b0;
  end
  wire [71:0] tb_t_tile_rx_lock, tb_b_tile_rx_lock;
  wire [71:0] tb_t_tile_data, tb_b_tile_data;
  generate
    for (genvar i = 0; i < `NR_RSU*6; i = i + 1) begin : gen_tb_tile_rx
      assign tb_t_tile_data[i] = dut.lec_inst.t_sbb_tx_data_p_i[i];
      assign tb_b_tile_data[i] = dut.lec_inst.b_sbb_tx_data_p_i[i];

      tb_tile_rx #(
          .Filename($sformatf("t_tb_tile_rx_%02d.txt", i))
      ) t_tb_tile_rx_inst (
          .clk160M(clk160M),
          .rst_i  (tb_tile_rx_rst),
          .data_i (tb_t_tile_data[i]),
          .lock_o (tb_t_tile_rx_lock[i])
      );

      tb_tile_rx #(
          .Filename($sformatf("b_tb_tile_rx_%02d.txt", i))
      ) b_tb_tile_rx_inst (
          .clk160M(clk160M),
          .rst_i  (tb_tile_rx_rst),
          .data_i (tb_b_tile_data[i]),
          .lock_o (tb_b_tile_rx_lock[i])
      );
      final
        assert (tb_t_tile_rx_lock[i]);  // only checks that at the end of time simulation it is '1'
      final
        assert (tb_b_tile_rx_lock[i]);  // only checks that at the end of time simulation it is '1'

    end
  endgenerate

endmodule
