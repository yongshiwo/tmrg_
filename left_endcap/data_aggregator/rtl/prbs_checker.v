/* **********************************************************************************
 *  MOSAIX                                                                          *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                     *
 *                                                                                  *
 *  History:                                                                        *
 *  2023/06/20 Piotr Dorosz    : Created                                            *
 ** ********************************************************************************/

module prbs_checker (
    input wire clk_i,
    input wire rst_i,
    input wire ch0_data_i,
    input wire ch1_data_i,
    input wire ch2_data_i,
    input wire ch3_data_i,
    input wire [3:0] prbs_cnt_i,
    input wire prbs_mode_i,
    input wire [3:0] prbs_on_i,
    output wire [3:0] prbs_valid_o,
    output wire [3:0] prbs_error_o
);

  prbs_check_channel prbs_check0 (
      .clk_i(clk_i),
      .rst_i(rst_i),
      .data_i(ch0_data_i),
      .prbs_cnt_i(prbs_cnt_i),
      .prbs_mode_i(prbs_mode_i),
      .prbs_on_i(prbs_on_i[0]),
      .prbs_valid_o(prbs_valid_o[0]),
      .prbs_error_o(prbs_error_o[0])
  );

  prbs_check_channel prbs_check1 (
      .clk_i(clk_i),
      .rst_i(rst_i),
      .data_i(ch1_data_i),
      .prbs_cnt_i(prbs_cnt_i),
      .prbs_mode_i(prbs_mode_i),
      .prbs_on_i(prbs_on_i[1]),
      .prbs_valid_o(prbs_valid_o[1]),
      .prbs_error_o(prbs_error_o[1])
  );

  prbs_check_channel prbs_check2 (
      .clk_i(clk_i),
      .rst_i(rst_i),
      .data_i(ch2_data_i),
      .prbs_cnt_i(prbs_cnt_i),
      .prbs_mode_i(prbs_mode_i),
      .prbs_on_i(prbs_on_i[2]),
      .prbs_valid_o(prbs_valid_o[2]),
      .prbs_error_o(prbs_error_o[2])
  );

  prbs_check_channel prbs_check3 (
      .clk_i(clk_i),
      .rst_i(rst_i),
      .data_i(ch3_data_i),
      .prbs_cnt_i(prbs_cnt_i),
      .prbs_mode_i(prbs_mode_i),
      .prbs_on_i(prbs_on_i[3]),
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
  reg [3:0] prbs_error;
  reg [3:0] prbs_valid;

  assign prbs_error_o = prbs_error;

  always @(posedge clk_i) begin
    if (rst_i) data <= #1{8{1'b0}};
    else data <= #1 data_next;
  end

  always @(negedge clk_i) begin
    if (prbs_on_i && (data == 8'hFF)) start_cnt <= #1 1;
  end

  always @(*) begin
    data_next = {data[6:0], data_i};
  end

  always @(negedge clk_i) begin
    if (rst_i) begin
      cnt <= #1 0;
      prbs_valid <= #1 0;
      start_cnt <= #1 0;
      prbs_error <= #1 0;
      prbs_cnt <= #1 0;
      data_store <= #1 0;
      next_prbs_tmp <= #1 8'hFF;
    end else if (start_cnt) begin
      if (!cnt) begin
        if (prbs_cnt == prbs_cnt_i) prbs_valid = 1;
        cnt <= #1 cnt + 1;
        prbs_cnt <= #1 prbs_cnt + 1;
        data_store <= #1 data;
        if (data != next_prbs_tmp) prbs_error <= #1 1;
      end else if (cnt < 7) begin
        cnt <= #1 cnt + 1;
      end else begin
        cnt <= #1 0;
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
