/* **********************************************************************************
 *  MOSAIX                                                                          *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                      *
 *                                                                                  *
 *  History:                                                                        *
 *  2023/06/20 Piotr Dorosz    : Created (need to be verified and finished)         *
 ** ********************************************************************************/

module prbs_checker (
    input wire clk_i,
    input wire ch0_data_i,
    input wire ch1_data_i,
    input wire ch2_data_i,
    input wire ch3_data_i,
    input wire [3:0] prbs_cnt_i,
    input wire prbs_mode_i,
    input wire prbs_on_i,
    output wire [3:0] prbs_valid_o,
    output wire [3:0] prbs_error_cnt_o
);

  // needs to be carefully revised
  wire clk_gated;
  reg [7:0] data, data_next, next_prbs_tmp;
  reg start_cnt, data_avail;
  reg [2:0] cnt;
  reg [3:0] prbs_error_cnt;

  assign clk_gated = clk_i & prbs_on_i;
  assign prbs_error_cnt_o = prbs_error_cnt;

  always @* begin
    data_next = {data[6:0], ch0_data_i};
    next_prbs_tmp = next_prbs(data);
    if (!prbs_on_i) begin
      start_cnt = 0;
      cnt = 0;
      prbs_error_cnt = 0;
    end
  end

  always @(posedge clk_gated) begin
    data <= #1 data_next;
    if (data == next_prbs_tmp) start_cnt <= #1 1;
    if (start_cnt) cnt <= #1 cnt + 1;
    if ((start_cnt) && (cnt == 3'b111) && (data != next_prbs_tmp)) prbs_error_cnt[0] <= #1 1;
  end

  function static [7:0] next_prbs;  // prbs word generator
    input [7:0] prbs_i;
    begin
      next_prbs = {prbs_i[6:0], prbs_i[7] ^ prbs_i[5] ^ prbs_i[4] ^ prbs_i[3]};
    end
  endfunction

endmodule
