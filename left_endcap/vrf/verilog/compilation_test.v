/* **********************************************************************************
 *  MOSAIX                                                                          *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                      *
 *                                                                                  *
 *  History:                                                                        *
 *  2023/08/07 Piotr Dorosz    : Created compilation check testbench                     *
 *                                                                                  *
 ***********************************************************************************/

`timescale 1 ps / 1 ps

module compilation_test;

`ifdef TMR

`else
  lec_core dut (
      .HSDATATOP_p_o(),
      .HSDATATOP_n_o(),
      .PMWR_p_i(),
      .PMWR_n_i(),
      .PMRD_p_o(),
      .PMRD_n_o(),
      .GCLK_p_i(),
      .GCLK_n_i(),
      .GRSTB_p_i(),
      .GRSTB_n_i(),
      .SYNC_p_i(),
      .SYNC_n_i(),
      .SCWR_p_i(),
      .SCWR_n_i(),
      .SCRD_p_o(),
      .SCRD_n_o(),
      .HSDATABOT_p_o(),
      .HSDATABOT_n_o(),

      // top mosaix connections
      .t_sbb_addr_p_o(),
      .t_sbb_addr_n_o(),
      .t_sbb_clk_p_o(),
      .t_sbb_clk_n_o(),
      .t_sbb_rst_bar_p_o(),
      .t_sbb_rst_bar_n_o(),
      .t_sbb_sync_p_o(),
      .t_sbb_sync_n_o(),
      .t_sbb_scclk_p_o(),
      .t_sbb_scclk_n_o(),
      .t_sbb_scwr_p_o(),
      .t_sbb_scwr_n_o(),
      .t_sbb_scrd_p_i(),
      .t_sbb_scrd_n_i(),
      .t_sbb_tx_data_p_i(),
      .t_sbb_tx_data_n_i(),
      .t_sbb_pmclk_p_o(),
      .t_sbb_pmclk_n_o(),
      .t_sbb_pmrstb_p_o(),
      .t_sbb_pmrstb_n_o(),
      .t_sbb_pmwr_p_o(),
      .t_sbb_pmwr_n_o(),
      .t_sbb_pmrd_p_i(),
      .t_sbb_pmrd_n_i(),

      // bottom mosaix connections
      .b_sbb_addr_p_o(),
      .b_sbb_addr_n_o(),
      .b_sbb_clk_p_o(),
      .b_sbb_clk_n_o(),
      .b_sbb_rst_bar_p_o(),
      .b_sbb_rst_bar_n_o(),
      .b_sbb_sync_p_o(),
      .b_sbb_sync_n_o(),
      .b_sbb_scclk_p_o(),
      .b_sbb_scclk_n_o(),
      .b_sbb_scwr_p_o(),
      .b_sbb_scwr_n_o(),
      .b_sbb_scrd_p_i(),
      .b_sbb_scrd_n_i(),
      .b_sbb_tx_data_p_i(),
      .b_sbb_tx_data_n_i(),
      .b_sbb_pmclk_p_o(),
      .b_sbb_pmclk_n_o(),
      .b_sbb_pmrstb_p_o(),
      .b_sbb_pmrstb_n_o(),
      .b_sbb_pmwr_p_o(),
      .b_sbb_pmwr_n_o(),
      .b_sbb_pmrd_p_i(),
      .b_sbb_pmrd_n_i()
  );
`endif

  initial begin
    $display("Test PASSED");
    $finish;
  end

  // - - - - - - - - - - - - Timing annotation section - - - - - - - - - - - - -
`ifdef NETLIST
  initial
`ifdef TMR
  $sdf_annotate("lecTMR.sdf", dutTMR,, "sdf.log", "MINIMUM");
`else
  $sdf_annotate("lec.sdf", dut,, "sdf.log", "MINIMUM");
`endif
`endif

  // - - - - - - - - - - - - - - - VCD section - - - - - - - - - - - - - - - - -
`ifdef VCD
`ifdef TMR
  initial begin
    $dumpfile("lecTMR.vcd");
    $dumpvars(0, lecTMR);
  end
`else
  initial begin
    $dumpfile("lec.vcd");
    $dumpvars(0, lec);
  end
`endif
`endif

endmodule
