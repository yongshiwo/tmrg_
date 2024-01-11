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



module fifo_wrapper #(
    parameter width = 17,
    parameter width_ctr = 2,
    parameter depth = 160,
    parameter ae_level = 1,
    parameter af_level = 1,
    parameter err_mode = 0,
    parameter rst_mode = 0
) (
    input wire clk_t_i,
    input wire clk_b_i,  // non-triplicated clock (will be used in the non-tmr RAM)
    input wire rst_i,
    input wire push_req_n,
    input wire pop_req_n,
    input wire [width-1 : 0] data_in,
    output wire empty,
    output wire almost_full,
    output wire full,
    output wire error,
    output wire [width-1 : 0] data_out
);
  // tmrg default triplicate
  // tmrg do_not_triplicate clk_b_i

  wire rst_n = ~rst_i;

  scfifo #(
      .FIFO_DEPTH(depth),
      //    .BIT_WIDTH (width-width_ctr),
      .BIT_WIDTH (width),
      .AFULL_CNT (depth - 1)
      //.BIT_WIDTH_CTR (width_ctr)
  ) scfifo_inst (
      .clk_t   (clk_t_i),
      .clk_b   (clk_b_i),
      .rst_n   (rst_n),
      .data_in (data_in),
      // .wr_data_loc_in (data_in[width-1:2]),
      // .wr_data_ctr_in (data_in[1:0]),
      .read_en (~pop_req_n),
      .write_en(~push_req_n),
      .data_out(data_out),
      //.rd_data_loc_out(data_out[width-1:2]),
      //.rd_data_ctr_out(data_out[1:0]),
      .empty   (empty),
      .afull   (almost_full),
      .full    (full),
      .error   (error)
  );

endmodule
