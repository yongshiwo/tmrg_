module assign_insideTMR;
wire cC;
wire cB;
wire cA;
wire [1:0] aA;
wire [1:0] aB;
wire [1:0] aC;
wire c;
wire bA;
wire bB;
wire bC;
wire dA;
wire dB;
wire dC;
assign bA = aA[1]| (aA inside {0, 1}) ;
assign bB = aB[1]| (aB inside {0, 1}) ;
assign bC = aC[1]| (aC inside {0, 1}) ;
assign dA = aA[1]| (aA inside {bA, cA}) ;
assign dB = aB[1]| (aB inside {bB, cB}) ;
assign dC = aC[1]| (aC inside {bC, cC}) ;

fanout cFanout (
    .in(c),
    .outA(cA),
    .outB(cB),
    .outC(cC)
  );
endmodule

