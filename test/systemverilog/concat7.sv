module tb;
wire a, b, c;
assign {c, b} = {3 {a}};
endmodule
