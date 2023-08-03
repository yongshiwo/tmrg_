// verilog_lint: waive-start signal-name-style
`ifdef TMR
module counterVoter (inA, inB, inC, out, tmrErr);
  parameter WIDTH = 1;
  input   [(WIDTH-1):0]   inA, inB, inC;
  output  [(WIDTH-1):0]   out;
  output                  tmrErr;
  reg                     tmrErr;
  assign out = (inA&inB) | (inA&inC) | (inB&inC);
  always @(inA or inB or inC)
  begin
    if (inA!=inB || inA!=inC || inB!=inC)
      tmrErr = 1;
    else
      tmrErr = 0;
  end
endmodule
`endif

module counterWrapper#(
  parameter N=8
)(
  input clk,
  input rst,
  output [N-1:0] q
);


`ifdef TMR
  // fanout for clk
  wire  clkA=clk;
  wire  clkB=clk;
  wire  clkC=clk;
  // voter for q
  wire [N-1:0] qA;
  wire [N-1:0] qB;
  wire [N-1:0] qC;
  wire qtmrErr;
  counterVoter #(.WIDTH(((N-1) > (0)) ? ((N-1) - (0) + 1) : ((0) - (N-1) + 1) )) qVoter (
    .inA(qA),
    .inB(qB),
    .inC(qC),
    .out(q),
    .tmrErr(qtmrErr)
  );
  // fanout for rst
  wire  rstA=rst;
  wire  rstB=rst;
  wire  rstC=rst;
  counterTMR
`ifndef NETLIST
  #(
    .N(N)
  )
`endif
  DUT (
    .clkA(clkA),
    .clkB(clkB),
    .clkC(clkC),
    .qA(qA),
    .qB(qB),
    .qC(qC),
    .rstA(rstA),
    .rstB(rstB),
    .rstC(rstC)
  );
`else
  counter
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
`endif

// - - - - - - - - - - - - Timing annotation section - - - - - - - - - - - - -
`ifdef NETLIST
  initial
`ifdef TMR
    $sdf_annotate("counterTMR.sdf", DUT, ,"sdf.log");
`else
    $sdf_annotate("counter.sdf", DUT, ,"sdf.log");
`endif
`endif

// - - - - - - - - - - - - - - - VDD section - - - - - - - - - - - - - - - - -

`ifdef VCD
  initial begin
     $dumpfile("counter.vcd");
     $dumpvars(0, DUT);
  end
`endif
endmodule
