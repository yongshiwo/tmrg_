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
**  2023/06/05 Pedro Leitao    : Created                                       *
**                                                                             *
********************************************************************************/

// verilog_lint: waive-start parameter-name-style
// verilog_lint: waive-start module-parameter

`timescale 1ps / 1ps

module fifo_wrapper #(
    parameter width = 16,
    parameter depth = 128,
    parameter ae_level = 1,
    parameter af_level = 1,
    parameter err_mode = 0,
    parameter rst_mode = 0
) (
    input wire clk,
    input wire rst_i,
    input wire push_req_n,
    input wire pop_req_n,
    input wire [width-1 : 0] data_in,
    output wire empty,
    output wire almost_empty,
    output wire half_full,
    output wire almost_full,
    output wire full,
    output wire error,
    output wire [width-1 : 0] data_out
);
  // tmrg default do_not_triplicate

  wire rst_n = ~rst_i;

  scfifo #(
      .FIFO_DEPTH(depth),
      .BIT_WIDTH (width)
  ) scfifo_inst (
      .clk     (clk),
      .clk_nt  (clk),          // TODO: add a seperate input wire to the wrapper for the clk_nt
      .rst_n   (rst_n),
      .data_in (data_in),
      .read_en (~pop_req_n),
      .write_en(~push_req_n),
      .data_out(data_out),
      .empty   (empty),
      .afull   (almost_full),
      .full    (full),
      .error   (error)
  );
  assign almost_empty = empty;

endmodule
