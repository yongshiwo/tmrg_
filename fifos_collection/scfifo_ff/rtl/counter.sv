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
  parameter CYCLIC = 1,
  parameter DATAWIDTH = 16,
  parameter FIFO_DEPTH = 64,
  parameter [DATAWIDTH - 1:0] RESET_VALUE = {DATAWIDTH{1'b0}}
)
(
  // Inputs
  input clk,
  input rst_n,
  input sclr,
  input sset,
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
// tmrg do_not_triplicate clk
// tmrg do_not_triplicate rst_n
// tmrg do_not_triplicate sclr
// tmrg do_not_triplicate sset
// tmrg do_not_triplicate set_value

//=============================================================================
//                              Internal Signals
//=============================================================================

logic sload;
logic [DATAWIDTH-1:0] reg_in;
logic [DATAWIDTH-1:0] reg_out;

//=============================================================================
//                               Combinatorial Logic
//=============================================================================

assign sload = sset || up || down;
assign counter_out = reg_out;

always_comb begin
  if (sset)
    reg_in = set_value;
  else if (up && !down && (!(&reg_out) || CYCLIC!=0))
    if (init_reg && (reg_out == (FIFO_DEPTH-1)))  // Reset the counter when you have read or written #(FIFO_DEPTH) elements
        reg_in = set_value;
    else
        reg_in = reg_out + 1'd1;
  else if (down && !up && ((|reg_out) || CYCLIC!=0))
    reg_in = reg_out - 1'd1;
  else
    reg_in = reg_out;
end

//=============================================================================
//                               Internal Modules
//=============================================================================

// Internal Module (register)
register #(
  // Parameters
  .DATAWIDTH(DATAWIDTH),
  .RESET_VALUE(RESET_VALUE)
)
counter_reg (
  // Inputs
  .clk(clk),
  .rst_n(rst_n),
  .sclr(sclr),
  .sload(sload),
  .data_in(reg_in),

  // Outputs
  .data_out(reg_out)
);

endmodule
