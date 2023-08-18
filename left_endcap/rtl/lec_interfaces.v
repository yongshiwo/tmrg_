/*******************************************************************************
**  MOSAIX                                                                     *
**  Copyright (C) 2023 MOSAIX design team, CERN                                *
**  www.cern.ch/mosaix                                                         *
**                                                                             *
**  This IP block is free for HEP experiments and other scientific research    *
**  purposes. Commercial exploitation of a chip containing the IP is not       *
**  permitted.  You can not redistribute the IP without written permission     *
**  from the authors. Any modifications of the IP have to be communicated back *
**  to the authors. The use of the IP should be acknowledged in publications,  *
**  public presentations, user manual, and other documents.                    *
**                                                                             *
**  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
**  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
**  FOR A PARTICULAR PURPOSE.                                                  *
**                                                                             *
**                                                                             *
**  History:                                                                   *
**  2023/08/11 Piotr Dorosz    : Created                                       *
**                                                                             *
********************************************************************************/
`timescale 1ps / 1ps
module lec_interfaces (
    input  wire PMWR_p_i,
    input  wire PMWR_n_i,
    output wire PMRD_p_o,
    output wire PMRD_n_o,
    input  wire GCLK_p_i,
    input  wire GCLK_n_i,
    input  wire GRSTB_p_i,
    input  wire GRSTB_n_i,
    input  wire SCWR_p_i,
    input  wire SCWR_n_i,
    output wire SCRD_p_o,
    output wire SCRD_n_o,

    output wire        t_sbb_clk_p_o,      // 160 MHz clock, differential
    output wire        t_sbb_clk_n_o,      // 160 MHz clock, differential
    output wire        t_sbb_scclk_p_o,    // slow control clock, 2.5 MHz
    output wire        t_sbb_scclk_n_o,    // slow control clock, 2.5 MHz
    output wire        t_sbb_scwr_p_o,     // slow control write, 2.5 Mbps
    output wire        t_sbb_scwr_n_o,     // slow control write, 2.5 Mbps
    input  wire        t_sbb_scrd_p_i,     // slow control write
    input  wire        t_sbb_scrd_n_i,     // slow control write
    input  wire [71:0] t_sbb_tx_data_p_i,  // 72 160Mbps link
    input  wire [71:0] t_sbb_tx_data_n_i,  // 72 160Mbps link
    output wire        t_sbb_pmclk_p_o,    // 2.5 MHz clock
    output wire        t_sbb_pmclk_n_o,    // 2.5 MHz clock
    output wire        t_sbb_pmwr_p_o,     // slow control write, 2.5 Mbps
    output wire        t_sbb_pmwr_n_o,     // slow control write, 2.5 Mbps
    input  wire        t_sbb_pmrd_p_i,     // slow control read, 2.5 Mbps
    input  wire        t_sbb_pmrd_n_i,     // slow control read, 2.5 Mbps

    output wire        b_sbb_clk_p_o,      // 160 MHz clock, differential
    output wire        b_sbb_clk_n_o,      // 160 MHz clock, differential
    output wire        b_sbb_scclk_p_o,    // slow control clock, 2.5 MHz
    output wire        b_sbb_scclk_n_o,    // slow control clock, 2.5 MHz
    output wire        b_sbb_scwr_p_o,     // slow control write, 2.5 Mbps
    output wire        b_sbb_scwr_n_o,     // slow control write, 2.5 Mbps
    input  wire        b_sbb_scrd_p_i,     // slow control write
    input  wire        b_sbb_scrd_n_i,     // slow control write
    input  wire [71:0] b_sbb_tx_data_p_i,  // 72 160Mbps link
    input  wire [71:0] b_sbb_tx_data_n_i,  // 72 160Mbps link
    output wire        b_sbb_pmclk_p_o,    // 2.5 MHz clock
    output wire        b_sbb_pmclk_n_o,    // 2.5 MHz clock
    output wire        b_sbb_pmwr_p_o,     // slow control write, 2.5 Mbps
    output wire        b_sbb_pmwr_n_o,     // slow control write, 2.5 Mbps
    input  wire        b_sbb_pmrd_p_i,     // slow control read, 2.5 Mbps
    input  wire        b_sbb_pmrd_n_i,     // slow control read, 2.5 Mbps

    output wire PMWR_o,
    input  wire PMRD_i,
    output wire GCLK_o,
    output wire GRSTB_o,
    output wire SCWR_o,
    input  wire SCRD_i,

    input wire sbb_clk_i,
    output wire [71:0] t_sbb_tx_data_o,
    output wire [71:0] b_sbb_tx_data_o,
    input wire sbb_scclk_i,
    input wire sbb_scwr_i,
    output wire t_sbb_scrd_o,
    output wire b_sbb_scrd_o,
    input wire sbb_pmclk_i,
    input wire sbb_pmwr_i,
    output wire t_sbb_pmrd_o,
    output wire b_sbb_pmrd_o
);

  sbb_rx_wrapper PMWR_rx (
      .diff_p_i(PMWR_p_i),
      .diff_n_i(PMWR_n_i),
      .se_o(PMWR_o)
  );
  sbb_tx_wrapper PMRD_tx (
      .se_i(PMRD_i),
      .diff_p_o(PMRD_p_o),
      .diff_n_o(PMRD_n_o)
  );
  sbb_rx_wrapper GCLK_rx (
      .diff_p_i(GCLK_p_i),
      .diff_n_i(GCLK_n_i),
      .se_o(GCLK_o)
  );
  sbb_rx_wrapper GRSTB_rx (
      .diff_p_i(GRSTB_p_i),
      .diff_n_i(GRSTB_n_i),
      .se_o(GRSTB_o)
  );
  sbb_rx_wrapper SCWR_rx (
      .diff_p_i(SCWR_p_i),
      .diff_n_i(SCWR_n_i),
      .se_o(SCWR_o)
  );
  sbb_tx_wrapper SCRD_tx (
      .se_i(SCRD_i),
      .diff_p_o(SCRD_p_o),
      .diff_n_o(SCRD_n_o)
  );

  wire sbb_clk_p, sbb_clk_n;
  assign t_sbb_clk_p_o = sbb_clk_p;
  assign t_sbb_clk_n_o = sbb_clk_n;
  assign b_sbb_clk_p_o = sbb_clk_p;
  assign b_sbb_clk_n_o = sbb_clk_n;

  wire sbb_scclk_p, sbb_scclk_n;
  assign t_sbb_scclk_p_o = sbb_scclk_p;
  assign t_sbb_scclk_n_o = sbb_scclk_n;
  assign b_sbb_scclk_p_o = sbb_scclk_p;
  assign b_sbb_scclk_n_o = sbb_scclk_n;

  wire sbb_scwr_p, sbb_scwr_n;
  assign t_sbb_scwr_p_o = sbb_scwr_p;
  assign t_sbb_scwr_n_o = sbb_scwr_n;
  assign b_sbb_scwr_p_o = sbb_scwr_p;
  assign b_sbb_scwr_n_o = sbb_scwr_n;

  wire sbb_pmclk_p, sbb_pmclk_n;
  assign t_sbb_pmclk_p_o = sbb_pmclk_p;
  assign t_sbb_pmclk_n_o = sbb_pmclk_n;
  assign b_sbb_pmclk_p_o = sbb_pmclk_p;
  assign b_sbb_pmclk_n_o = sbb_pmclk_n;

  wire sbb_pmwr_p, sbb_pmwr_n;
  assign t_sbb_pmwr_p_o = sbb_pmwr_p;
  assign t_sbb_pmwr_n_o = sbb_pmwr_n;
  assign b_sbb_pmwr_p_o = sbb_pmwr_p;
  assign b_sbb_pmwr_n_o = sbb_pmwr_n;

  sbb_tx_wrapper sbb_clk_tx (
      .se_i(sbb_clk_i),
      .diff_p_o(sbb_clk_p),
      .diff_n_o(sbb_clk_n)
  );
  sbb_tx_wrapper sbb_scclk_tx (
      .se_i(sbb_scclk_i),
      .diff_p_o(sbb_scclk_p),
      .diff_n_o(sbb_scclk_n)
  );
  sbb_tx_wrapper sbb_scwr_tx (
      .se_i(sbb_scwr_i),
      .diff_p_o(sbb_scwr_p),
      .diff_n_o(sbb_scwr_n)
  );
  sbb_tx_wrapper sbb_pmclk_tx (
      .se_i(sbb_pmclk_i),
      .diff_p_o(sbb_pmclk_p),
      .diff_n_o(sbb_pmclk_n)
  );
  sbb_tx_wrapper sbb_pmwr_tx (
      .se_i(sbb_pmwr_i),
      .diff_p_o(sbb_pmwr_p),
      .diff_n_o(sbb_pmwr_n)
  );

  //TOP
  sbb_rx_wrapper t_sbb_scrd_rx (
      .diff_p_i(t_sbb_scrd_p_i),
      .diff_n_i(t_sbb_scrd_n_i),
      .se_o(t_sbb_scrd_o)
  );
  sbb_rx_wrapper t_sbb_pmrd_rx (
      .diff_p_i(t_sbb_pmrd_p_i),
      .diff_n_i(t_sbb_pmrd_n_i),
      .se_o(t_sbb_pmrd_o)
  );
  genvar i;
  generate
    for (i = 0; i < 72; i = i + 1) begin : g_t_sbb_tx_data
      sbb_rx_wrapper t_sbb_tx_data_rx (
          .diff_p_i(t_sbb_tx_data_p_i[i]),
          .diff_n_i(t_sbb_tx_data_n_i[i]),
          .se_o(t_sbb_tx_data_o[i])
      );
    end
  endgenerate

  //BOTTOM
  sbb_rx_wrapper b_sbb_scrd_rx (
      .diff_p_i(b_sbb_scrd_p_i),
      .diff_n_i(b_sbb_scrd_n_i),
      .se_o(b_sbb_scrd_o)
  );
  sbb_rx_wrapper b_sbb_pmrd_rx (
      .diff_p_i(b_sbb_pmrd_p_i),
      .diff_n_i(b_sbb_pmrd_n_i),
      .se_o(b_sbb_pmrd_o)
  );
  generate
    for (i = 0; i < 72; i = i + 1) begin : g_b_sbb_tx_data
      sbb_rx_wrapper b_sbb_tx_data_rx (
          .diff_p_i(b_sbb_tx_data_p_i[i]),
          .diff_n_i(b_sbb_tx_data_n_i[i]),
          .se_o(b_sbb_tx_data_o[i])
      );
    end
  endgenerate

endmodule
