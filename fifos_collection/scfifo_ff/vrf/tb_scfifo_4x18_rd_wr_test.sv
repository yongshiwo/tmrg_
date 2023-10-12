`timescale 1ns/1ps

module tb_scfifo_4x18;

timeunit 1ns;
timeprecision 1ps;
//=============================================================================
//                              Local Parameters
//=============================================================================


localparam clock_period = 32;
localparam depth = 128;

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
 always #(clock_period / 2) clk = !clk;

logic [17:0] data [0:127];
logic [17:0] data_OUT [0:127];

initial begin
integer i;
//Randomly generate 128 numbers up-to 2^18 - 1
for (i=0; i<128; i=i+1) begin
  data[i] = $urandom%262143;
end

//Initialization-Reset
 clk = 0;
 rst_n = 0;
 sclr  = 1;
 #102 sclr = 0;
  rst_n = 1;
end

integer k,m;

//control the write and read enable signals
always @(negedge clk) begin
 if (!rst_n) begin
   read_en = 0;
   write_en = 0;
 end
 else begin
  if (k < 128) begin
    write_en = 1;
    read_en = 0;
  end
  else begin
    write_en = 0;
    read_en  = 1;
    if (m > 127) begin
      read_en = 0;
    end
  end
 end
end

//input (write) data to the FIFO
always @(negedge clk) begin
 if (!rst_n) begin
   data_in = 18'b0;
   k=0;
 end
 else begin
  if (write_en && !full) begin
    if (k < 128) begin
      data_in = data[k];
      k = k +1;
    end
  end
 end
end

//store the output data to an array for verification reasons
always @(negedge clk) begin
  if(!rst_n) begin
    m =0;
  end
  else begin
    if (read_en && !empty) begin
      if (m < 127) begin
        data_OUT[m] = data_out;
        //if (!(data_OUT[m] == data[m])) begin
        //  $error("Data output differ from input data");
        //end
        m = m + 1;
      end
      else begin
        $finish;
      end
    end
  end
end

//=============================================================================
//                            Assertions
//=============================================================================

//write ebable signal should be low when full flag is high
property wr_full;
   @(posedge clk) disable iff (!rst_n)
   not(full && write_en);
endproperty
wr_full_1: assert property(wr_full) else $error("Assertion failed - FIFO is full;cannot be written");

//write ebable signal should be low when full flag is high
property rd_empty;
   @(negedge clk) disable iff (!rst_n)
   not(read_en && empty);
endproperty
rd_empty_1: assert property(rd_empty) else $error("Assertion failed - FIFO is empty;cannot be read");

//check output
property data_out_ver;
   @(negedge clk) disable iff (!rst_n && !read_en)
   not(data_OUT[m] == data[m]);
endproperty
data_out_ver_1: assert property(data_out_ver) else $error("Assertion failed - Output data do not match the input ones");

//check output
property data_in_ver;
   @(negedge clk) disable iff (!rst_n && !full)
   not(data_in[k] == data[k]);
endproperty
data_in_ver_1: assert property(data_in_ver) else $error("Assertion failed - FIFO Input data do not match the randomly generated inputs");

//=============================================================================
// VCD Generation
//=============================================================================
//initial begin
//$dumpfile("scfifo_4x18_rd_wr_test.vcd");
//$dumpvars(0, tb_scfifo_4x18.dut);
//end

endmodule
