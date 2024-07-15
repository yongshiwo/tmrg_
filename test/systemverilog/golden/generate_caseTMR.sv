module haTMR (
  input aA,
  input aB,
  input aC,
  input bA,
  input bB,
  input bC,
  output reg sumA,
  output reg sumB,
  output reg sumC,
  output reg coutA,
  output reg coutB,
  output reg coutC
);

always @( aA or bA )
  {coutA, sumA} = aA + bA;

always @( aB or bB )
  {coutB, sumB} = aB + bB;

always @( aC or bC )
  {coutC, sumC} = aC + bC;
initial
  $display("Half adder instantiation");
endmodule

module faTMR (
  input aA,
  input aB,
  input aC,
  input bA,
  input bB,
  input bC,
  input cinA,
  input cinB,
  input cinC,
  output reg sumA,
  output reg sumB,
  output reg sumC,
  output reg coutA,
  output reg coutB,
  output reg coutC
);

always @( aA or bA or cinA )
  {coutA, sumA} = aA + bA + cinA;

always @( aB or bB or cinB )
  {coutB, sumB} = aB + bB + cinB;

always @( aC or bC or cinC )
  {coutC, sumC} = aC + bC + cinC;
initial
  $display("Full adder instantiation");
endmodule

module my_adderTMR (
  input aA,
  input aB,
  input aC,
  input bA,
  input bB,
  input bC,
  input cinA,
  input cinB,
  input cinC,
  output sumA,
  output sumB,
  output sumC,
  output coutA,
  output coutB,
  output coutC
);
parameter ADDER_TYPE = 1;

generate
case (ADDER_TYPE)
    0 : 
      
      haTMR u0 (
          .aA(aA),
          .aB(aB),
          .aC(aC),
          .bA(bA),
          .bB(bB),
          .bC(bC),
          .sumA(sumA),
          .sumB(sumB),
          .sumC(sumC),
          .coutA(coutA),
          .coutB(coutB),
          .coutC(coutC)
          );

    1 : 
      
      faTMR u1 (
          .aA(aA),
          .aB(aB),
          .aC(aC),
          .bA(bA),
          .bB(bB),
          .bC(bC),
          .cinA(cinA),
          .cinB(cinB),
          .cinC(cinC),
          .sumA(sumA),
          .sumB(sumB),
          .sumC(sumC),
          .coutA(coutA),
          .coutB(coutB),
          .coutC(coutC)
          );

  endcase
endgenerate
endmodule

