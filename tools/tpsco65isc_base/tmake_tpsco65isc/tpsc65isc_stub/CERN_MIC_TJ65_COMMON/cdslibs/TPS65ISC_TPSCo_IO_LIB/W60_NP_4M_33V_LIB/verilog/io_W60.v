
// verilog_lint: waive-start module-filename
`timescale 1ps / 1ps
module IO_BANDS4B_W60_ISC (
    PAD,
    IN,
    OEN,
    IEN,
    OUT
);
  input IEN, IN, OEN;
  inout PAD;
  output OUT;
  // tmrg translate off
  assign PAD = OEN ? IN & OEN : 1'bz;
  assign OUT = PAD & IEN;
  // tmrg translate on
endmodule

module IO_BANDS8B_W60_ISC (
    PAD,
    IN,
    OEN,
    IEN,
    OUT
);
  input IEN, IN, OEN;
  inout PAD;
  output OUT;
  // tmrg translate off
  assign PAD = OEN ? IN & OEN : 1'bz;
  assign OUT = PAD & IEN;
  // tmrg translate on
endmodule

module IO_AIOAC_LOWC_W60_ISC (
    PAD_AIO,
    AIO
);
  inout PAD_AIO;
  inout AIO;
  assign AIO = PAD_AIO;
endmodule
