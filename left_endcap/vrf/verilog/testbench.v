/* **********************************************************************************
 *  MOSAIX                                                                          *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                      *
 *                                                                                  *
 *  History:                                                                        *
 *  2023/08/07 Piotr Dorosz    : Created compilation check testbench                     *
 *                                                                                  *
 ***********************************************************************************/

`timescale 1 fs / 1 fs

module testbench;

  parameter ClkPeriod40 = 25_000_000;
  reg clk40, clk80, clk160, clk320, clk5G12, clk10G24;
  wire clk320_n;
  assign clk320_n = !clk320;
  reg clk160sr;
  reg rst;
  wire rst_b, rst_b_n;
  assign rst_b   = !rst;
  assign rst_b_n = rst;
  wire [143:0] data_from_rsu, data_from_rsu_n;
  assign data_from_rsu_n = ~data_from_rsu;
  wire [7:0] data_off_chip;
  wire [7:0] data_off_chip_n;

  reg tb_PMWR_p, tb_PMWR_n;
  wire tb_PMRD_p, tb_PMRD_n;
  reg tb_SYNC_p, tb_SYNC_n;
  reg tb_SCWR_p, tb_SCWR_n;
  wire tb_SCRD_p, tb_SCRD_n;
  wire [3:0] tb_t_sbb_addr_p, tb_t_sbb_addr_n;
  wire tb_t_sbb_clk_p, tb_t_sbb_clk_n;
  wire tb_t_sbb_rst_bar_p, tb_t_sbb_rst_bar_n;
  wire tb_t_sbb_sync_p, tb_t_sbb_sync_n;
  wire tb_t_sbb_scclk_p, tb_t_sbb_scclk_n;
  wire tb_t_sbb_scwr_p, tb_t_sbb_scwr_n;
  reg tb_t_sbb_scrd_p, tb_t_sbb_scrd_n;
  wire tb_t_sbb_pmclk_p, tb_t_sbb_pmclk_n;
  wire tb_t_sbb_pmrstb_p, tb_t_sbb_pmrstb_n;
  wire tb_t_sbb_pmwr_p, tb_t_sbb_pmwr_n;
  reg tb_t_sbb_pmrd_p, tb_t_sbb_pmrd_n;
  wire [3:0] tb_b_sbb_addr_p, tb_b_sbb_addr_n;
  wire tb_b_sbb_clk_p, tb_b_sbb_clk_n;
  wire tb_b_sbb_rst_bar_p, tb_b_sbb_rst_bar_n;
  wire tb_b_sbb_sync_p, tb_b_sbb_sync_n;
  wire tb_b_sbb_scclk_p, tb_b_sbb_scclk_n;
  wire tb_b_sbb_scwr_p, tb_b_sbb_scwr_n;
  reg tb_b_sbb_scrd_p, tb_b_sbb_scrd_n;
  wire tb_b_sbb_pmclk_p, tb_b_sbb_pmclk_n;
  wire tb_b_sbb_pmrstb_p, tb_b_sbb_pmrstb_n;
  wire tb_b_sbb_pmwr_p, tb_b_sbb_pmwr_n;
  reg tb_b_sbb_pmrd_p, tb_b_sbb_pmrd_n;

  reg data_for_man_enc;
  always @(*) begin
    tb_PMWR_n <= ~tb_PMWR_p;
    tb_SCWR_n <= ~tb_SCWR_p;
    tb_SYNC_n <= ~tb_SYNC_p;
    tb_t_sbb_scrd_n <= ~tb_t_sbb_scrd_p;
    tb_t_sbb_pmrd_n <= ~tb_t_sbb_pmrd_p;
    tb_b_sbb_scrd_n <= ~tb_b_sbb_scrd_p;
    tb_b_sbb_pmrd_n <= ~tb_b_sbb_pmrd_p;

    tb_SCWR_p <= #data_for_man_enc ^clk40;
    tb_PMWR_p <= #data_for_man_enc ^clk40;
  end

  always @(posedge clk40) begin
    if (rst) begin
      data_for_man_enc <= 0;
    end else begin
      data_for_man_enc <= ~data_for_man_enc;
    end
  end

`ifdef LECFP
  lecfp
