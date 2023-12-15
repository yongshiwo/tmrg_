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
**  2023/09/19 Pedro Leitao    : Revised triplication                          *
**  2023/09/20 Pedro Leitao    : Revised serialization strategy                *
**                                                                             *
********************************************************************************/


module serializer (
    input  wire        rst_i,                // reset
    input  wire        clk_40Mbase_i,        // loader clock input, 40 MHz or 20 MHz
    input  wire        clk_160Mser_i,        // serialier clock input, 160 Mbps
    output wire        tx_data_load_word_o,  // requests next 16b word
    input  wire [15:0] tx_data_16b_i,        // word input, 16 bits
    output wire        tx_data_o             // output serialized data
);

  // tmrg default triplicate
  // tmrg do_not_triplicate clk_160Mser_i
  // tmrg do_not_triplicate tx_data_160M tx_data_o

  // ////////////////////////////////
  // load signal generator in base domain
  // Generate new 16b every 4x40M to fill 16b@160Mbps
  reg [3:0] load_cv, next_load_cv;
  wire [3:0] next_load_cvVoted = next_load_cv;

  always @* begin
    next_load_cv = {load_cv[2:0], load_cv[3]};
  end
  always @(posedge clk_40Mbase_i or posedge rst_i) begin
    if (rst_i) load_cv <= 4'b0001;
    else load_cv <= next_load_cvVoted;
  end

  wire load_base;  // load in base domain
  assign load_base = load_cv[3];

  // ////////////////////////////////
  // 16b @ 40M nibble shift register
  reg [15:0] tx_data_16b_40M, next_tx_data_16b_40M;
  wire [15:0] next_tx_data_16b_40MVoted = next_tx_data_16b_40M;
  always @* next_tx_data_16b_40M <= load_base ? tx_data_16b_i : tx_data_16b_40M << 4;
  always @(posedge clk_40Mbase_i) begin
    tx_data_16b_40M <= next_tx_data_16b_40MVoted;
  end

  // ////////////////////////////////
  // serializer. not triplicated. can have nibble upset
  wire tx_data_160M;
  tru_4bser40Mto160M tru_4bser40Mto160M_inst (
      .clk_160Mser_i(clk_160Mser_i),
      .rst_i(rst_i),
      .data_i(tx_data_16b_40M[15:12]),
      .data_o(tx_data_160M)
  );

  // output assignments
  assign tx_data_o = tx_data_160M;
  assign tx_data_load_word_o = load_base;

endmodule


module tru_4bser40Mto160M (
    input wire clk_160Mser_i,
    input wire rst_i,
    input wire [3:0] data_i,
    output wire data_o
);

  // tmrg default do_not_triplicate

  // load 1x every 4 cycles
  reg [3:0] load_rs;
  always @(posedge clk_160Mser_i or posedge rst_i)
    if (rst_i) load_rs <= 4'b0001;
    else load_rs <= {load_rs[2:0], load_rs[3]};
  wire load_160M;
  assign load_160M = load_rs[3];

  // 4-to-1 serializer
  reg [3:0] data_4b_160M;
  always @(posedge clk_160Mser_i)
    data_4b_160M <= load_160M ? {data_i[2:0], data_i[3]} : {data_4b_160M[2:0], data_4b_160M[3]};
  assign data_o = data_4b_160M[0];

endmodule
