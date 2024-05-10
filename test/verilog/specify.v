module test (input clock_i,
             input d_i
             );
  // tmrg do_not_touch
  reg notifier;
  specify
    specparam SETUP_TIME = 5ps;
    specparam HOLD_TIME = 5ps;
    $setuphold(posedge clock_i, d_i, SETUP_TIME, HOLD_TIME, notifier,, 1,,);
  endspecify
endmodule
