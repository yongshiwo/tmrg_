
    `timescale 1ps/1ps
    module S2CGCLRD1(GCK, CK, E);
      input CK, E;
      output GCK;
      // tmrg translate off
      reg E_LATCH;
      always @(negedge CK) E_LATCH <= #1 E;
      assign GCK = CK&E_LATCH;
      // tmrg translate on
    endmodule
    module S2CGCLRD4(GCK, CK, E);
      input CK, E;
      output GCK;
      // tmrg translate off
      reg E_LATCH;
      always @(negedge CK) E_LATCH <= #1 E;
      assign GCK = CK&E_LATCH;
      // tmrg translate on
    endmodule
    module S2CTIEL(ZN);
      output ZN;
      // tmrg translate off
      assign ZN = 1'b0;
      // tmrg translate on
    endmodule
    module S2CCLKBUFD16(A, Y);
      input A;
      output Y;
      // tmrg translate off
      assign Y = A;
      // tmrg translate on
    endmodule
    module S2CCLKBUFD4(A, Y);
      input A;
      output Y;
      // tmrg translate off
      assign Y = A;
      // tmrg translate on
    endmodule
