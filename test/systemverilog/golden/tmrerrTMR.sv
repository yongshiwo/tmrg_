module testTMR(
  input logic resetA,
  input logic resetB,
  input logic resetC,
  input logic [7:0] rwmemA [5:0],
  input logic [7:0] rwmemB [5:0],
  input logic [7:0] rwmemC [5:0]
);
wor rwmemVotedTmrErrorC;
wor rwmemVotedTmrErrorB;
wor rwmemVotedTmrErrorA;
wire [7:0] rwmemVotedA [5:0];
wire [7:0] rwmemVotedB [5:0];
wire [7:0] rwmemVotedC [5:0];
logic Clk_gated_enableA;
logic Clk_gated_enableB;
logic Clk_gated_enableC;
assign Clk_gated_enableA = resetA||rwmemTmrErrorA;
assign Clk_gated_enableB = resetB||rwmemTmrErrorB;
assign Clk_gated_enableC = resetC||rwmemTmrErrorC;
genvar gen_rwmemVotedVoterA0;

generate
  for(gen_rwmemVotedVoterA0 = ((5>0) ? 0 : 5);gen_rwmemVotedVoterA0<=((5>0) ? 5 : 0);gen_rwmemVotedVoterA0 = gen_rwmemVotedVoterA0+1)
    begin : gen_rwmemVotedVoterA0_fanout 

      majorityVoter #(.WIDTH(8)) rwmemVotedVoterA (
          .inA(rwmemA[gen_rwmemVotedVoterA0]),
          .inB(rwmemB[gen_rwmemVotedVoterA0]),
          .inC(rwmemC[gen_rwmemVotedVoterA0]),
          .out(rwmemVotedA[gen_rwmemVotedVoterA0]),
          .tmrErr(rwmemTmrErrorA)
          );
    end

endgenerate
genvar gen_rwmemVotedVoterB0;

generate
  for(gen_rwmemVotedVoterB0 = ((5>0) ? 0 : 5);gen_rwmemVotedVoterB0<=((5>0) ? 5 : 0);gen_rwmemVotedVoterB0 = gen_rwmemVotedVoterB0+1)
    begin : gen_rwmemVotedVoterB0_fanout 

      majorityVoter #(.WIDTH(8)) rwmemVotedVoterB (
          .inA(rwmemA[gen_rwmemVotedVoterB0]),
          .inB(rwmemB[gen_rwmemVotedVoterB0]),
          .inC(rwmemC[gen_rwmemVotedVoterB0]),
          .out(rwmemVotedB[gen_rwmemVotedVoterB0]),
          .tmrErr(rwmemTmrErrorB)
          );
    end

endgenerate
genvar gen_rwmemVotedVoterC0;

generate
  for(gen_rwmemVotedVoterC0 = ((5>0) ? 0 : 5);gen_rwmemVotedVoterC0<=((5>0) ? 5 : 0);gen_rwmemVotedVoterC0 = gen_rwmemVotedVoterC0+1)
    begin : gen_rwmemVotedVoterC0_fanout 

      majorityVoter #(.WIDTH(8)) rwmemVotedVoterC (
          .inA(rwmemA[gen_rwmemVotedVoterC0]),
          .inB(rwmemB[gen_rwmemVotedVoterC0]),
          .inC(rwmemC[gen_rwmemVotedVoterC0]),
          .out(rwmemVotedC[gen_rwmemVotedVoterC0]),
          .tmrErr(rwmemTmrErrorC)
          );
    end

endgenerate
endmodule
