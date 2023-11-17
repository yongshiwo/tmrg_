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
**  2023/11/14 Piotr Dorosz    : Created                                       *
**                                                                             *
********************************************************************************/
module lec_sbb_interfaces_wrapper (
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

  lec_sbb_interfaces lec_sbb_interfaces (
      //DIFF top
      .t_sbb_clk_p_o(t_sbb_clk_p_o),
      .t_sbb_clk_n_o(t_sbb_clk_n_o),
      .t_sbb_tx_data_p_i(t_sbb_tx_data_p_i),
      .t_sbb_tx_data_n_i(t_sbb_tx_data_n_i),
      .t_sbb_scclk_p_o(t_sbb_scclk_p_o),
      .t_sbb_scclk_n_o(t_sbb_scclk_n_o),
      .t_sbb_scwr_p_o(t_sbb_scwr_p_o),
      .t_sbb_scwr_n_o(t_sbb_scwr_n_o),
      .t_sbb_scrd_p_i(t_sbb_scrd_p_i),
      .t_sbb_scrd_n_i(t_sbb_scrd_n_i),
      .t_sbb_pmclk_p_o(t_sbb_pmclk_p_o),
      .t_sbb_pmclk_n_o(t_sbb_pmclk_n_o),
      .t_sbb_pmwr_p_o(t_sbb_pmwr_p_o),
      .t_sbb_pmwr_n_o(t_sbb_pmwr_n_o),
      .t_sbb_pmrd_p_i(t_sbb_pmrd_p_i),
      .t_sbb_pmrd_n_i(t_sbb_pmrd_n_i),

      //DIFF bottom
      .b_sbb_clk_p_o(b_sbb_clk_p_o),
      .b_sbb_clk_n_o(b_sbb_clk_n_o),
      .b_sbb_tx_data_p_i(b_sbb_tx_data_p_i),
      .b_sbb_tx_data_n_i(b_sbb_tx_data_n_i),
      .b_sbb_scclk_p_o(b_sbb_scclk_p_o),
      .b_sbb_scclk_n_o(b_sbb_scclk_n_o),
      .b_sbb_scwr_p_o(b_sbb_scwr_p_o),
      .b_sbb_scwr_n_o(b_sbb_scwr_n_o),
      .b_sbb_scrd_p_i(b_sbb_scrd_p_i),
      .b_sbb_scrd_n_i(b_sbb_scrd_n_i),
      .b_sbb_pmclk_p_o(b_sbb_pmclk_p_o),
      .b_sbb_pmclk_n_o(b_sbb_pmclk_n_o),
      .b_sbb_pmwr_p_o(b_sbb_pmwr_p_o),
      .b_sbb_pmwr_n_o(b_sbb_pmwr_n_o),
      .b_sbb_pmrd_p_i(b_sbb_pmrd_p_i),
      .b_sbb_pmrd_n_i(b_sbb_pmrd_n_i),

      //SE control signals
      .sbb_clk_i(sbb_clk_i),
      // SE data
      .t_sbb_tx_data_o(t_sbb_tx_data_o),
      .b_sbb_tx_data_o(b_sbb_tx_data_o),
      //SE slow control
      .sbb_scclk_i(sbb_scclk_i),
      .sbb_scwr_i(sbb_scwr_i),
      .t_sbb_scrd_o(t_sbb_scrd_o),
      .b_sbb_scrd_o(b_sbb_scrd_o),
      .sbb_pmclk_i(sbb_pmclk_i),
      .sbb_pmwr_i(sbb_pmwr_i),
      .t_sbb_pmrd_o(t_sbb_pmrd_o),
      .b_sbb_pmrd_o(b_sbb_pmrd_o)
  );

endmodule
