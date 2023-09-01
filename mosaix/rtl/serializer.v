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

`timescale 1ps / 1ps
module serializer (
    input wire clk_i,     // loader clock input, 40 MHz or 20 MHz
    input wire clk_ser_i, // serialier clock input, 160 Mbps
    input wire cfg_wr_base_clk_rate_i, // 0 -> 20 MHz, 1 -> 40 MHz

    output wire tx_data_load_word_o,
    input wire [15:0] tx_data_16b_i,  // word input, 16 bits

    output wire tx_data_o  // output serialized data
);


  // if base clk is 40 MHz: load new word every 4x 40M clock cycles
  // if base clk is 20 MHz: load new word every 8x 20M clock cycles
  reg [1:0] circ_vector_counter, circ_vector_counter_next;
  reg [3:0] load_a, load_a_next;
  always @(*) begin
    circ_vector_counter_next = circ_vector_counter - 1;
    if (circ_vector_counter == 2'b00) begin
      load_a_next = {2'b10, ~cfg_wr_base_clk_rate_i, 1'b0};  // load
    end else begin
      load_a_next = load_a << 1;
    end
  end

  always @(posedge clk_i) begin
    circ_vector_counter <= #1 circ_vector_counter_next;
    load_a <= #1 load_a_next;  // load

  end
  wire load_base;
  assign load_base = load_a[3];


  // clock domain crossing
  reg [1:0] load_r, load_r_next;
  wire load;
  always @(*) begin
    load_r_next = {load_r, load_base};
  end

  always @(posedge clk_ser_i) begin
    load_r <= #1 load_r_next;
  end
  assign load = load_r == 2'b01;

  // Serializer
  reg [15:0] tx_data, tx_data_next;
  always @(*) begin
    tx_data_next = load ? {tx_data_16b_i[14:0], tx_data_16b_i[15]} : {tx_data[14:0], tx_data[15]};
  end

  always @(posedge clk_ser_i) begin
    tx_data <= #1 tx_data_next;
  end

  assign tx_data_o = tx_data[0];
  assign tx_data_load_word_o = load_base;

  // synopsys translate_off
  initial circ_vector_counter = $urandom;
  // synopsys translate_on



endmodule
