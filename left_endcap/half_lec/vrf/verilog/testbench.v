/* **********************************************************************************
 *  MOSAIX                                                                          *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                      *
 *                                                                                  *
 *  History:                                                                        *
 *  2023/08/07 Piotr Dorosz    : Created sanity check testbench                     *
 *                                                                                  *
 ***********************************************************************************/

`timescale 1 fs / 1 fs

module testbench;

  parameter ClkPeriod40 = 25_000_000;
  reg clk40;

  half_lec DUT (
      .top1_bottom0_i(),
      .data_i(),
      .data_o(),
      .data_o_n(),
      .clk40fsm_i(),
      .clk40_i(),
      .clk80_i(),
      .clk160_i(),
      .clk320_i(),
      .rst_i(),
      .pm_clk_i(),
      .pm_wr_i(),
      .pm_rd_o(),
      .sc_clk_i(),
      .sc_wr_i(),
      .sc_rd_o()
  );

  always #(ClkPeriod40 / 2) clk40 = !clk40;

  initial begin
    #1us;
    $display("Test PASSED");
    $finish;
  end
endmodule
