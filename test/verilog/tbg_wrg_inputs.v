module tbg_wrg_inputs #(
  parameter N = 2
)(
  input i1,
  input [1:0] i2,
  input [N:0] i3,
  input i4_notmr,
  input [1:0] i5_notmr,
  input [N:0] i6_notmr,
  input wire i7,
  input wire [1:0] i8,
  input wire [N:0] i9,
  input wire i10_notmr,
  input wire [1:0] i11_notmr,
  input wire [N:0] i12_notmr
);
  // tmrg default triplicate
  // tmrg do_not_triplicate i4_notmr
  // tmrg do_not_triplicate i5_notmr
  // tmrg do_not_triplicate i6_notmr
  // tmrg do_not_triplicate i10_notmr
  // tmrg do_not_triplicate i11_notmr
  // tmrg do_not_triplicate i11_notmr
endmodule
