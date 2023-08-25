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
**                                                                             *
********************************************************************************/
`timescale 1ps / 1ps

module prbs_checker (
    input wire clk_i,
    input wire rst_i,
    input wire ch0_data_i,
    input wire ch1_data_i,
    input wire ch2_data_i,
    input wire ch3_data_i,
    input wire [3:0] prbs_cnt_i,
    input wire prbs_mode_i,
    input wire prbs_on_i,
    output wire [3:0] prbs_valid_o,
    output wire [3:0] prbs_error_o
);

  prbs_check_channel prbs_check0 (
      .clk_i(clk_i),
      .rst_i(rst_i),
      .data_i(ch0_data_i),
      .prbs_cnt_i(prbs_cnt_i),
      .prbs_mode_i(prbs_mode_i),
      .prbs_on_i(prbs_on_i),
      .prbs_valid_o(prbs_valid_o[0]),
      .prbs_error_o(prbs_error_o[0])
  );

  prbs_check_channel prbs_check1 (
      .clk_i(clk_i),
      .rst_i(rst_i),
      .data_i(ch1_data_i),
      .prbs_cnt_i(prbs_cnt_i),
      .prbs_mode_i(prbs_mode_i),
      .prbs_on_i(prbs_on_i),
      .prbs_valid_o(prbs_valid_o[1]),
      .prbs_error_o(prbs_error_o[1])
  );

  prbs_check_channel prbs_check2 (
      .clk_i(clk_i),
      .rst_i(rst_i),
      .data_i(ch2_data_i),
      .prbs_cnt_i(prbs_cnt_i),
      .prbs_mode_i(prbs_mode_i),
      .prbs_on_i(prbs_on_i),
      .prbs_valid_o(prbs_valid_o[2]),
      .prbs_error_o(prbs_error_o[2])
  );

  prbs_check_channel prbs_check3 (
      .clk_i(clk_i),
      .rst_i(rst_i),
      .data_i(ch3_data_i),
      .prbs_cnt_i(prbs_cnt_i),
      .prbs_mode_i(prbs_mode_i),
      .prbs_on_i(prbs_on_i),
      .prbs_valid_o(prbs_valid_o[3]),
      .prbs_error_o(prbs_error_o[3])
  );

endmodule

module prbs_check_channel (
    input wire clk_i,
    input wire rst_i,
    input wire data_i,
    input wire [3:0] prbs_cnt_i,
    input wire prbs_mode_i,
    input wire prbs_on_i,
    output wire prbs_valid_o,
    output wire prbs_error_o
);

  reg [7:0] data, data_next, data_store, next_prbs_tmp;
  reg start_cnt;
  reg [2:0] cnt;
  reg [3:0] prbs_cnt;
  reg prbs_error;
  reg prbs_valid;

  assign prbs_error_o = prbs_error;

  always @(posedge clk_i) begin
    if (rst_i) data <= #1{8{1'b0}};
    else data <= #1 data_next;
  end

  always @(negedge clk_i) begin
    if (prbs_on_i && (data == 8'hFF)) start_cnt <= #1 1'b1;
  end

  always @(*) begin
    data_next = {data[6:0], data_i};
  end

  always @(negedge clk_i) begin
    if (rst_i) begin
      cnt <= #1 3'd0;
      prbs_valid <= #1 1'b0;
      start_cnt <= #1 1'b0;
      prbs_error <= #1 1'b0;
      prbs_cnt <= #1 4'd0;
      data_store <= #1 8'd0;
      next_prbs_tmp <= #1 8'hFF;
    end else if (start_cnt) begin
      if (!cnt) begin
        if (prbs_cnt == prbs_cnt_i) prbs_valid <= #1 1'b1;
        cnt <= #1 cnt + 1'b1;
        prbs_cnt <= #1 prbs_cnt + 1'b1;
        data_store <= #1 data;
        if (data != next_prbs_tmp) prbs_error <= #1 1'b1;
      end else if (cnt < 7) begin
        cnt <= #1 cnt + 1'b1;
      end else begin
        cnt <= #1 3'd0;
        next_prbs_tmp <= #1 next_prbs(data_store);
      end
    end
  end

  assign prbs_valid_o = prbs_valid;

  function static [7:0] next_prbs;  // prbs word generator
    input [7:0] prbs_i;
    begin
      next_prbs = {prbs_i[6:0], prbs_i[7] ^ prbs_i[5] ^ prbs_i[4] ^ prbs_i[3]};
    end
  endfunction

endmodule
