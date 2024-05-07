module tbTMR;
wire aA;
wire aB;
wire aC;
wire bA;
wire bB;
wire bC;
wire cA;
wire cB;
wire cC;
assign {cA, bA} = {3{aA}};
assign {cB, bB} = {3{aB}};
assign {cC, bC} = {3{aC}};
endmodule

