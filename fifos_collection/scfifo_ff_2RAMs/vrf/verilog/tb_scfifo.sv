`timescale 1ns/1ps

module tb_scfifo;

timeunit 1ns;
timeprecision 1ps;
//=============================================================================
//                              Local Parameters
//=============================================================================


localparam clock_period = 32;
localparam depth = 100;
localparam bitwidth = 18;
localparam afull_cnt = 98;
localparam bitwidth_ctrl = 3;


//=============================================================================
//                         Test Bench Internal Signals
//=============================================================================

// Inputs
logic                     clk;
logic                     rst_n;
logic [bitwidth-1:0]      wr_data_loc_in;
logic [bitwidth_ctrl-1:0] wr_data_ctr_in;
logic                     read_en;
logic                     write_en;

// Outputs
logic                     emptyA,emptyB,emptyC;
logic [bitwidth-1:0]      rd_data_loc_outA,rd_data_loc_outB,rd_data_loc_outC;
logic [bitwidth_ctrl-1:0] rd_data_ctr_outA,rd_data_ctr_outB,rd_data_ctr_outC;
logic                     fullA,fullB,fullC;
logic                     afullA,afullB,afullC;
logic                     errorA,errorB,errorC;

//=============================================================================
//                            DUT (Device Under Test)
//=============================================================================
`ifdef TMR
  scfifoTMR
  `ifndef NETLIST
    #(.FIFO_DEPTH (depth), .BIT_WIDTH(bitwidth), .AFULL_CNT(afull_cnt), .BIT_WIDTH_CTR(bitwidth_ctrl))
  `endif
  dut(
  .clkA (clk),
  .clkB (clk),
  .clkC (clk),
  .clk_nt (clk),
  .rst_nA (rst_n),
  .rst_nB (rst_n),
  .rst_nC (rst_n),
  .wr_data_loc_inA (wr_data_loc_in),
  .wr_data_loc_inB (wr_data_loc_in),
  .wr_data_loc_inC (wr_data_loc_in),
  .wr_data_ctr_inA (wr_data_ctr_in),
  .wr_data_ctr_inB (wr_data_ctr_in),
  .wr_data_ctr_inC (wr_data_ctr_in),
  .read_enA (read_en),
  .read_enB (read_en),
  .read_enC (read_en),
  .write_enA (write_en),
  .write_enB (write_en),
  .write_enC (write_en),
  .emptyA (emptyA),
  .emptyB (emptyB),
  .emptyC (emptyC),
  .rd_data_loc_outA (rd_data_loc_outA),
  .rd_data_loc_outB (rd_data_loc_outB),
  .rd_data_loc_outC (rd_data_loc_outC),
  .rd_data_ctr_outA (rd_data_ctr_outA),
  .rd_data_ctr_outB (rd_data_ctr_outB),
  .rd_data_ctr_outC (rd_data_ctr_outC),
  .fullA (fullA),
  .fullB (fullB),
  .afullA (afullA),
  .afullB (afullB),
  .afullC (afullC),
  .errorA (errorA),
  .errorB (errorB),
  .errorC (errorC)
  );
`else
  scfifo
  `ifndef NETLIST
    #(.FIFO_DEPTH (depth), .BIT_WIDTH(bitwidth), .AFULL_CNT(afull_cnt), .BIT_WIDTH_CTR(bitwidth_ctrl))
  `endif
  dut(
  .clk (clk),
  .clk_nt (clk),
  .rst_n (rst_n),
  .wr_data_loc_in (wr_data_loc_in),
  .wr_data_ctr_in (wr_data_ctr_in),
  .read_en (read_en),
  .write_en (write_en),
  .empty (emptyA),
  .rd_data_loc_out (rd_data_loc_outA),
  .rd_data_ctr_out (rd_data_ctr_outA),
  .full (fullA),
  .afull (afullA),
  .error (errorA)
  );
`endif

// - - - - - - - - - - - - Optional formal SEU injection section - - - - - - - - - - - - -
//`ifdef TMR
//`ifdef NETLIST
//`ifdef FRMSVA
//`include "seu_assert.sv"
//`endif
//`endif
//`endif
// - - - - - - - - - - - - Timing annotation section - - - - - - - - - - - - -
//`ifdef SDF
//  initial
//    $sdf_annotate("r2g.sdf", DUT, ,"sdf.log");
//`endif
// - - - - - - - - - - - - Single Event Effect section - - - - - - - - - - - -
`ifdef SEE

  reg     SEEEnable=0;          // enables SEE generator
  reg     SEEActive=0;          // high during any SEE event
  integer SEEnextTime=0;        // time until the next SEE event
  integer SEEduration=0;        // duration of the next SEE event
  integer SEEwireId=0;          // wire to be affected by the next SEE event
  integer SEEmaxWireId=0;       // number of wires in the design which can be affected by SEE event
  integer SEEmaxUpaseTime=1000; // 1 ns  (change if you are using different timescale)
  integer SEEDel=100_000;       // 100 ns (change if you are using different timescale)
  integer SEECounter=0;         // number of simulated SEE events

  `include "see.v"

  // get number of wires which can be affected by see
  initial
    see_max_net (SEEmaxWireId);


  always
    begin
      if (SEEEnable)
        begin
          // randomize time, duration, and wire of the next SEE
          SEEnextTime = #(SEEDel/2) {$random} % SEEDel;
          SEEduration = {$random} % (SEEmaxUpaseTime-1) + 1;  // SEE time is from 1 - MAX_UPSET_TIME ns
          SEEwireId   = {$random} % SEEmaxWireId;

          // wait for SEE
          #(SEEnextTime);

          // SEE happens here! Toggle the selected wire.
          SEECounter=SEECounter+1;
          SEEActive=1;
          see_force_net(SEEwireId);
          see_display_net(SEEwireId); // probably you want to comment this line ?
          #(SEEduration);
          see_release_net(SEEwireId);
          SEEActive=0;
        end
      else
        #10;
    end

