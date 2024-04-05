module tbg_wrg_outputs #(
  parameter N = 2
)(
  output o1,
  output [1:0] o2,
  output [N:0] o3,
  output o4_notmr,
  output [1:0] o5_notmr,
  output [N:0] o6_notmr,
  output reg o7,
  output reg [1:0] o8,
  output reg [N:0] o9,
  output reg o10_notmr,
  output reg [1:0] o11_notmr,
  output reg [N:0] o12_notmr
);
  // tmrg default triplicate
  // tmrg do_not_triplicate o4_notmr
  // tmrg do_not_triplicate o5_notmr
  // tmrg do_not_triplicate o6_notmr
  // tmrg do_not_triplicate o10_notmr
  // tmrg do_not_triplicate o11_notmr
  // tmrg do_not_triplicate o12_notmr
endmodule
