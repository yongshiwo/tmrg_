module test;
`define W 5
  logic [`W-1:0] a;
  logic [`W-1:0] b;
  wire [`W-1:0] c = a - `W'b001;
endmodule