`endif

//// - - - - - - - - - - - - - Actual testbench section  - - - - - - - - - - - -
//clock generation
always #(clock_period / 2) clk = !clk;

logic [bitwidth-1:0] data [0:depth-1];
logic [bitwidth_ctrl-1:0] data_ctr [0:depth-1];
logic [bitwidth-1:0] data_OUT [0:depth-1];
logic [bitwidth_ctrl-1:0] data_ctr_OUT [0:depth-1];

initial begin
integer i;
for (i=0; i<depth; i=i+1) begin
  data[i] = $urandom%262143;
  data_ctr[i] = $urandom%262143;
end
 clk = 0;
 rst_n = 0;
 #102 rst_n = 1;
 #150000 $finish;
end

//counters that help to control write and read enable signals
integer write_cnt,read_cnt;

//enable and disable write and read enable signals
always @(negedge clk) begin
 if (!rst_n) begin
   read_en = 0;
   write_en = 0;
 end
 else begin
  if (write_cnt < (depth-1)) begin
    write_en = 1;
    read_en = 0;
  end
  else begin
    write_en = 0;
    read_en  = 1;
    if (emptyA) begin
      read_en = 0;
      write_en = 1;
    end
  end
 end
end

//write data to the FIFO
always @(negedge clk) begin
 if (!rst_n) begin
   wr_data_loc_in = '0;
   wr_data_ctr_in = '0;
   write_cnt = 0;
 end
 else begin
  if (write_en && !fullA && !read_en) begin
    if (write_cnt < (depth-1)) begin
      wr_data_ctr_in = data_ctr[write_cnt];
      wr_data_loc_in = data[write_cnt];
      write_cnt = write_cnt +1;
    end
    else begin
      write_cnt = 0;
    end
  end
 end
end

//store the output data to an arrary for verification reasons
always @(negedge clk) begin
  if(!rst_n) begin
    read_cnt = -1;
  end
  else begin
    if (read_en && !emptyA && !write_en) begin
      if (read_cnt < (depth-1)) begin
        read_cnt = read_cnt + 1;
        data_OUT[read_cnt] = rd_data_loc_outA;
        data_ctr_OUT[read_cnt] = rd_data_ctr_outA;
      end
      else begin
        read_cnt = 0;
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
   //not(full && write_en);
   fullA |=> ##1 !write_en;
endproperty
wr_full_1: assert property(wr_full) else $error("Assertion failed - FIFO is full; cannot be written");

//write ebable signal should be low when full flag is high
property rd_empty;
   @(negedge clk) disable iff (!rst_n)
   //not(read_en && empty);
   emptyA |=> ##1 !read_en;
endproperty
rd_empty_1: assert property(rd_empty) else $error("Assertion failed - FIFO is empty; cannot be read");

//check output
property data_out_ver;
   @(negedge clk) disable iff (!rst_n || read_cnt == '0 || read_cnt == -1 || emptyA || !read_en)
   //not(data_OUT[read_cnt] != data[read_cnt]);
   not(data_OUT[read_cnt] != data[read_cnt]);
endproperty
data_out_ver_1: assert property(data_out_ver) else $error("Assertion failed - Output data at position %d do not match the input ones: data OUT = %h while data = %h",read_cnt,data_OUT[read_cnt],data[read_cnt]);

property data_ctr_out_ver;
   @(negedge clk) disable iff (!rst_n || read_cnt == '0 || read_cnt == -1 || emptyA || !read_en)
   not(data_ctr_OUT[read_cnt] != data_ctr[read_cnt]);
endproperty
data_ctr_out_ver_1: assert property(data_ctr_out_ver) else $error("Assertion failed - Control output data at position %d do not match the input ones: ctr data OUT = %h while ctr data = %h",read_cnt,data_ctr_OUT[read_cnt],data_ctr[read_cnt]);

//// VCD Generation
//initial begin
//$dumpfile("scfifo_4x18_rd_wr_test_glitc_02.vcd");
//$dumpvars(0, tb_scfifo_4x18.dut);
//end

endmodule
