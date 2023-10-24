`timescale 1ns/1ps

module tb_scfifo_4x18;

timeunit 1ns;
timeprecision 1ps;
//=============================================================================
//                              Local Parameters
//=============================================================================


localparam clock_hperiod = 10;       // default should be 12.5 if clk freq is 40 MHz
localparam depth = 128;              // FIFO;s depth is set to 128

//=============================================================================
//                         Test Bench Internal Signals
//=============================================================================

// Inputs
logic clk;
logic rst_n;
logic sclr;
logic [17:0] data_in;
logic read_en;
logic write_en;

// Outputs
logic empty;
logic [17:0] data_out;
logic full;
logic afull;
logic error;

//=============================================================================
//                            DUT (Device Under Test)
//=============================================================================
 scfifo_4x18 dut(
.clk_t (clk),
.clk_b (clk),
.rst_n (rst_n),
.sclr (sclr),
.data_in (data_in),
.read_en (read_en),
.write_en (write_en),
.empty (empty),
.data_out (data_out),
.full (full),
.afull (afull),
.error (error)
);



 //clock generation
 always #16 clk = ~clk;

initial begin
 clk = 0;
 rst_n = 1;
 sclr  = 1;
 read_en = 0;
 write_en = 0;
 #22 sclr = 0;
 #30 write_en = 1;
// #30 read_en = 1;
 //# 100 write_en =0;
end

always @(posedge clk) begin
 if (sclr) begin
   data_in = 18'b0;
 end
 else begin
   data_in = data_in + 1;
 end
end

endmodule