`elsif LEC
  lec
`else
`endif
  dut (
      .HSDATATOP_p_o(data_off_chip[7:4]),
      .HSDATATOP_n_o(data_off_chip_n[7:4]),
      .PMWR_p_i(tb_PMWR_p),
      .PMWR_n_i(tb_PMWR_n),
      .PMRD_p_o(tb_PMRD_p),
      .PMRD_n_o(tb_PMRD_n),
      .GCLK_p_i(clk320),
      .GCLK_n_i(clk320_n),
      .GRSTB_p_i(rst_b),
      .GRSTB_n_i(rst_b_n),
      .SYNC_p_i(tb_SYNC_p),
      .SYNC_n_i(tb_SYNC_n),
      .SCWR_p_i(tb_SCWR_p),
      .SCWR_n_i(tb_SCWR_n),
      .SCRD_p_o(tb_SCRD_p),
      .SCRD_n_o(tb_SCRD_n),
      .HSDATABOT_p_o(data_off_chip[3:0]),
      .HSDATABOT_n_o(data_off_chip_n[3:0]),

      // top mosaix connections
      .t_sbb_addr_p_o(tb_t_sbb_addr_p),
      .t_sbb_addr_n_o(tb_t_sbb_addr_n),
      .t_sbb_clk_p_o(tb_t_sbb_clk_p),
      .t_sbb_clk_n_o(tb_t_sbb_clk_n),
      .t_sbb_rst_bar_p_o(tb_t_sbb_rst_bar_p),
      .t_sbb_rst_bar_n_o(tb_t_sbb_rst_bar_n),
      .t_sbb_sync_p_o(tb_t_sbb_sync_p),
      .t_sbb_sync_n_o(tb_t_sbb_sync_n),
      .t_sbb_scclk_p_o(tb_t_sbb_scclk_p),
      .t_sbb_scclk_n_o(tb_t_sbb_scclk_n),
      .t_sbb_scwr_p_o(tb_t_sbb_scwr_p),
      .t_sbb_scwr_n_o(tb_t_sbb_scwr_n),
      .t_sbb_scrd_p_i(tb_t_sbb_scrd_p),
      .t_sbb_scrd_n_i(tb_t_sbb_scrd_n),
      .t_sbb_tx_data_p_i(data_from_rsu[143:72]),
      .t_sbb_tx_data_n_i(data_from_rsu_n[143:72]),
      .t_sbb_pmclk_p_o(tb_t_sbb_pmclk_p),
      .t_sbb_pmclk_n_o(tb_t_sbb_pmclk_n),
      .t_sbb_pmrstb_p_o(tb_t_sbb_pmrstb_p),
      .t_sbb_pmrstb_n_o(tb_t_sbb_pmrstb_n),
      .t_sbb_pmwr_p_o(tb_t_sbb_pmwr_p),
      .t_sbb_pmwr_n_o(tb_t_sbb_pmwr_n),
      .t_sbb_pmrd_p_i(tb_t_sbb_pmrd_p),
      .t_sbb_pmrd_n_i(tb_t_sbb_pmrd_n),

      // bottom mosaix connections
      .b_sbb_addr_p_o(tb_b_sbb_addr_p),
      .b_sbb_addr_n_o(tb_b_sbb_addr_n),
      .b_sbb_clk_p_o(tb_b_sbb_clk_p),
      .b_sbb_clk_n_o(tb_b_sbb_clk_n),
      .b_sbb_rst_bar_p_o(tb_b_sbb_rst_bar_p),
      .b_sbb_rst_bar_n_o(tb_b_sbb_rst_bar_n),
      .b_sbb_sync_p_o(tb_b_sbb_sync_p),
      .b_sbb_sync_n_o(tb_b_sbb_sync_n),
      .b_sbb_scclk_p_o(tb_b_sbb_scclk_p),
      .b_sbb_scclk_n_o(tb_b_sbb_scclk_n),
      .b_sbb_scwr_p_o(tb_b_sbb_scwr_p),
      .b_sbb_scwr_n_o(tb_b_sbb_scwr_n),
      .b_sbb_scrd_p_i(tb_b_sbb_scrd_p),
      .b_sbb_scrd_n_i(tb_b_sbb_scrd_n),
      .b_sbb_tx_data_p_i(data_from_rsu[71:0]),
      .b_sbb_tx_data_n_i(data_from_rsu_n[71:0]),
      .b_sbb_pmclk_p_o(tb_b_sbb_pmclk_p),
      .b_sbb_pmclk_n_o(tb_b_sbb_pmclk_n),
      .b_sbb_pmrstb_p_o(tb_b_sbb_pmrstb_p),
      .b_sbb_pmrstb_n_o(tb_b_sbb_pmrstb_n),
      .b_sbb_pmwr_p_o(tb_b_sbb_pmwr_p),
      .b_sbb_pmwr_n_o(tb_b_sbb_pmwr_n),
      .b_sbb_pmrd_p_i(tb_b_sbb_pmrd_p),
      .b_sbb_pmrd_n_i(tb_b_sbb_pmrd_n)
  );

  always #(ClkPeriod40 / 2) clk40 = !clk40;
  always #(ClkPeriod40 / 16) clk320 = !clk320;

  initial begin

    tb_SYNC_p = 1;
    tb_t_sbb_scrd_p = 1;
    tb_t_sbb_pmrd_p = 1;
    tb_b_sbb_scrd_p = 1;
    tb_b_sbb_pmrd_p = 1;

    // data
    clk40 = 0;  // when starts from "1", pll in gwt-psi does not start (to be investigated)
    clk320 = 0;

    rst = 1;

    tb_t_sbb_scrd_p = 0;
    tb_b_sbb_scrd_p = 0;

    #3000ns;
    rst = 0;

    #1us;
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
