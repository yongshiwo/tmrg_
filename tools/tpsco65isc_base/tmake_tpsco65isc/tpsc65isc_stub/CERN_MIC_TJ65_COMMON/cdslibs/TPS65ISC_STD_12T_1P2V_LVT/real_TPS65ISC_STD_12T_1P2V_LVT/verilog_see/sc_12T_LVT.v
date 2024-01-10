
// verilog_lint: waive-start module-filename
`timescale 1ps / 1ps
module S2CGCLRD1 (
    GCK,
    CK,
    E
);
  input CK, E;
  output GCK;
  // tmrg translate off
  reg E_LATCH;
  always @(negedge CK) E_LATCH <= #1 E;
  assign GCK = CK & E_LATCH;
  // tmrg translate on
endmodule
module S2CGCLRD4 (
    GCK,
    CK,
    E
);
  input CK, E;
  output GCK;
  // tmrg translate off
  reg E_LATCH;
  always @(negedge CK) E_LATCH <= #1 E;
  assign GCK = CK & E_LATCH;
  // tmrg translate on
endmodule
module S2CTIEL (
    ZN
);
  output ZN;
  // tmrg translate off
  assign ZN = 1'b0;
  // tmrg translate on
endmodule
module S2CBUFD16 (
    A,
    Y
);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module S2CBUFD16A (
    A,
    Y
);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module S2CCLKBUFD16 (
    A,
    Y
);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module S2CCLKBUFD16A (
    A,
    Y
);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module S2CCLKBUFD4 (
    A,
    Y
);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module S2CDFFRHQD4 (
    CK,
    D,
    RN,
    Q
);
  input CK, D, RN;
  output Q;
  // tmrg translate off
  reg D_LATCH;
  always @(posedge CK or negedge RN) begin
    if (!RN) D_LATCH <= 0;
    else D_LATCH <= D;
  end
  assign Q = D_LATCH;
  // tmrg translate on
endmodule
module S2CDL01D1 (
    A,
    Y
);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module S2CDL02D1 (
    A,
    Y
);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
