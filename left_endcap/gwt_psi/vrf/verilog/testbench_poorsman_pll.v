`timescale 1 fs / 1 fs

module testbench_poorsman_pll;

  reg clk40M;
  initial clk40M = 0;
  localparam ClkPer40MFs = 25_000_000.0;
  always #(ClkPer40MFs / 2) clk40M = !clk40M;

  // PLL analog macro cell
  poorsman_pll #(
      .BasePeriodFs(ClkPer40MFs)
  ) gwt_pll (
      .clk_i (clk40M),
      .clks_o()
  );

  initial begin
    #1ms;
    $finish();
  end
endmodule
