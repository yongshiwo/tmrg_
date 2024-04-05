module tbg_wrg_inputs #(
  parameter N = 2
)(
  input i1,
  input [1:0] i2,
  input i3 [1],
  input [N:0] i4,
  input i5 [N],
  input i1_notmr,
  input [1:0] i2_notmr,
  input i3_notmr [1],
  input [N:0] i4_notmr,
  input i5_notmr [N]
);
  // tmrg default triplicate
  // tmrg do_not_triplicate i1_notmr
  // tmrg do_not_triplicate i2_notmr
  // tmrg do_not_triplicate i3_notmr
  // tmrg do_not_triplicate i4_notmr
  // tmrg do_not_triplicate i5_notmr
endmodule
