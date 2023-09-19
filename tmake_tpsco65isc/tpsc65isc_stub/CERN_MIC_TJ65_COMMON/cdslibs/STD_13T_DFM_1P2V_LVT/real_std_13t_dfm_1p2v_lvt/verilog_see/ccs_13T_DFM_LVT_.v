
    `timescale 1ps/1ps
    module DFMGCLRD1(GCK, CK, E);
      input CK, E;
      output GCK;
      // tmrg translate off
      reg E_LATCH;
      always @(negedge CK) E_LATCH <= #1 E;
      assign GCK = CK&E_LATCH;
      // tmrg translate on
    endmodule
    module DFMGCLRD4(GCK, CK, E);
      input CK, E;
      output GCK;
      // tmrg translate off
      reg E_LATCH;
      always @(negedge CK) E_LATCH <= #1 E;
      assign GCK = CK&E_LATCH;
      // tmrg translate on
    endmodule
    module DFMTIEL(ZN);
      output ZN;
      // tmrg translate off
      assign ZN = 1'b0;
      // tmrg translate on
    endmodule
    module DFMCLKBUFD16(A, Y);
      input A;
      output Y;
      // tmrg translate off
      assign Y = A;
      // tmrg translate on
    endmodule
    module DFMCLKBUFD4(A, Y);
      input A;
      output Y;
      // tmrg translate off
      assign Y = A;
      // tmrg translate on
    endmodule
