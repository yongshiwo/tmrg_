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
  parameter [9:0] CYCLIC = 1,
  parameter [9:0] DATAWIDTH = 16,
  parameter [9:0] FIFO_DEPTH = 64,
  parameter [DATAWIDTH - 1:0] RESET_VALUE = {DATAWIDTH{1'b0}}
)
(
  // Inputs
  input clk,
  input rst_n,
  input down,
  input up,
  input init_reg,
  input [DATAWIDTH - 1:0] set_value,

  // Outputs
  output [DATAWIDTH - 1:0] counter_out
);

///============================================================================
// Triplication commands
//=============================================================================
// tmrg default triplicate

//=============================================================================
//                              Internal Signals
//=============================================================================

logic sload;
logic [DATAWIDTH-1:0] reg_in;
logic [DATAWIDTH-1:0] reg_out;

wire  [DATAWIDTH-1:0] reg_outVoted = reg_out;                  // creates voters for register reg_out

//=============================================================================
//                               Combinatorial Logic
//=============================================================================

assign sload = up || down;
//wire   sloadInt    = sload|tmrError;  // used for self correction
assign counter_out = reg_outVoted;

always_comb begin
  if (up && !down && (!(&reg_outVoted) || CYCLIC!=0))
    if (init_reg && (reg_outVoted == (FIFO_DEPTH-1)))  // Reset the counter when you have read or written #(FIFO_DEPTH) elements
        reg_in = set_value;
    else
        reg_in = reg_outVoted + 1'd1;
  else if (down && !up && ((|reg_outVoted) || CYCLIC!=0))
    reg_in = reg_outVoted - 1'd1;
  else
    reg_in = reg_outVoted;
end

//=============================================================================
//                              Sequential Logic
//=============================================================================
always_ff @ (negedge clk or negedge rst_n) begin
      if (!rst_n)
        reg_out <= RESET_VALUE;
      else begin
        if (sload)
          reg_out <= reg_in;
        else
          reg_out <= reg_outVoted;
      end
end

endmodule
