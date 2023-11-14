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
`timescale 1ps / 1ps
module lec_pads_interfaces (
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

    output wire PMWR_o,
    input  wire PMRD_i,
    output wire GCLK_o,
    output wire GRSTB_o,
    output wire SCWR_o,
    input  wire SCRD_i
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

endmodule
