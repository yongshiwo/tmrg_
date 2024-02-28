module aTMR;
endmodule

module bTMR (
    input wire bbA,
    input wire bbB,
    input wire bbC
);
endmodule

module cTMR
  import p::*;
(
    input wire ccA,
    input wire ccB,
    input wire ccC
);
endmodule

module dTMR #(
    parameter DD = 1
) (
    input wire ddA,
    input wire ddB,
    input wire ddC
);
endmodule

module eTMR
  import p::*;
#(
    parameter DD = 1
) (
    input wire eeA,
    input wire eeB,
    input wire eeC
);
endmodule

module fTMR;

  aTMR a ();

  bTMR b ();

  cTMR c ();

  dTMR d ();

  eTMR e ();
endmodule

