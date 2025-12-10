module testTMR (
  input clock_iA,
  input clock_iB,
  input clock_iC,
  input reset_iA,
  input reset_iB,
  input reset_iC,
  input clock_notmr_i,
  input reset_notmr_i
);
typedef enum logic [1:0] {ZERO, ONE, TWO, THREE} state_e;
wor stateTmrErrorC;
wor stateTmrErrorB;
wor stateTmrErrorA;
wire state_e stateVotedC;
wire state_e stateVotedB;
wire state_e stateVotedA;
state_e stateA;
state_e stateB;
state_e stateC;
state_e state_nextA;
state_e state_nextB;
state_e state_nextC;
// pragma state_vector stateA next_state_vector state_nextA enum state_e
// pragma state_vector stateB next_state_vector state_nextB enum state_e
// pragma state_vector stateC next_state_vector state_nextC enum state_e

always_comb
  begin
    case (stateVotedA)
      ZERO : state_nextA = ONE;
      ONE : state_nextA = TWO;
      TWO : state_nextA = THREE;
      THREE : state_nextA = ZERO;
    endcase
  end

always_comb
  begin
    case (stateVotedB)
      ZERO : state_nextB = ONE;
      ONE : state_nextB = TWO;
      TWO : state_nextB = THREE;
      THREE : state_nextB = ZERO;
    endcase
  end

always_comb
  begin
    case (stateVotedC)
      ZERO : state_nextC = ONE;
      ONE : state_nextC = TWO;
      TWO : state_nextC = THREE;
      THREE : state_nextC = ZERO;
    endcase
  end

always_ff @( posedge clock_iA )
  begin
    if (reset_iA)
      stateA <= ZERO;
    else
      stateA <= state_nextA;
  end

always_ff @( posedge clock_iB )
  begin
    if (reset_iB)
      stateB <= ZERO;
    else
      stateB <= state_nextB;
  end

always_ff @( posedge clock_iC )
  begin
    if (reset_iC)
      stateC <= ZERO;
    else
      stateC <= state_nextC;
  end
state_e state_notmr;
state_e state_next_notmr;
// pragma state_vector state_notmr next_state_vector state_next_notmr enum state_e

always_comb
  begin
    case (state_notmr)
      ZERO : state_next_notmr = ONE;
      ONE : state_next_notmr = TWO;
      TWO : state_next_notmr = THREE;
      THREE : state_next_notmr = ZERO;
    endcase
  end

always_ff @( posedge clock_notmr_i )
  begin
    if (reset_notmr_i)
      state_notmr <= ZERO;
    else
      state_notmr <= state_next_notmr;
  end

majorityVoter #(.WIDTH(2)) stateVoterA (
    .inA(stateA),
    .inB(stateB),
    .inC(stateC),
    .out({stateVotedA}),
    .tmrErr(stateTmrErrorA)
  );

majorityVoter #(.WIDTH(2)) stateVoterB (
    .inA(stateA),
    .inB(stateB),
    .inC(stateC),
    .out({stateVotedB}),
    .tmrErr(stateTmrErrorB)
  );

majorityVoter #(.WIDTH(2)) stateVoterC (
    .inA(stateA),
    .inB(stateB),
    .inC(stateC),
    .out({stateVotedC}),
    .tmrErr(stateTmrErrorC)
  );
endmodule
