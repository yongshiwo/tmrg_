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
**  2023/12/06 Manuel Viqueira Rodriguez    : Add trigger FIFO, remove "crop"  *
**                               mode of operation and change functionality    *
**                               according to readout topical 2023/11/24       *
**                                                                             *
********************************************************************************/



module checksum_gen (
    input wire clk_i,  // clk base, 40, 20 MHz
    input wire rst_i,  // reset
    input wire clear_checksum_i,  // enable the checksum flip-flops
    input wire load_xor_i,  // load xor to checksum
    input wire [15:0] tx_data_16b_i,  // word input, 16 bits
    output wire [7:0] checksum_o  // 8 bits checksum to be send with tile trailer
);

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // tmrg default triplicate

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // signals
  reg  [7:0] checksum;
  reg  [7:0] checksum_next;
  wire [7:0] checksum_nextVoted = checksum_next;
  wire [7:0] checksum_xor_new;

  // Generate parity bits in groups of 2 bits (bits 15 and 14 has parity 7...)
  // Note that checksum right counts all sended words except the region trailer
  generate
    for (genvar i = 0; i < 8; i = i + 1) begin : gen_clkg_frame_pulser
      assign checksum_xor_new[i] = tx_data_16b_i[(i*2)+1] ^ tx_data_16b_i[i*2];
    end
  endgenerate

  // Combinatorial logic to either reset, add new checksum or keep the previous
  always @* begin
    if (!clear_checksum_i) begin
      assign checksum_next = 8'b00000000;
    end else if (load_xor_i) begin
      assign checksum_next = checksum ^ checksum_xor_new;
    end else begin
      assign checksum_next = checksum;
    end
  end

  // Sequential logic
  always @(posedge clk_i) begin
    if (rst_i) checksum <= 8'b00000000;
    else checksum <= checksum_nextVoted;
  end


  assign checksum_o = checksum;


endmodule
