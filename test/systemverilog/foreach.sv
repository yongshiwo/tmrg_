module test_foreach;
  localparam int N = 4;
  logic a [N];
  always_comb begin
    foreach (a[i]) a[i] = 1'b1;
  end
  // tmrg do_not_triplicate b c
  logic b [N*2];
  logic c [N*2];
  always_comb begin
    foreach (c[i]) c[i] = b[i];
  end
endmodule

