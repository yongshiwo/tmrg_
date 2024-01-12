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
**  2023/06/20 Piotr Dorosz    : Created                                       *
**  2024/01/11 Piotr Dorosz    : Removed phase generator                       *
**                                                                             *
********************************************************************************/

module data_aggregator (
    // Clocks inputs:
    input         clk_40_i,
    input         clk_80_i,
    input         clk_160_i,
    input  [23:0] data_i,
    output [95:0] data_o,

    input         prbs_rst_i,
    input  [ 3:0] prbs_cnt_i,
    input  [23:0] prbs_on_i,
    output [23:0] prbs_error_o,
    output [23:0] prbs_valid_o
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default triplicate
  // tmrg do_not_triplicate data_i
  // tmrg do_not_triplicate clk_40_i clk40
  // tmrg do_not_triplicate clk_80_i clk80
  // tmrg do_not_triplicate clk_160_i clk160
  // -------------------------------------------------------------------------- //

  wire [5:0] clk40;
  wire [5:0] clk80;
  wire [5:0] clk160;
  assign clk40  = {6{clk_40_i}};
  assign clk80  = {6{clk_80_i}};
  assign clk160 = {6{clk_160_i}};

  // verilog_lint: waive-start unpacked-dimensions-range-ordering

  // data signal definitions
  wire [3:0] data_lr_in[5:0];
  assign data_lr_in[5] = data_i[23:20];
  assign data_lr_in[4] = data_i[19:16];
  assign data_lr_in[3] = data_i[15:12];
  assign data_lr_in[2] = data_i[11:8];
  assign data_lr_in[1] = data_i[7:4];
  assign data_lr_in[0] = data_i[3:0];

  wire [15:0] data_lr_out[5:0];
  assign data_o[95:80] = data_lr_out[5];
  assign data_o[79:64] = data_lr_out[4];
  assign data_o[63:48] = data_lr_out[3];
  assign data_o[47:32] = data_lr_out[2];
  assign data_o[31:16] = data_lr_out[1];
  assign data_o[15:0]  = data_lr_out[0];

  wire [3:0] prbs_error[5:0];
  assign prbs_error_o[23:20] = prbs_error[5];
  assign prbs_error_o[19:16] = prbs_error[4];
  assign prbs_error_o[15:12] = prbs_error[3];
  assign prbs_error_o[11:8]  = prbs_error[2];
  assign prbs_error_o[7:4]   = prbs_error[1];
  assign prbs_error_o[3:0]   = prbs_error[0];

  wire [3:0] prbs_valid[5:0];
  assign prbs_valid_o[23:20] = prbs_valid[5];
  assign prbs_valid_o[19:16] = prbs_valid[4];
  assign prbs_valid_o[15:12] = prbs_valid[3];
  assign prbs_valid_o[11:8]  = prbs_valid[2];
  assign prbs_valid_o[7:4]   = prbs_valid[1];
  assign prbs_valid_o[3:0]   = prbs_valid[0];

  wire [3:0] prbs_on[5:0];
  assign prbs_on[5] = prbs_on_i[23:20];
  assign prbs_on[4] = prbs_on_i[19:16];
  assign prbs_on[3] = prbs_on_i[15:12];
  assign prbs_on[2] = prbs_on_i[11:8];
  assign prbs_on[1] = prbs_on_i[7:4];
  assign prbs_on[0] = prbs_on_i[3:0];

  genvar i;
  generate
    for (i = 0; i < 6; i = i + 1) begin : gen_lr
      line_receiver line_receiver (
          .clk_40_i(clk40[i]),
          .clk_80_i(clk80[i]),
          .clk_160_i(clk160[i]),
          .data_i(data_lr_in[i]),
          .data_o(data_lr_out[i]),
          .prbs_rst_i(prbs_rst_i),
          .prbs_cnt_i(prbs_cnt_i),
          .prbs_on_i(prbs_on[i]),
          .prbs_error_o(prbs_error[i]),
          .prbs_valid_o(prbs_valid[i])
      );
    end
  endgenerate

endmodule
