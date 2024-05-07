module test (input clk_i);
  int idx;
  logic input_sampled;
  logic deserialized;
  assert property (@(clk_i) (idx==0) & ~$isunknown($past(input_sampled, 5)) |-> (deserialized == $past(input_sampled, 5)));
endmodule
