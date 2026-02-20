module m1 (input a, input b, input c, input d);
  // tmrg do_not_touch
endmodule

module m2(input a, input b, input c, input d);
  wire bVoted = b;
  wire dVoted = d;
  m1 m1_inst(.a(!a), .b(bVoted), .c(c), .d(!dVoted));
  // tmrg default triplicate
  // tmrg do_not_triplicate m1_inst
endmodule
