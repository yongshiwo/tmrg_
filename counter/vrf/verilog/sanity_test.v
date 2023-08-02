// verilog_lint: waive-start module-filename
// verilog_lint: waive-start signal-name-style
// verilog_lint: waive-start parameter-name-style
`timescale 1 ps / 1 ps

module counter_test;

  // - - - - - - - - - - - - - - Parameters section  - - - - - - - - - - - - - -
  parameter N = 8;

  // - - - - - - - - - - - - - - Input/Output section  - - - - - - - - - - - - -
  reg  clk;
  wire [N-1:0] q;
  reg  rst;

  // - - - - - - - - - - - - - Device Under Test section - - - - - - - - - - - -

  counterWrapper
`ifndef NETLIST
  #(
    .N(N)
  )
`endif
  DUT (
    .clk(clk),
    .q(q),
    .rst(rst)
  );

  integer i;
  // - - - - - - - - - - - - - Actual testbench section  - - - - - - - - - - - -
  initial
    begin
      clk=0;
      rst=1;
      @(negedge clk)
      rst=0;
      for(i=0;i<256;i=i+1) begin
          @(negedge clk);
          if(q!=i%256)
              $error("Expected: %d, Actual: %d" , i % 256, q);
      end
      $display("Test finished.");
      $finish;
    end

  localparam CLK_PERIOD = 25_000;
  always
      #(CLK_PERIOD/2) clk = !clk;
endmodule
