`timescale 1ns / 1ps

/* *****************************************************************************
 *  ER2SC                                                                      *
 *  Copyright (C) 2023 ER2SC design team, CERN                                 *
 *                                                                             *
 *  This IP block is free for HEP experiments and other scientific research    *
 *  purposes. Commercial exploitation of a chip containing the IP is not       *
 *  permitted.  You can not redistribute the IP without written permission     *
 *  from the authors. Any modifications of the IP have to be communicated back *
 *  to the authors. The use of the IP should be acknowledged in publications,  *
 *  public presentations, user manual, and other documents.                    *
 *                                                                             *
 *  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
 *  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
 *  FOR A PARTICULAR PURPOSE.                                                  *
 *                                                                             *
 *                                                                             *
 *  History:                                                                   *
 *  2023/04/04 Pedro Leitao    : Created parameterizable wrapper as placeholder*
 *                                                                             *
 ******************************************************************************/

module pixel_matrix_wrapper (
    strobe_i,
    clear_i,
    valid_o,
    addr_o
);

  parameter NumbersOfPePerPixelMatrix = 32;
  parameter NumbersOfRowsPerPixelMatrix = 512;
  parameter AddrBitWidth = 1 + $clog2(NumbersOfRowsPerPixelMatrix);

  input wire [NumbersOfPePerPixelMatrix-1:0] strobe_i;
  input wire [NumbersOfPePerPixelMatrix-1:0] clear_i;
  output wire [NumbersOfPePerPixelMatrix-1:0] valid_o;
  output wire [NumbersOfPePerPixelMatrix-1:0][AddrBitWidth-1:0] addr_o;

  // this is a macrocell. To be replaced accordingly
  pixel_matrix #(
      .NumberOfPE  (NumbersOfPePerPixelMatrix),
      .NumberOfRows(NumbersOfRowsPerPixelMatrix)
  ) pixel_matrix (
      .strobe_i(strobe_i),
      .clear_i (clear_i),
      .valid_o (valid_o),
      .addr_o  (addr_o)
  );

endmodule
