package structs_unpacked_pkg;
  parameter WIDTH = 6;
  typedef struct { 
    logic [1:0] field0;
    logic [WIDTH:0] field1;
    logic [WIDTH * 8 - 1:1] [1:0] [3:4] field2;
  } st0;
endpackage

module structs_unpackedTMR import structs_unpacked_pkg::*; (
  input st0 i0A [2],
  input st0 i0B [2],
  input st0 i0C [2],
  input logic [4:0] [1:0] i1A,
  input logic [4:0] [1:0] i1B,
  input logic [4:0] [1:0] i1C,
  input logic clkA,
  input logic clkB,
  input logic clkC,
  output logic pA,
  output logic pB,
  output logic pC
);
typedef struct { 
  st0 field3;
  logic [1:0] [4:0] [1:0] field4;
} st1;
wor testTmrErrorC;
wor testTmrErrorB;
wor testTmrErrorA;
st1 testA;
st1 testB;
st1 testC;
st1 testVotedA;
st1 testVotedB;
st1 testVotedC;
assign testA.field3 = i0A[1];
assign testB.field3 = i0B[1];
assign testC.field3 = i0C[1];

always_ff @( posedge clkA )
  begin
    testA.field4[0] = i1A;
    testA.field4[1] = testA.field4[0];
  end

always_ff @( posedge clkB )
  begin
    testB.field4[0] = i1B;
    testB.field4[1] = testB.field4[0];
  end

always_ff @( posedge clkC )
  begin
    testC.field4[0] = i1C;
    testC.field4[1] = testC.field4[0];
  end
assign pA =  (^ testVotedA.field3.field0 ) ^ (^ testVotedA.field3.field1 ) ^ (^ testVotedA.field3.field2 ) ^ (^ testVotedA.field4 ) ;
assign pB =  (^ testVotedB.field3.field0 ) ^ (^ testVotedB.field3.field1 ) ^ (^ testVotedB.field3.field2 ) ^ (^ testVotedB.field4 ) ;
assign pC =  (^ testVotedC.field3.field0 ) ^ (^ testVotedC.field3.field1 ) ^ (^ testVotedC.field3.field2 ) ^ (^ testVotedC.field4 ) ;

majorityVoter #(.WIDTH( (((WIDTH>0) ? WIDTH : - WIDTH )+(((((WIDTH*8-1-1)>0) ? (WIDTH*8-1-1) : - ( WIDTH*8-1-1 ) )+1)*2*2)+23) )) testVoterA (
    .inA({>> {testA}}),
    .inB({>> {testB}}),
    .inC({>> {testC}}),
    .out({<< {testVotedA}}),
    .tmrErr(testTmrErrorA)
  );

majorityVoter #(.WIDTH( (((WIDTH>0) ? WIDTH : - WIDTH )+(((((WIDTH*8-1-1)>0) ? (WIDTH*8-1-1) : - ( WIDTH*8-1-1 ) )+1)*2*2)+23) )) testVoterB (
    .inA({>> {testA}}),
    .inB({>> {testB}}),
    .inC({>> {testC}}),
    .out({<< {testVotedB}}),
    .tmrErr(testTmrErrorB)
  );

majorityVoter #(.WIDTH( (((WIDTH>0) ? WIDTH : - WIDTH )+(((((WIDTH*8-1-1)>0) ? (WIDTH*8-1-1) : - ( WIDTH*8-1-1 ) )+1)*2*2)+23) )) testVoterC (
    .inA({>> {testA}}),
    .inB({>> {testB}}),
    .inC({>> {testC}}),
    .out({<< {testVotedC}}),
    .tmrErr(testTmrErrorC)
  );
endmodule

