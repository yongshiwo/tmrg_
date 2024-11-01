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
wire eA;
wire eB;
wire eC;
wire fA;
wire fB;
wire fC;
wire gA;
wire gB;
wire gC;
wire hA;
wire hB;
wire hC;
wire jA;
wire jB;
wire jC;
wire kA;
wire kB;
wire kC;
wire lA;
wire lB;
wire lC;
logic [1:0] iA [3];
logic [1:0] iB [3];
logic [1:0] iC [3];
assign iA = '{2'b00, 2'b01, 2'b11};
assign iB = '{2'b00, 2'b01, 2'b11};
assign iC = '{2'b00, 2'b01, 2'b11};
assign eA = aA inside {[bA:cA], [0:1], 3'd1};
assign eB = aB inside {[bB:cB], [0:1], 3'd1};
assign eC = aC inside {[bC:cC], [0:1], 3'd1};
assign fA = bA inside {1};
assign fB = bB inside {1};
assign fC = bC inside {1};
assign gA = 3'bz11 inside {3'b1?1, 3'b011};
assign gB = 3'bz11 inside {3'b1?1, 3'b011};
assign gC = 3'bz11 inside {3'b1?1, 3'b011};
assign hA = aA inside {iA};
assign hB = aB inside {iB};
assign hC = aC inside {iC};
assign jA = aA inside {[0:1], iA};
assign jB = aB inside {[0:1], iB};
assign jC = aC inside {[0:1], iC};
assign kA = aA inside {1, 0};
assign kB = aB inside {1, 0};
assign kC = aC inside {1, 0};
assign lA = aA inside {[1:0]};
assign lB = aB inside {[1:0]};
assign lC = aC inside {[1:0]};

fanout cFanout (
    .in(c),
    .outA(cA),
    .outB(cB),
    .outC(cC)
  );
endmodule

