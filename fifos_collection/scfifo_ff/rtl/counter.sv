//=============================================================================
// Title         : counter
// Project       :
//=============================================================================
// File          : counter.v
// Author        :
// Created       :
// Last modified : 30.08.2023
//=============================================================================

module counter#(
  // Parameters
  parameter  CYCLIC = 1,
  parameter  FIFO_DEPTH = 64,
  parameter  DATAWIDTH = 16,
  parameter [DATAWIDTH - 1:0] RESET_VALUE = {DATAWIDTH{1'b0}}
)
(
  // Inputs
  input clk,
  input rst_n,
  input logic down,
  input logic up,
  input logic init_reg,
  input logic [DATAWIDTH - 1:0] set_value,

  // Outputs
  output logic [DATAWIDTH - 1:0] counter_out
);

///============================================================================
// Triplication commands
//=============================================================================
// tmrg default triplicate
// In this scheme, the comb logic will be triplicated and voted before sampling
//=============================================================================
//                              Internal Signals
//=============================================================================

logic sload;
logic [DATAWIDTH-1:0] reg_in;
logic [DATAWIDTH-1:0] reg_out;

wire  [DATAWIDTH-1:0] reg_inVoted = reg_in;                  // creates voters for reg_in

//=============================================================================
//                               Combinatorial Logic
//=============================================================================

assign sload = up || down;
assign counter_out = reg_out;

always_comb begin
  if (up && !down && (!(&reg_out) || CYCLIC!=0))
    //if (init_reg || (reg_out >= (FIFO_DEPTH-1)))  // Reset the counter when you have read or written #(FIFO_DEPTH) elements
    if (init_reg && (reg_out >= (FIFO_DEPTH-1)))  // Reset the counter when you have read or written #(FIFO_DEPTH) elements
        reg_in = set_value;
    else
        reg_in = reg_out + 1'd1;
  else if (down && !up && ((|reg_out) || CYCLIC!=0))
    reg_in = reg_out - 1'd1;
  else
    reg_in = reg_out;
end

//=============================================================================
//                              Sequential Logic
//=============================================================================
always_ff @ (negedge clk) begin
      if (!rst_n)
        reg_out <= RESET_VALUE;
      else begin
        if (sload)
          reg_out <= reg_inVoted;
        else
          reg_out <= reg_out;
      end
end

endmodule
