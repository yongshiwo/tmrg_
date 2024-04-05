module tbg_wrg_outputs #(
  parameter N = 2
)(
  output o1,
  output [1:0] o2,
  output o3 [1],
  output o4 [N],
  output [N:0] o5,
  output o1_notmr,
  output [1:0] o2_notmr,
  output o3_notmr [1],
  output [N:0] o4_notmr,
  output o5_notmr [N]
);
  // tmrg default triplicate
  // tmrg do_not_triplicate o1_notmr
  // tmrg do_not_triplicate o2_notmr
  // tmrg do_not_triplicate o3_notmr
  // tmrg do_not_triplicate o4_notmr
  // tmrg do_not_triplicate o5_notmr
endmodule
