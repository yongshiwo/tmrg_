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

// rst - async reset, high
// clk - drives clock pin of ffs

// {ctr1, ctr0} = 2'b00 -> shifts shadow towards right-endcap; mem is the same
// {ctr1, ctr0} = 2'b01 -> load shadow into mem
// {ctr1, ctr0} = 2'b10 -> load mem into shadow
// {ctr1, ctr0} = 2'b11 -> shifts shadow towards right-endcap; mem is the same

module pm_sc #(
    parameter MemWidth = 8
) (
    input wire rst_i,
    output wire rst_o,
    input wire clk_i,
    output wire clk_o,
    input wire [1:0] ctr_i,
    output wire [1:0] ctr_o,
    input wire data_from_lec_side_i,
    output wire data_from_lec_side_o,
    input wire data_from_rec_side_i,
    output wire data_from_rec_side_o,
    output wire [MemWidth-1:0] mem_o
);

  // tmrg default triplicate

  // buffering
  assign rst_o = rst_i;  // enforce buffer with "_preserve" pragma;
  assign clk_o = clk_i;  // enforce buffer with "_preserve" pragma;
  assign ctr_o = ctr_i;  // enforce buffer with "_preserve" pragma;
  assign data_from_rec_side_o = data_from_rec_side_i;  // enforce buffer with "_preserve" pragma;

  // shifting mechanism

  reg [MemWidth-1:0] shadow_mem, next_shadow_mem;
  wire [MemWidth-1:0] next_shadow_memVoted = next_shadow_mem;
  reg [MemWidth-1:0] mem, next_mem;
  wire [MemWidth-1:0] next_memVoted = next_mem;

  always @* begin
    next_shadow_mem = ctr_i == 2'b00 ? {shadow_mem[MemWidth-2:0], data_from_lec_side_i} :
                      ctr_i == 2'b01 ? shadow_mem:
                      ctr_i == 2'b10 ? mem :
                      ctr_i == 2'b11 ? {shadow_mem[MemWidth-2:0], data_from_lec_side_i} :
                      shadow_mem;
    next_mem = ctr_i == 2'b01 ? shadow_mem : mem;
  end

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      shadow_mem <= {MemWidth{1'b0}};
      mem <= {MemWidth{1'b0}};
    end else begin
      shadow_mem <= next_shadow_memVoted;
      mem <= next_memVoted;
    end
  end

  assign mem_o = mem;
  assign data_from_lec_side_o = shadow_mem[MemWidth-1];

endmodule
