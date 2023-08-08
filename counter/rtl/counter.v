`timescale 1ns / 1ps
module counter #(
    parameter N = 8
) (
    input clk,
    input rst,
    output reg [N-1:0] q
);
  // tmrg default triplicate

  wire [N-1:0] qNext = q + 1;
  wire [N-1:0] qNextVoted = qNext;

  always @(posedge clk or posedge rst)
    if (rst) q <= {N{1'b1}};
    else q <= qNextVoted;

  // synopsys translate_off
  initial q = $urandom;
  // synopsys translate_on
endmodule
