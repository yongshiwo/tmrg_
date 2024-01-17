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
**  2023/06/05 Pedro Leitao    : Maximum number of PE: 32                      *
**  2023/08/29 Manuel Viqueira Rodriguez    : Changing bit encoding            *
**                                                                             *
********************************************************************************/

module rru_pixel_addr_encoding #(
    parameter NumberOfDoubleCols = 32,
    parameter NumberOfRows = 512,
    parameter OuputBitWidth = 16,
    parameter AddrBitWidth = $clog2(NumberOfRows) + 1
) (
    input wire [NumberOfDoubleCols-1:0] valid_hit_i, // high if there is data available in the double column
    input wire [NumberOfDoubleCols*AddrBitWidth-1:0] pixel_addr_i, // pixel addr per PE. `AddrBitWidth` addr with depth of 3*NumbersOfPePerPixelMatrix
    output wire [OuputBitWidth-1:0] pixel_addr_o,  // first encoded pixel address in order (from 0 to NumberOfDoubleCols-1)
    output wire [NumberOfDoubleCols-1:0] pe_clear_o  // address of PE to clear
);
  //tmrg default triplicate

  // from {valid_hit_i, pixel_addr_i} to pixel_addr_dec
  reg [OuputBitWidth-1:0] pixel_addr_dec;
  reg [NumberOfDoubleCols-1:0] column_clear;
  reg addr_parity;

  integer index;
  always @* begin
    column_clear   = {NumberOfDoubleCols{1'b0}};
    addr_parity    = 1'b0;
    pixel_addr_dec = {OuputBitWidth{1'b0}};
    //  Maximum number of PE: 32
    for (index = NumberOfDoubleCols - 1; index >= 0; index = index - 1) begin : gen_addr_dec
      if (valid_hit_i[index]) begin
        column_clear = 1 << index;
        addr_parity = ^{index[4:0], pixel_addr_i[index*AddrBitWidth+:AddrBitWidth]};
        pixel_addr_dec = {
          addr_parity,
          pixel_addr_i[((index*AddrBitWidth)+1)+:AddrBitWidth-1],
          index[4:0],
          pixel_addr_i[index*AddrBitWidth]
        };
      end
    end
  end

  assign pixel_addr_o = pixel_addr_dec;
  assign pe_clear_o   = column_clear;

endmodule
