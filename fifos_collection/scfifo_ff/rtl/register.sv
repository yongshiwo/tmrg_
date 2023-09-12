//=============================================================================
// Title         : Register
// Project       :
//=============================================================================
// File          : register.sv
// Author        :
// Created       :
// Last modified : 30.08.2023
//=============================================================================

module register #(
  // Parameters
  parameter DATAWIDTH = 16,
  parameter [DATAWIDTH - 1:0] RESET_VALUE = {DATAWIDTH{1'b0}}
)
(
  // Inputs
  input clk,
  input rst_n,
  input sclr,
  input sload,
  input [DATAWIDTH-1:0] data_in,

  // Outputs
  output logic [DATAWIDTH-1:0] data_out
);

//=============================================================================
// Triplication commands
//=============================================================================
// tmrg default triplicate
// tmrg do_not_triplicate rst_n
// tmrg do_not_triplicate sclr
// tmrg do_not_triplicate sload

//=============================================================================
//                               Internal Signals
//=============================================================================

logic [DATAWIDTH-1:0] reg_out;
wire  [DATAWIDTH-1:0] reg_outVoted = reg_out;                  // creates voters for register reg_out
wire                  tmrError     = 1'b0;                     // uses voting error output
wire                  sloadInt     = sload|tmrError;
wire [DATAWIDTH-1:0]  reg_outNext  = (sload)? data_in:data_out;

genvar i;

//============================================================================
//                            Combinational logic
//============================================================================

assign data_out = reg_outVoted;

//=============================================================================
//                               Sequential Logic
//=============================================================================

generate
  //
  for (i = 0; i < DATAWIDTH; i = i + 1) begin: tr_seq
    //
    always_ff @ (posedge clk or negedge rst_n) begin: ff0
      if (!rst_n)
        reg_out[i] <= RESET_VALUE[i];
      else if (sclr)
        reg_out[i] <= RESET_VALUE[i];
      //else if (sload)
      //  reg_out[i] <= data_in[i];
      else if (sloadInt)
        reg_out[i] <= reg_outNext[i];
      else
        reg_out[i] <= data_out[i];
    end
  end
endgenerate

endmodule
