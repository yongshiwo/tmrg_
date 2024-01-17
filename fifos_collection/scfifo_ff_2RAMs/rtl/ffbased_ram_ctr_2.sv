//=============================================================================
// Title         : flip-flop based_ram_2
// Project       :
//=============================================================================
// File          :
// Author        :
// Created       :
// Last modified : 04/10/2023
//=============================================================================
// History       : triplicated RAM where the control bits (frame_start, frame_end)
//                 will be stored
//=============================================================================

module ffbased_ram_ctr_2 #(
    // Parameters
    parameter  FIFO_DEPTH = 128,
    parameter  BIT_WIDTH_CTR = 2
) (
    // Inputs
    input logic [$clog2(FIFO_DEPTH) - 1:0] A2,
    input CEB1,
    input logic [BIT_WIDTH_CTR - 1:0] IO1,
    input logic del_wraccess,
    input logic [$clog2(FIFO_DEPTH) - 1:0] wr_addr,

    // Outputs
    output logic [BIT_WIDTH_CTR - 1:0] IO2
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
  logic [FIFO_DEPTH - 1:0] clkmem_gated;
  logic [FIFO_DEPTH - 1:0] clkmem_gatedInt;
  logic  [BIT_WIDTH_CTR - 1:0] memNext;
  wire [BIT_WIDTH_CTR - 1:0] memNextVoted = memNext;  //voters for memNext

  //=============================================================================
  //                            Combinational Logic
  //=============================================================================

  assign IO2 = mem_out[A2]; //module output

  assign memNext = (tmrError)?mem_out[wr_addr]:IO1;

  //=============================================================================
  //                               Internal Modules
  //=============================================================================

  // generates RAM bits
  generate
    for (i = 0; i < FIFO_DEPTH; i = i + 1) begin:ram_gen_tmr
      //clock gating using rtl logic
      assign clkmem_gated[i] = (wr_addr == i)?del_wraccess && !CEB1:0;
      assign clkmem_gatedInt[i] = clkmem_gated[i] | tmrError;
      //assign memNext = (tmrError)?mem_out[i]:IO1;

      always @(posedge clkmem_gatedInt[i]) begin
        mem_out[i] <= memNextVoted;
      end
    end
  endgenerate


endmodule
