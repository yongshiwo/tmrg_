package p;
  `ifdef  SIM
    typedef real signal_t;
  `define  ITS_A_REAL
  `else 
    typedef logic signal_t;
  `endif 
endpackage

module tbTMR (
  input wire p::signal_t cA,
  input wire p::signal_t cB,
  input wire p::signal_t cC
);
endmodule

