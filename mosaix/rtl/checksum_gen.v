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
**  2023/06/22 Manuel Viqueira Rodriguez    : Created                          *
**  2023/07/20 Manuel Viqueira Rodriguez    : Code simplified                  *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps

module checksum_gen (
    input wire clk_i,     // loader clock input, 40 MHz or 20 MHz
    input wire rst_i,
    input wire start_checksum_i,
    input wire load_xor_i,
    input wire [15:0] tx_data_16b_i,  // word input, 16 bits
    output wire [7:0] checksum_o  // output serialized data
);

  // tmrg default triplicate

  reg  [7:0] checksum;
  reg  [7:0] checksum_next;
  wire [7:0] checksum_nextVoted = checksum_next;
  wire [7:0] checksum_xor_new, checksum_xor;


  // Generate parity bits in groups of 2 bits (bits 15 and 14 has parity 7...)
  // Note that checksum right counts all sended words except the region trailer
  generate
    for (genvar i = 0; i < 8; i = i + 1) begin : gen_clkg_frame_pulser
      assign checksum_xor_new[i] = tx_data_16b_i[(i*2)+1] ^ tx_data_16b_i[i*2];
      assign checksum_xor[i] = checksum[i] ^ checksum_xor_new[i];
    end
  endgenerate


  always @(*) begin
    if (load_xor_i) begin
      if (start_checksum_i) checksum_next = checksum_xor_new;
      else checksum_next = checksum_xor;
    end else checksum_next = checksum;
  end

  always @(posedge clk_i) begin
    if (rst_i) checksum <= #1 8'b00000000;
    else checksum <= #1 checksum_nextVoted;
  end


  assign checksum_o = checksum;


endmodule
