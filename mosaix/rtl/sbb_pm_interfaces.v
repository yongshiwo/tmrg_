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
**  2023/08/03 Pedro Leitao    : Created                                       *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps
module sbb_pm_interfaces (
    input  wire [4:0] sbb_addr_p_i,
    input  wire [4:0] sbb_addr_n_i,
    output wire [4:0] sbb_addr_o,

    input  wire sbb_pmclk_p_i,
    input  wire sbb_pmclk_n_i,
    output wire sbb_pmclk_o,

    input  wire sbb_pmrstb_p_i,
    input  wire sbb_pmrstb_n_i,
    output wire sbb_pmrstb_o,

    input  wire sbb_pmwr_p_i,
    input  wire sbb_pmwr_n_i,
    output wire sbb_pmwr_o,

    input  wire sbb_pmrd_i,
    output wire sbb_pmrd_p_o,
    output wire sbb_pmrd_n_o,

    inout wire ibias_io,
    input wire [4:0] sbb_tx_cal_i,
    input wire [NBuffers-1:0] en_i  // d2s or s2d enable
);

  sbb_rx_wrapper sbb_addr_0_inst (
      .diff_p_i(sbb_addr_p_i[0]),
      .diff_n_i(sbb_addr_n_i[0]),
      .se_o(sbb_addr_o[0])
  );
  sbb_rx_wrapper sbb_addr_1_inst (
      .diff_p_i(sbb_addr_p_i[1]),
      .diff_n_i(sbb_addr_n_i[1]),
      .se_o(sbb_addr_o[1])
  );
  sbb_rx_wrapper sbb_addr_2_inst (
      .diff_p_i(sbb_addr_p_i[2]),
      .diff_n_i(sbb_addr_n_i[2]),
      .se_o(sbb_addr_o[2])
  );
  sbb_rx_wrapper sbb_addr_3_inst (
      .diff_p_i(sbb_addr_p_i[3]),
      .diff_n_i(sbb_addr_n_i[3]),
      .se_o(sbb_addr_o[3])
  );
  sbb_rx_wrapper sbb_addr_4_inst (
      .diff_p_i(sbb_addr_p_i[4]),
      .diff_n_i(sbb_addr_n_i[4]),
      .se_o(sbb_addr_o[4])
  );
  sbb_rx_wrapper sbb_pmclk_inst (
      .diff_p_i(sbb_pmclk_p_i),
      .diff_n_i(sbb_pmclk_n_i),
      .se_o(sbb_pmclk_o)
  );
  sbb_rx_wrapper sbb_pmrstb_inst (
      .diff_p_i(sbb_pmrstb_p_i),
      .diff_n_i(sbb_pmrstb_n_i),
      .se_o(sbb_pmrstb_o)
  );
  sbb_rx_wrapper sbb_pmwr_inst (
      .diff_p_i(sbb_pmwr_p_i),
      .diff_n_i(sbb_pmwr_n_i),
      .se_o(sbb_pmwr_o)
  );
  sbb_tx_wrapper sbb_pmrd_inst (
      .se_i(sbb_pmrd_i),
      .diff_p_o(sbb_pmrd_p_o),
      .diff_n_o(sbb_pmrd_n_o)
  );

endmodule
