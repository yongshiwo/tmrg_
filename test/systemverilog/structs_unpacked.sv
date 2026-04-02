// Filename        : structs_unpacked.sv
// Description     : Checks support for unpacked structs.
// Author          : Adrian Fiergolski <Adrian.Fiergolski@cern.ch>
// Created On      : Thu Feb  5 15:34:40 2026
//
// Copyright (c) 2026 by CERN.

package structs_unpacked_pkg;
    parameter WIDTH = 6;
    
    typedef struct {
	logic [1:0] field0;
	logic [WIDTH:0] field1;
	logic [WIDTH*8-1:1] [1:0] [3:4] field2;
    } st0;

endpackage

module structs_unpacked
  import structs_unpacked_pkg::*;
    (
     input st0 i0[2],
     input logic [4:0] [1:0] i1,
     input logic clk,
     output logic p
     );

    typedef struct {
	st0 field3;
	logic [1:0] [4:0] [1:0] field4;
    } st1;

    st1 test;
    st1 testVoted;
    assign testVoted = test;

    assign test.field3 = i0[1];
    always_ff @(posedge clk) begin
	test.field4[0] = i1;
	test.field4[1] = test.field4[0];
    end

    assign p = (^ testVoted.field3.field0) ^ (^ testVoted.field3.field1) ^ (^ testVoted.field3.field2) ^ (^ testVoted.field4);
endmodule
