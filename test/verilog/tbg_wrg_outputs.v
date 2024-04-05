module tbg_wrg_outputs #(
  parameter N = 2
)(
  output o1,
  output [1:0] o2,
  output [N:0] o3,
  output o4_notmr,
  output [1:0] o5_notmr,
  output [N:0] o6_notmr
);
  // tmrg default triplicate
  // tmrg do_not_triplicate o4_notmr
  // tmrg do_not_triplicate o5_notmr
  // tmrg do_not_triplicate o6_notmr
endmodule
