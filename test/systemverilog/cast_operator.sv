// Filename        : cast_operator.sv
// Description     : Test SystemVerilog cast operator.
// Author          : Adrian Fiergolski <Adrian.Fiergolski@cern.ch> 
// Created On      : Thu Feb 12 13:47:29 2026
//
// Copyright (c) 2026 by CERN.

module cast_operator;
    parameter int unsigned BUFFER_SIZE = 255;

    logic                  has_space;
    logic [$clog2(BUFFER_SIZE+1)-1:0] used;
    typedef logic [$clog2(BUFFER_SIZE+1)-1:0] my_type;
    
    always_comb begin
        has_space = used < $clog2(BUFFER_SIZE + 1)'(BUFFER_SIZE);
        has_space = used < ($clog2(BUFFER_SIZE + 1))'(BUFFER_SIZE);
        has_space = used < int'(BUFFER_SIZE);
        has_space = used < my_type'(BUFFER_SIZE);
        has_space = used < 9'(BUFFER_SIZE);
        has_space = used < (9)'(BUFFER_SIZE);
        has_space = used < unsigned'(BUFFER_SIZE);
    end
endmodule
