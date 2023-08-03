`timescale 1ps / 1ps

module addr_incr #(
    parameter AddrWidth = 5
) (
    input  wire [AddrWidth-1:0] addr_i,
    output wire [AddrWidth-1:0] addr_o
);

  //tmrg default triplicate
  //tmrg do_not_triplicate addr_i addr_o

  wire [AddrWidth-1:0] addr;
  assign addr   = addr_i + 1;
  assign addr_o = addr;

endmodule
