// Filename        : function_variable_initialization.sv
// Description     : Test checks whether 
// Author          : Adrian Fiergolski <Adrian.Fiergolski@cern.ch> 
// Created On      : Wed Feb 11 14:24:50 2026
//
// Copyright (c) 2026 by CERN.

module variable_initialization
  #(int unsigned WIDTH = 16)
    (input logic [$clog2(WIDTH)-1 : 0]    bus_i,
     output logic [$clog2(WIDTH/2)-1 : 0] bus_function_o,
     output logic [$clog2(WIDTH/2)-1 : 0] bus_task_o,
     output logic                         or_o);

    function automatic logic [$clog2(WIDTH/2)-1:0] or_pairs_function(input logic [$clog2(WIDTH)-1 : 0] data_in);
        logic [$clog2(WIDTH/2)-1:0] result = '0;
        for (int unsigned i = 0; i < WIDTH; i += 2) begin
          result[i] = data_in[i] && data_in[i+1];
        end
        return result;
    endfunction

    task or_paris_task(input logic [$clog2(WIDTH)-1 : 0] data_in, output logic [$clog2(WIDTH/2)-1:0] data_out);
        static logic [$clog2(WIDTH/2)-1:0] result = '0;
        for (int unsigned i = 0; i < WIDTH; i += 2) begin
          result[i] = data_in[i] && data_in[i+1];
        end
        data_out = result;
    endtask // create_or

    initial begin
        static logic or_result = 1'b0;
        bus_function_o = or_pairs_function(bus_i);
        or_paris_task(bus_i, bus_task_o);

        for (int unsigned i = 0; i< $bits(bus_function_o); i++) begin
            or_result |= bus_function_o[i];
        end
        or_o = or_result;
    end
endmodule
