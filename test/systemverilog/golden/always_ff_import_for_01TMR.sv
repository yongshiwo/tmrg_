package my_package_pkg;
  localparam int ZERO = 0;
  localparam int ONE = 1;
  localparam logic [2:0] ARRAY_DIM = 1;
  localparam integer START = 0;
  localparam integer STOP = 1;
endpackage

module always_ff_import_for_01TMR (
  input logic clkA,
  input logic clkB,
  input logic clkC,
  input logic rstA,
  input logic rstB,
  input logic rstC
);
import my_package_pkg::ZERO;
import my_package_pkg::ONE;
import my_package_pkg::ARRAY_DIM;
import my_package_pkg::START;
import my_package_pkg::STOP;
logic [ (ARRAY_DIM-1) :0] dataA;
logic [ (ARRAY_DIM-1) :0] dataB;
logic [ (ARRAY_DIM-1) :0] dataC;

always_ff @( posedge clkA )
  begin
    if (rstA)
      for(int jA = 0; jA<ARRAY_DIM; jA = jA + 1)
        dataA[iA] <= ZERO;
    else
      for(int iA = 0; iA<ARRAY_DIM; iA++)
        if (iA<START)
          dataA[iA] <= ZERO;
        else
          if ((iA>=START)&&(iA<STOP))
            dataA[iA] <= ONE;
          else
            if (iA==STOP)
              dataA[iA] <= ZERO;
            else
              dataA[iA] <= ONE;
  end

always_ff @( posedge clkB )
  begin
    if (rstB)
      for(int jB = 0; jB<ARRAY_DIM; jB = jB + 1)
        dataB[iB] <= ZERO;
    else
      for(int iB = 0; iB<ARRAY_DIM; iB++)
        if (iB<START)
          dataB[iB] <= ZERO;
        else
          if ((iB>=START)&&(iB<STOP))
            dataB[iB] <= ONE;
          else
            if (iB==STOP)
              dataB[iB] <= ZERO;
            else
              dataB[iB] <= ONE;
  end

always_ff @( posedge clkC )
  begin
    if (rstC)
      for(int jC = 0; jC<ARRAY_DIM; jC = jC + 1)
        dataC[iC] <= ZERO;
    else
      for(int iC = 0; iC<ARRAY_DIM; iC++)
        if (iC<START)
          dataC[iC] <= ZERO;
        else
          if ((iC>=START)&&(iC<STOP))
            dataC[iC] <= ONE;
          else
            if (iC==STOP)
              dataC[iC] <= ZERO;
            else
              dataC[iC] <= ONE;
  end
endmodule : always_ff_import_for_01TMR

