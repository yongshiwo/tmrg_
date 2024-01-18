module testTMR(
  input logic  resetA ,
  input logic  resetB ,
  input logic  resetC ,
  input logic [7:0] rwmemA [5:0],
  input logic [7:0] rwmemB [5:0],
  input logic [7:0] rwmemC [5:0]
);
wor rwmemTmrErrorC;
wire [7:0] rwmemVotedC [ 5 : 0 ] ;
wor rwmemTmrErrorB;
wire [7:0] rwmemVotedB [ 5 : 0 ] ;
wor rwmemTmrErrorA;
wire [7:0] rwmemVotedA [ 5 : 0 ] ;
logic  Clk_gated_enableA ;
logic  Clk_gated_enableB ;
logic  Clk_gated_enableC ;
assign Clk_gated_enableA =  resetA||rwmemTmrErrorA;
assign Clk_gated_enableB =  resetB||rwmemTmrErrorB;
assign Clk_gated_enableC =  resetC||rwmemTmrErrorC;
genvar gen_rwmemVoterA;

generate
  for(gen_rwmemVoterA =  ((5>0) ? 0 : 5);gen_rwmemVoterA<=((5>0) ? 5 : 0);gen_rwmemVoterA =  gen_rwmemVoterA+1)
    begin : gen_rwmemVoterA_fanout 

      majorityVoter #(.WIDTH(8)) rwmemVoterA (
          .inA(rwmemA[gen_rwmemVoterA] ),
          .inB(rwmemB[gen_rwmemVoterA] ),
          .inC(rwmemC[gen_rwmemVoterA] ),
          .out(rwmemVotedA[gen_rwmemVoterA] ),
          .tmrErr(rwmemTmrErrorA)
          );
    end

endgenerate
genvar gen_rwmemVoterB;

generate
  for(gen_rwmemVoterB =  ((5>0) ? 0 : 5);gen_rwmemVoterB<=((5>0) ? 5 : 0);gen_rwmemVoterB =  gen_rwmemVoterB+1)
    begin : gen_rwmemVoterB_fanout 

      majorityVoter #(.WIDTH(8)) rwmemVoterB (
          .inA(rwmemA[gen_rwmemVoterB] ),
          .inB(rwmemB[gen_rwmemVoterB] ),
          .inC(rwmemC[gen_rwmemVoterB] ),
          .out(rwmemVotedB[gen_rwmemVoterB] ),
          .tmrErr(rwmemTmrErrorB)
          );
    end

endgenerate
genvar gen_rwmemVoterC;

generate
  for(gen_rwmemVoterC =  ((5>0) ? 0 : 5);gen_rwmemVoterC<=((5>0) ? 5 : 0);gen_rwmemVoterC =  gen_rwmemVoterC+1)
    begin : gen_rwmemVoterC_fanout 

      majorityVoter #(.WIDTH(8)) rwmemVoterC (
          .inA(rwmemA[gen_rwmemVoterC] ),
          .inB(rwmemB[gen_rwmemVoterC] ),
          .inC(rwmemC[gen_rwmemVoterC] ),
          .out(rwmemVotedC[gen_rwmemVoterC] ),
          .tmrErr(rwmemTmrErrorC)
          );
    end

endgenerate
endmodule
