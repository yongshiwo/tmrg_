module tbg_wrg_inputs #(
  parameter N = 2
)(
  input i1,
  input [1:0] i2,
  input i3 [1],
  input [N:0] i4,
  input i5 [N],
  input i6_notmr,
  input [1:0] i7_notmr,
  input i8_notmr [1],
  input [N:0] i9_notmr,
  input i10_notmr [N],
  input logic i11,
  input logic [1:0] i12,
  input logic i13 [1],
  input logic [N:0] i14,
  input logic i15 [N],
  input logic i16_notmr,
  input logic [1:0] i17_notmr,
  input logic i18_notmr [1],
  input logic [N:0] i19_notmr,
  input logic i20_notmr [N]
);
  // tmrg default triplicate
  // tmrg do_not_triplicate i6_notmr
  // tmrg do_not_triplicate i7_notmr
  // tmrg do_not_triplicate i8_notmr
  // tmrg do_not_triplicate i9_notmr
  // tmrg do_not_triplicate i10_notmr
  // tmrg do_not_triplicate i16_notmr
  // tmrg do_not_triplicate i17_notmr
  // tmrg do_not_triplicate i18_notmr
  // tmrg do_not_triplicate i19_notmr
  // tmrg do_not_triplicate i20_notmr
endmodule
