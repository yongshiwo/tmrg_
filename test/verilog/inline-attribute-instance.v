module a (input clk);
endmodule

module b;
  wire clk;
  (* ATTR = "no_" *) a a_i(.clk(clk));
endmodule
