// Filename        : generate_if_workaround_issue_168.sv
// Description     : This test verifies that the workaround for Issue #168 (see https://gitlab.cern.ch/tmrg/tmrg/-/issues/168) functions correctly until the underlying problem is fixed.
//                   works, until the issue is resolved.
// Author          : Adrian Fiergolski <Adrian.Fiergolski@cern.ch> 
// Created On      : Tue Feb 17 12:37:32 2026
//
// Copyright (c) 2026 by CERN.

package generate_if_workaround_issue_168_pkg;
    parameter int unsigned WIDTH = 16;
    
    typedef struct packed {
        logic [WIDTH-1:0] data;
    } my_interface;
    
endpackage

module generate_if_workaround_issue_168
  import generate_if_workaround_issue_168_pkg::*;
    ( input my_interface bus_i,
      output my_interface bus_o);

    wire my_interface bus_iA = bus_i;

    generate
        if ($bits(bus_iA.data) != 32) begin : g_bus_width_check_1
            assign bus_o = bus_i;
        end
    endgenerate

endmodule
