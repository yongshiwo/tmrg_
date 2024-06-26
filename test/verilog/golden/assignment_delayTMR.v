module testTMR;
wire aA;
wire aB;
wire aC;
wire bA;
wire bB;
wire bC;
`ifdef  IVERILOG_COMPLAINS
assign #(1:2:3) aA = bA;
assign #(1:2:3) aB = bB;
assign #(1:2:3) aC = bC;
`endif 
endmodule

