module m1 (
    input a,
    input b,
    input c,
    input d
);
endmodule

module m2TMR (
    input aA,
    input aB,
    input aC,
    input bA,
    input bB,
    input bC,
    input cA,
    input cB,
    input cC,
    input dA,
    input dB,
    input dC
);
  wor  dTmrErrorC;
  wire dVotedC;
  wor  bTmrErrorC;
  wire bVotedC;
  wor  dTmrErrorB;
  wire dVotedB;
  wor  bTmrErrorB;
  wire bVotedB;
  wor  dTmrErrorA;
  wire dVotedA;
  wor  bTmrErrorA;
  wire bVotedA;
  wor  aTmrError;
  wor  cTmrError;
  wire a;
  wire c;
  wor  bVotedTmrError;
  wire bVoted;

  m1 m1_inst (
      .a(!a),
      .b(bVoted),
      .c(c),
      .d(!dVoted)
  );

  majorityVoter aVoter (
      .inA(aA),
      .inB(aB),
      .inC(aC),
      .out(a),
      .tmrErr(aTmrError)
  );

  majorityVoter bVotedVoter (
      .inA(bVotedA),
      .inB(bVotedB),
      .inC(bVotedC),
      .out(bVoted),
      .tmrErr(bVotedTmrError)
  );

  majorityVoter cVoter (
      .inA(cA),
      .inB(cB),
      .inC(cC),
      .out(c),
      .tmrErr(cTmrError)
  );

  majorityVoter bVoterA (
      .inA(bA),
      .inB(bB),
      .inC(bC),
      .out(bVotedA),
      .tmrErr(bTmrErrorA)
  );

  majorityVoter dVoterA (
      .inA(dA),
      .inB(dB),
      .inC(dC),
      .out(dVotedA),
      .tmrErr(dTmrErrorA)
  );

  majorityVoter bVoterB (
      .inA(bA),
      .inB(bB),
      .inC(bC),
      .out(bVotedB),
      .tmrErr(bTmrErrorB)
  );

  majorityVoter dVoterB (
      .inA(dA),
      .inB(dB),
      .inC(dC),
      .out(dVotedB),
      .tmrErr(dTmrErrorB)
  );

  majorityVoter bVoterC (
      .inA(bA),
      .inB(bB),
      .inC(bC),
      .out(bVotedC),
      .tmrErr(bTmrErrorC)
  );

  majorityVoter dVoterC (
      .inA(dA),
      .inB(dB),
      .inC(dC),
      .out(dVotedC),
      .tmrErr(dTmrErrorC)
  );
endmodule
