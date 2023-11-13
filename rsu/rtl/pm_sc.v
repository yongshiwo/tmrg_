/* *****************************************************************************
 *  MOSAIX                                                                     *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                *
 *  www.cern.ch/mosaix                                                         *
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
 *  2023/11/13 Pedro Leitao    : Created                                       *
 *                                                                             *
 ******************************************************************************/

// either shifts left or shifts right

module pm_sc #(
    parameter MemWidth = 8
) (
    input wire rst_i,
    output wire rst_o,
    input wire clk_i,
    output wire clk_o,
    input wire data_right_i,
    output wire data_right_o,
    input wire shift_right_i,
    output wire shift_right_o,
    input wire data_left_i,
    output wire data_left_o,
    input wire load_i,
    output wire load_o,
    output wire [MemWidth-1:0] mem_o
);

  // buffering
  assign rst_o = rst_i;
  assign clk_o = clk_i;
  assign shift_right_o = shift_right_i;
  assign load_o = load_i;

  // shifting mechanism
  reg [MemWidth-1:0] shadow_mem;
  always @(posedge clk_i) begin
    shadow_mem <= load_i ? shadow_mem : shift_right_i ? {shadow_mem[MemWidth-2:0], data_right_i} : {data_left_i, shadow_mem[MemWidth-1:1]};
  end

  reg [MemWidth-1:0] mem;
  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      mem <= 0;
    end else begin
      mem <= load_i ? shadow_mem : mem;
    end
  end

  assign mem_o = mem;
  assign data_right_o = shadow_mem[MemWidth-1];
  assign data_left_o = shadow_mem[0];

endmodule
