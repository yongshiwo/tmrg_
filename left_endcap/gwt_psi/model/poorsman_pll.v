`timescale 1fs / 1fs

module poorsman_pll (
    input  wire clk_i,
    input  wire skip_cycle,
    output wire clk40M_o,
    output wire clk80M_o,
    output wire clk160M_o,
    output wire clk320M_o,
    output wire clk640M_o,
    output wire clk1G28M_o,
    output wire clk2G56M_o,
    output wire clk5G12_o,
    output wire clk10G24_o
);

  parameter BasePeriodFs = 25_000_000.0;

  /*
  realtime ref_clk_posedge;
  initial ref_clk_posedge = 0;
  realtime ref_clk_period;
  initial ref_clk_period = BasePeriodFs;

  always @(posedge clk_i) begin
    ref_clk_period  = $realtime - ref_clk_posedge;
    ref_clk_posedge = $realtime;
  end

  realtime uptick_clk_period;
  initial uptick_clk_period = BasePeriodFs / 256;
  always @* begin
    uptick_clk_period = ref_clk_period / 256;
  end

  reg clk10G24;
  initial clk10G24 = 0;
  always #(uptick_clk_period / 2) clk10G24 = !clk10G24;
  */

  reg clk10G24;
  initial clk10G24 = 0;
  always #(BasePeriodFs / 512) clk10G24 = !clk10G24;

  reg [7:0] clk_div;
  initial clk_div = ~0;
  always @(posedge clk10G24) begin
    clk_div = skip_cycle ? clk_div : clk_div - 1;
  end

  assign clk40M_o   = clk_div[7];
  assign clk80M_o   = clk_div[6];
  assign clk160M_o  = clk_div[5];
  assign clk320M_o  = clk_div[4];
  assign clk640M_o  = clk_div[3];
  assign clk1G28M_o = clk_div[2];
  assign clk2G56M_o = clk_div[1];
  assign clk5G12_o  = clk_div[0];
  assign clk10G24_o = clk10G24;

endmodule
