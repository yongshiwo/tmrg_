//=============================================================================
// Title         : flip-flop based_ram
// Project       :
//=============================================================================
// File          : ffbased_ram.sv
// Author        :
// Created       :
// Last modified : 30.08.2023
//=============================================================================

module ffbased_ram #(
    // Parameters
    parameter  FIFO_DEPTH = 3,
    parameter  BIT_WIDTH = 3
) (
    // Inputs
    input logic [$clog2(FIFO_DEPTH) - 1:0]  A1,
    input logic [$clog2(FIFO_DEPTH) - 1:0]  A2,
    input                            logic CEB1,
    input logic [BIT_WIDTH - 1:0]           IO1,
    input                            logic WEB1,

    // Outputs
    output logic [BIT_WIDTH - 1:0]         IO2
);

//=============================================================================
// Triplication commands
//=============================================================================
// tmrg default do_not_triplicate



  //=============================================================================
  //                             Internal Signals
  //=============================================================================

  genvar i;

  logic [BIT_WIDTH -1:0] mem_out[FIFO_DEPTH - 1:0];
  logic [FIFO_DEPTH - 1:0] clkmem_gated;

  //=============================================================================
  //                            Combinational Logic
  //=============================================================================

  assign IO2 = mem_out[A2];

  //=============================================================================
  //                               Internal Modules
  //=============================================================================

  // generates RAM bits
  generate
    for (i = 0; i < FIFO_DEPTH; i = i + 1) begin:ram_gen
      ////clock gating using an available clock gating cell
      //S2CGCLRD4 CG_preserve (
      //  .CK (CEB1),
      //  .E  ((wr_addr == i) && del_wraccess),
      //  .GCK(clkmem_gated[i])
      //);
      //clock gating using rtl logic
      assign clkmem_gated[i] = (A1 == i)?WEB1 && !CEB1:1'b0;
      always @(posedge clkmem_gated[i]) begin
        mem_out[i] <= IO1;
      end
    end
  endgenerate

endmodule
