package my_package_pkg;
  localparam int ZERO = 0;
  localparam int ONE = 1;
  localparam logic [2:0] ARRAY_DIM = 1;
  localparam integer START = 0;
  localparam integer STOP = 1;
endpackage

module always_comb_import_forTMR;
import my_package_pkg::ZERO;
import my_package_pkg::ONE;
import my_package_pkg::ARRAY_DIM;
import my_package_pkg::START;
import my_package_pkg::STOP;
logic [ (ARRAY_DIM-1) :0] dataA;
logic [ (ARRAY_DIM-1) :0] dataB;
logic [ (ARRAY_DIM-1) :0] dataC;

always_comb
  begin
    for(int iA = 0; iA<ARRAY_DIM; iA++)
      if (iA<START)
        dataA[iA] = ZERO;
      else
        if ((iA>=START)&&(iA<STOP))
          dataA[iA] = ONE;
        else
          if (iA==STOP)
            dataA[iA] = ZERO;
          else
            dataA[iA] = ONE;
  end

always_comb
  begin
    for(int iB = 0; iB<ARRAY_DIM; iB++)
      if (iB<START)
        dataB[iB] = ZERO;
      else
        if ((iB>=START)&&(iB<STOP))
          dataB[iB] = ONE;
        else
          if (iB==STOP)
            dataB[iB] = ZERO;
          else
            dataB[iB] = ONE;
  end

always_comb
  begin
    for(int iC = 0; iC<ARRAY_DIM; iC++)
      if (iC<START)
        dataC[iC] = ZERO;
      else
        if ((iC>=START)&&(iC<STOP))
          dataC[iC] = ONE;
        else
          if (iC==STOP)
            dataC[iC] = ZERO;
          else
            dataC[iC] = ONE;
  end
endmodule : always_comb_import_forTMR

