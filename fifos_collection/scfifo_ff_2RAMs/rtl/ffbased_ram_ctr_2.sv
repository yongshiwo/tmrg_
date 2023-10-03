//=============================================================================
// Title         : flip-flop based_ram_2
// Project       :
//=============================================================================
// File          :
// Author        :
// Created       :
// Last modified :
//=============================================================================

module ffbased_ram_ctr_2 #(
    // Parameters
    parameter [9:0] FIFO_DEPTH = 3,
    parameter [9:0] BIT_WIDTH_CTR = 3
) (
    // Inputs
    input [$clog2(FIFO_DEPTH) - 1:0] A2,
    input CEB1,
    input [BIT_WIDTH_CTR - 1:0] IO1,
    input del_wraccess,
    input [$clog2(FIFO_DEPTH) - 1:0] wr_addr,

    // Outputs
    output [BIT_WIDTH_CTR - 1:0] IO2
);

//=============================================================================
// Triplication commands
//=============================================================================
// tmrg default triplicate
wire tmrError = 1'b0;
  //=============================================================================
  //                             Internal Signals
  //=============================================================================

  genvar i;

  logic [BIT_WIDTH_CTR -1:0] mem_out[FIFO_DEPTH - 1:0];
  wire  [BIT_WIDTH_CTR -1:0] mem_outVoted[FIFO_DEPTH - 1:0] = mem_out;  //voters for memout
  logic [FIFO_DEPTH - 1:0] clkmem_gated;

  //=============================================================================
  //                            Combinational Logic
  //=============================================================================

  assign IO2 = mem_outVoted[A2];

  //=============================================================================
  //                               Internal Modules
  //=============================================================================

  // generates RAM bits
  generate
    for (i = 0; i < FIFO_DEPTH; i = i + 1) begin
      //clock gating using rtl logic
      assign clkmem_gated[i] = (wr_addr == i)?del_wraccess && CEB1:0;

      always @(posedge clkmem_gated[i]) begin
          //mem_out[i] <= mem_out_next;
          if (tmrError)
            mem_out[i] <= mem_outVoted[i];
          else
            mem_out[i] <= IO1;
      end
    end
  endgenerate


endmodule
