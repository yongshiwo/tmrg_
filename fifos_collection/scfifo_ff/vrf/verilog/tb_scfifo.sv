`timescale 1ns/1ps

module tb_scfifo;

timeunit 1ns;
timeprecision 1ps;
//=============================================================================
//                              Local Parameters
//=============================================================================


localparam clock_period = 25;
localparam depth = 160;
localparam bitwidth = 17;
localparam afull_cnt = depth - 2;

//=============================================================================
//                         Test Bench Internal Signals
//=============================================================================

// Inputs
logic clk;
logic rst_n;
logic sclr;
logic [bitwidth-1:0] data_in;
logic read_en;
logic write_en;

// Outputs
logic                     emptyA, emptyB, emptyC;
logic [bitwidth-1:0]      data_outA, data_outB, data_outC;
logic                     fullA, fullB, fullC;
logic                     afullA, afullB, afullC;
logic                     errorA, errorB, errorC;

//=============================================================================
//                            DUT (Device Under Test)
//=============================================================================
`ifdef TMR
  scfifoTMR
  `ifndef NETLIST
    #(.FIFO_DEPTH (depth), .BIT_WIDTH(bitwidth), .AFULL_CNT(afull_cnt))
  `endif
  dut(
  .clk_tA (clk),
  .clk_tB (clk),
  .clk_tC (clk),
  .clk_b (clk),
  .rst_nA (rst_n),
  .rst_nB (rst_n),
  .rst_nC (rst_n),
  .data_inA (data_in),
  .data_inB (data_in),
  .data_inC (data_in),
  .read_enA (read_en),
  .read_enB (read_en),
  .read_enC (read_en),
  .write_enA (write_en),
  .write_enB (write_en),
  .write_enC (write_en),
  .emptyA (emptyA),
  .emptyB (emptyB),
  .emptyC (emptyC),
  .data_outA (data_outA),
  .data_outB (data_outB),
  .data_outC (data_outC),
  .fullA (fullA),
  .fullB (fullB),
  .fullC (fullC),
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
    #(.FIFO_DEPTH (depth), .BIT_WIDTH(bitwidth), .AFULL_CNT(afull_cnt))
  `endif
  dut(
  .clk_t (clk),
  .clk_b (clk),
  .rst_n (rst_n),
  .data_in (data_in),
  .read_en (read_en),
  .write_en (write_en),
  .empty (emptyA),
  .data_out (data_outA),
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
//always #(clock_period / 2) clk = !clk;
always #12.5 clk = !clk;

logic [bitwidth-1:0] data [0:depth-1];
logic [bitwidth-1:0] data_OUT [0:depth-1];

initial begin
integer i;
for (i=0; i<depth; i=i+1) begin
  data[i] = $urandom%462143;
end
 clk = 0;
 rst_n = 0;
 #102 rst_n = 1;
 #150000 $finish;
end

//counters that help to control write and read enable signals
integer write_cnt,read_cnt;

//enable and disable write and read enable signals
always @(posedge clk) begin
 if (!rst_n) begin
   read_en = 0;
   write_en = 0;
 end
 else begin
  if (write_cnt < (depth)) begin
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
always @(posedge clk) begin
 if (!rst_n) begin
   data_in = {bitwidth{1'b0}};
   write_cnt = 0;
 end
 else begin
  if (write_en && !fullA && !read_en) begin
    if (write_cnt < (depth)) begin
      #2 data_in = data[write_cnt];
      #2 write_cnt = write_cnt +1;
    end
    else begin
      #2 write_cnt = 1;
      #2 data_in = data[0];
    end
  end
 end
end

//store the output data to an arrary for verification reasons
always @(posedge clk) begin
  if(!rst_n) begin
    read_cnt = -2;
  end
  else begin
    if (read_en && !emptyA && !write_en) begin
      if (read_cnt < (depth -1)) begin
        read_cnt = read_cnt + 1;
        data_OUT[read_cnt] = data_outA;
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
   @(posedge clk) disable iff (!rst_n || errorA)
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
   @(posedge clk) disable iff (!rst_n || emptyA || !read_en || (read_cnt<=1) || (read_cnt >= (depth -1)))
   not(data_OUT[read_cnt] !== data[read_cnt]);
endproperty
data_out_ver_1: assert property(data_out_ver) else $error("Assertion failed - Output data at position %d do not match the input ones data OUT = %h while data = %h",read_cnt,data_OUT[read_cnt],data[read_cnt]);

//check read pointer
`ifdef TMR
property rd_pointer_ver;
   @(negedge clk)
    not(tb_scfifo.dut.rd_pointerA > depth);

endproperty
rd_pointer_ver_1: assert property(rd_pointer_ver) else $error("Assertion failed - Read pointer %d exceeds the FIFO depth %d",tb_scfifo.dut.rd_pointerA,depth);

`else
property rd_pointer_ver2;
   @(negedge clk)
    not(tb_scfifo.dut.rd_pointer > depth);

endproperty
rd_pointer_ver_2: assert property(rd_pointer_ver2) else $error("Assertion failed - Read pointer %d exceeds the FIFO depth %d",tb_scfifo.dut.rd_pointer,depth);
`endif

//check write pointer
`ifdef TMR
property wr_pointer_ver;
   @(negedge clk)
    not(tb_scfifo.dut.wr_pointerA > depth);

endproperty
wr_pointer_ver_1: assert property(wr_pointer_ver) else $error("Assertion failed - Write pointer (%d) exceeds the FIFO depth %d",tb_scfifo.dut.wr_pointerA,depth);

`else
property wr_pointer_ver2;
   @(negedge clk)
    not(tb_scfifo.dut.wr_pointer > depth);

endproperty
wr_pointer_ver_2: assert property(wr_pointer_ver2) else $error("Assertion failed - Write pointer (%d) exceeds the FIFO depth %d",tb_scfifo.dut.wr_pointer,depth);
`endif

//check output
property data_in_ver;
   @(negedge clk) disable iff (!rst_n && !fullA)
   not(data_in[write_cnt] == data[write_cnt]);
endproperty
data_in_ver_1: assert property(data_in_ver) else $error("Assertion failed - FIFO Input data do not match the randomly generated inputs");

// VCD Generation
`ifdef NETLIST
initial begin
  $dumpfile("scfifo.vcd");
  $dumpvars(0, tb_scfifo.dut);
end
`endif
endmodule
