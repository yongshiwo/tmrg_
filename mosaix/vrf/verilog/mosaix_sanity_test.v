`timescale 1ps / 1ps


module mosaix_sanity_test;

  localparam NumbersOfDoubleColumns = 32;
  localparam NumbersOfRows = 512;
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

  wire [2:0] HSDATATOP_p_o;
  wire [2:0] HSDATATOP_n_o;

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
  wire [2:0] HSDATABOT_p_o;
  wire [2:0] HSDATABOT_n_o;


  wire [12*6-1:0] TOP_AUXPAD_IMON_io;
  wire [12*6-1:0] TOP_AUXPAD_VMON_io;
  wire [12*6-1:0] TOP_AUXPAD_VREF_io;
  wire [12*6-1:0] BOT_AUXPAD_IMON_io;
  wire [12*6-1:0] BOT_AUXPAD_VMON_io;
  wire [12*6-1:0] BOT_AUXPAD_VREF_io;
  // sensor unit instantiation
  mosaix dut (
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
      .HSDATABOT_n_o(HSDATABOT_n_o),
      .TOP_AUXPAD_IMON_io(TOP_AUXPAD_IMON_io),
      .TOP_AUXPAD_VMON_io(TOP_AUXPAD_VMON_io),
      .TOP_AUXPAD_VREF_io(TOP_AUXPAD_VREF_io),
      .BOT_AUXPAD_IMON_io(BOT_AUXPAD_IMON_io),
      .BOT_AUXPAD_VMON_io(BOT_AUXPAD_VMON_io),
      .BOT_AUXPAD_VREF_io(BOT_AUXPAD_VREF_io)
  );

  assign GCLK = clk320M;
  assign SYNC = clk_2u_clk;

  initial begin
    PMWR  = 1'b0;
    GRSTB = 1'b0;
    SCWR  = 1'b0;

    repeat (10) @(posedge clk2M5);
    GRSTB = 1;

    // missing stimuli

    repeat (5000) @(posedge clk2M5);
    $finish();

  end


endmodule
