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

module prbs_check (
    input  wire        clk_i,
    input  wire        rst_i,
    input  wire [ 3:0] data_i,
    input  wire        prbs_on_i,
    output wire [15:0] prbs_error_counter_o
);

  reg [7:0] data, data_next;
  reg [7:0] data_store, next_prbs_tmp;
  reg [31:0] data_long, data_long_next;
  reg start_cnt_s3, start_cnt_s2, start_cnt_s1, start_cnt_s0;
  reg [ 3:0] cnt;
  reg [15:0] prbs_error_counter;
  assign prbs_error_counter_o = prbs_error_counter;

  always @(posedge clk_i) begin
    if (rst_i | !prbs_on_i) begin
      data <= {8{1'b1}};
      data_long <= {32{1'b0}};
    end else begin
      data <= data_next;
      data_long <= data_long_next;
    end
  end

  always @(*) begin
    data_long_next = {data_long[27:0], data_i};
    if (prbs_on_i && (data_long == 32'hFFFE_FCF8)) start_cnt_s0 <= 1'b1;
    else if (prbs_on_i && ({data_long[30:0], data_i[3]} == 32'hFFFE_FCF8)) start_cnt_s1 <= 1'b1;
    else if (prbs_on_i && ({data_long[29:0], data_i[3:2]} == 32'hFFFE_FCF8)) start_cnt_s2 <= 1'b1;
    else if (prbs_on_i && ({data_long[28:0], data_i[3:1]} == 32'hFFFE_FCF8)) start_cnt_s3 <= 1'b1;

    if (start_cnt_s0) data_next <= {data[3:0], data_long_next[31:28]};
    else if (start_cnt_s1) data_next <= {data[3:0], data_long_next[30:27]};
    else if (start_cnt_s2) data_next <= {data[3:0], data_long_next[29:26]};
    else if (start_cnt_s3) data_next <= {data[3:0], data_long_next[28:25]};
    else data_next <= data;
  end

  always @(posedge clk_i) begin
    if (rst_i | !prbs_on_i) begin
      cnt <= 3'd0;
      start_cnt_s0 <= 1'b0;
      start_cnt_s1 <= 1'b0;
      start_cnt_s2 <= 1'b0;
      start_cnt_s3 <= 1'b0;
      prbs_error_counter <= {8{1'b0}};
      data_store <= 8'h00;
      next_prbs_tmp <= 8'hFF;
    end else if (start_cnt_s0 || start_cnt_s1 || start_cnt_s2 || start_cnt_s3) begin
      if (cnt < 2) begin
        cnt <= cnt + 1'b1;
        data_store <= data;
      end else if (cnt == 2) begin
        cnt <= cnt + 1'b1;
      end else begin
        cnt <= 3'd2;
        data_store <= data;
        next_prbs_tmp <= next_prbs(data_store);
        if (data_store != next_prbs_tmp) prbs_error_counter <= prbs_error_counter + 1'b1;
      end
    end
  end

  function static [7:0] next_prbs;  // prbs word generator
    input [7:0] prbs_i;
    begin
      next_prbs[7:0] = {prbs_i[6:0], prbs_i[7] ^ prbs_i[5] ^ prbs_i[4] ^ prbs_i[3]};
    end
  endfunction

endmodule
