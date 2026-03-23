// Filename        : struct_anonymous.sv
// Description     : It tests anonymous struct support.
// Author          : Adrian Fiergolski <Adrian.Fiergolski@cern.ch> 
// Created On      : Mon Feb 16 15:43:30 2026
//
// Copyright (c) 2026 by CERN.

package structs_anonymous_pkg;
    parameter WIDTH = 16;

    typedef logic [WIDTH-1:0] bus_t;
    
    typedef struct {
        struct {
            logic valid;
            bus_t bus;
        } channel[2];
    } anonStruct5;
endpackage

module structs_anonymous
  import structs_anonymous_pkg::*;
    ( input anonStruct5 bus_i,
      output anonStruct5 bus_o );

    struct { logic [15:0] bus; } anonStruct1;

    struct packed { logic [15:0] bus; } anonStruct2;

    struct { logic [15:0] bus; } anonStruct3[2];

    struct packed { logic [15:0] bus; } anonStruct4[2];

    assign bus_o.channel[0] = bus_i.channel[1];
    assign bus_o.channel[1] = bus_i.channel[0];

endmodule
