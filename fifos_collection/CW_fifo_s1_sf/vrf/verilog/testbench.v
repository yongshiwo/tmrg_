`timescale 1 ps / 1 ps

// verilog_lint: waive-start parameter-name-style
// verilog_lint: waive-start module-parameter
// verilog_lint: waive-start unpacked-dimensions-range-ordering

module testbench;

  parameter width = 16;
  parameter depth = 128;
  parameter ae_level = 1;
  parameter af_level = 1;
  parameter err_mode = 0;
  parameter rst_mode = 0;

  reg                clk;
  reg                rst_n;
  reg                push_req_n;
  reg                pop_req_n;
  reg                diag_n;
  reg  [width-1 : 0] data_in;

  wire               empty;
  wire               almost_empty;
  wire               half_full;
  wire               almost_full;
  wire               full;
  wire               error;
  wire [width-1 : 0] data_out;

  CW_fifo_s1_sf #(width, depth, ae_level, af_level, err_mode, rst_mode) CW_fifo_s1_sf_inst ( // verilog_lint: waive-start signal-name-style
      .clk         (clk),
      .rst_n       (rst_n),
      .push_req_n  (push_req_n),
      .pop_req_n   (pop_req_n),
      .diag_n      (diag_n),
      .data_in     (data_in),
      .empty       (empty),
      .almost_empty(almost_empty),
      .half_full   (half_full),
      .almost_full (almost_full),
      .full        (full),
      .error       (error),
      .data_out    (data_out)
  );


  localparam CLK_PERIOD = 25_000;
  always #(CLK_PERIOD / 2) clk = !clk;

  integer i;
  initial begin

    // initialize fifo
    clk = 0;
    rst_n = 0;
    push_req_n = 1;
    pop_req_n = 1;
    diag_n = 1;
    data_in = 0;

    // reset procedure
    @(negedge clk) rst_n = 1;
    repeat (10) @(posedge clk);

    // IDLE
    $display("Start of IDLE: %0t ps", $realtime);
    repeat (400) @(posedge clk);
    $display("End   of IDLE: %0t ps", $realtime);

    // push data
    $display("Start of WRITE: %0t ps", $realtime);
    for (i = 0; i < depth; i = i + 1) begin
      @(negedge clk);
      data_in = i;
      push_req_n = 0;
    end
    push_req_n = 1;
    data_in = 0;
    $display("End   of WRITE: %0t ps", $realtime);

    if (full) begin
      $error("Should not be full");
    end

    // read data
    $display("Start of READ: %0t ps", $realtime);
    for (i = 0; i < depth; i = i + 1) begin
      @(negedge clk);
      pop_req_n = 0;
    end
    pop_req_n = 1;
    $display("End   of READ: %0t ps", $realtime);

    // wait?
    repeat (40) @(posedge clk);

    $display("Test finished.");
    $finish;

  end

endmodule
