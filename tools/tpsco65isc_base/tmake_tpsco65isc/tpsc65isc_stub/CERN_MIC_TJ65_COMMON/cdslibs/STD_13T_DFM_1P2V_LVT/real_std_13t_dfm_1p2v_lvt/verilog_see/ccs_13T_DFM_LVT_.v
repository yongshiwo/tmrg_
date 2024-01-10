
// verilog_lint: waive-start module-filename
`timescale 1ps / 1ps
module DFMGCLRD1 (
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
module DFMGCLRD4 (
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
module DFMTIEL (
    ZN
);
  output ZN;
  // tmrg translate off
  assign ZN = 1'b0;
  // tmrg translate on
endmodule
module DFMBUFD16 (
    A,
    Y
);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module DFMBUFD16A (
    A,
    Y
);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module DFMCLKBUFD16 (
    A,
    Y
);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module DFMCLKBUFD16A (
    A,
    Y
);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module DFMCLKBUFD4 (
    A,
    Y
);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module DFMDFFRHQD4 (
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
module DFMDL01D1 (
    A,
    Y
);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
module DFMDL02D1 (
    A,
    Y
);
  input A;
  output Y;
  // tmrg translate off
  assign Y = A;
  // tmrg translate on
endmodule
