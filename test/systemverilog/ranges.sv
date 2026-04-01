// Filename        : ranges.sv
// Description     : This file tests ranges handling.
// Author          : Adrian Fiergolski <Adrian.Fiergolski@cern.ch> 
// Created On      : Wed Apr  1 19:40:44 2026
//
// Copyright (c) 2026 by CERN.

module ranges(input logic [31:0] bus_i,
              input logic [$bits(bus_i)-1:0] bus2_i);

    typedef struct {
        logic [$bits(bus_i)-1:1] data;
        struct {
            logic [$bits(bus_i)-1:0] data;
        } sub_bas;
    } my_interface_t;
    
    struct {
        logic [$bits(bus_i)-1:0] data;
    } my_interface;
    
    logic [$bits(bus_i)-1:0] internal_bus1, internal_bus1Voted;
    assign internal_bus1Voted = internal_bus1;

    logic [$bits(my_interface.data)-1:0] internal_bus2;

    logic internal_bus3 [$bits(bus_i)];
    
    logic internal_bus4 [$bits(my_interface.data)-1:0];

endmodule // ranges
