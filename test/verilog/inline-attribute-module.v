(* ATTRIBUTE = "value" *) module a;
endmodule

(* AttribUte = "Value0" *) module b
  (input c,
   output d,
   output [4:0] e);
  assign d = c;
  assign e = 5'h10;
endmodule

(* AttribUte1 = "0" *) module c #(parameter A = 5);
  (output [A-1:0] e);
  assign e = A;
endmodule : c

(* Attribute = "" *) module d;
endmodule

(* Optimize *) module e;
endmodule
