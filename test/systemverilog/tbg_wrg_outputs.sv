module tbg_wrg_outputs #(
  parameter N = 2
)(
  output o1,
  output [1:0] o2,
  output o3 [1],
  output o4 [N],
  output [N:0] o5,
  output o6_notmr,
  output [1:0] o7_notmr,
  output o8_notmr [1],
  output [N:0] o9_notmr,
  output o10_notmr [N],
  output logic o11,
  output logic [1:0] o12,
  output logic o13 [1],
  output logic o14 [N],
  output logic [N:0] o15,
  output logic o16_notmr,
  output logic [1:0] o17_notmr,
  output logic o18_notmr [1],
  output logic [N:0] o19_notmr,
  output logic o20_notmr [N]

);
  // tmrg default triplicate
  // tmrg do_not_triplicate o6_notmr
  // tmrg do_not_triplicate o7_notmr
  // tmrg do_not_triplicate o8_notmr
  // tmrg do_not_triplicate o9_notmr
  // tmrg do_not_triplicate o10_notmr
  // tmrg do_not_triplicate o16_notmr
  // tmrg do_not_triplicate o17_notmr
  // tmrg do_not_triplicate o18_notmr
  // tmrg do_not_triplicate o19_notmr
  // tmrg do_not_triplicate o20_notmr
endmodule
