module test;
  wire a,b;

`ifdef IVERILOG_COMPLAINS
  assign #(1:2:3) a = b;
`endif
endmodule
