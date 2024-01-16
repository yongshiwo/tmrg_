module a (input clk);
endmodule

module b;
  wire clk;
  (* ATTR = "no_" *) a a_i(.clk(clk));
endmodule

module c;
  wire clk;
  (* DONT_TOUCH=1*)(* ATTR = "no_" *) a a_i(.clk(clk));
  (* DONT_TOUCH*)(* ATTR= "no_" *) a a_o(.clk(clk));
endmodule
