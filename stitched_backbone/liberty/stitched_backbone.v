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
**  2023/08/18 Pedro Leitao    : Created                                       *
**  2023/08/18 Pedro Leitao    : hand-written for draft impl                   *
**                                                                             *
********************************************************************************/
// verilog_lint: waive-start module-filename
// verilog_lint: waive-start macro-name-style

`timescale 1ps / 1ps `celldefine
module sbb_tx_s2d (
    input  wire diff_p_i,
    input  wire diff_n_i,
    output wire se_o
);
  assign #(1: 2: 3) se_o = diff_p_i == ~diff_n_i ? diff_p_i : 1'bx;
endmodule
`endcelldefine `celldefine
module sbb_rx_d2s (
    input  wire se_i,
    output wire diff_p_o,
    output wire diff_n_o
);
  assign #(1: 2: 3) diff_p_o = se_i;
  assign #(1: 2: 3) diff_n_o = ~se_i;
endmodule
`endcelldefine `celldefine
module sbb_buf_d2d (
    input  wire diff_p_i,
    input  wire diff_n_i,
    output wire diff_p_o,
    output wire diff_n_o
);
  assign #(1: 2: 3) diff_p_o = diff_p_i;
  assign #(1: 2: 3) diff_n_o = diff_n_i;
endmodule
`endcelldefine
