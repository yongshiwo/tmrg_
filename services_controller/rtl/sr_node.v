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
 *  2024/01/08 Pedro Leitao    : Repurposed from slow_control/pm_sc.v          *
 *                                                                             *
 ******************************************************************************/

// rst - async reset, high
// clk - drives clock pin of ffs

// {ctr1, ctr0} = 2'b00 -> do nothing
// {ctr1, ctr0} = 2'b01 -> load shadow into mem
// {ctr1, ctr0} = 2'b10 -> load mem into shadow
// {ctr1, ctr0} = 2'b11 -> shifts shadow towards right-endcap; mem is the same

module sr_node #(
    parameter MemWidth = 8
) (
    input wire rst_i,
    input wire clk_i,
    input wire sel_i,
    input wire [1:0] ctr_i,
    input wire dat_i,
    output wire dat_o,
    output wire [MemWidth-1:0] mem_o
);

  // tmrg default triplicate

  // shifting mechanism

  reg [MemWidth-1:0] shadow_mem, next_shadow_mem;
  wire [MemWidth-1:0] next_shadow_memVoted = next_shadow_mem;
  reg [MemWidth-1:0] mem, next_mem;
  wire [MemWidth-1:0] next_memVoted = next_mem;

  always @* begin
    next_shadow_mem = ctr_i == 2'b00 ? shadow_mem :
                      ctr_i == 2'b01 ? shadow_mem :
                      ctr_i == 2'b10 ? mem :
                      ctr_i == 2'b11 ? {shadow_mem[MemWidth-2:0], dat_i} :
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
  assign dat_o = shadow_mem[MemWidth-1];

endmodule
