module test;
  reg single;
  wire triple;
  // tmrg default triplicate
  // tmrg do_not_triplicate single
  assign triple = single;
endmodule
