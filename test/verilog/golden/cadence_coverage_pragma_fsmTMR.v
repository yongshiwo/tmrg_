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
wor stateTmrErrorC;
wire [1:0] stateVotedC;
wor stateTmrErrorB;
wire [1:0] stateVotedB;
wor stateTmrErrorA;
wire [1:0] stateVotedA;
reg [1:0] stateA;
reg [1:0] stateB;
reg [1:0] stateC;
reg [1:0] state_nextA;
reg [1:0] state_nextB;
reg [1:0] state_nextC;
// pragma state_vector stateA next_state_vector state_nextA
// pragma state_vector stateB next_state_vector state_nextB
// pragma state_vector stateC next_state_vector state_nextC

always @( * )
  begin
    case (stateVotedA)
      2'b00 : state_nextA = 2'b01;
      2'b01 : state_nextA = 2'b10;
      2'b10 : state_nextA = 2'b11;
      2'b11 : state_nextA = 2'b00;
    endcase
  end

always @( * )
  begin
    case (stateVotedB)
      2'b00 : state_nextB = 2'b01;
      2'b01 : state_nextB = 2'b10;
      2'b10 : state_nextB = 2'b11;
      2'b11 : state_nextB = 2'b00;
    endcase
  end

always @( * )
  begin
    case (stateVotedC)
      2'b00 : state_nextC = 2'b01;
      2'b01 : state_nextC = 2'b10;
      2'b10 : state_nextC = 2'b11;
      2'b11 : state_nextC = 2'b00;
    endcase
  end

always @( posedge clock_iA )
  begin
    if (reset_iA)
      stateA <= 2'b00;
    else
      stateA <= state_nextA;
  end

always @( posedge clock_iB )
  begin
    if (reset_iB)
      stateB <= 2'b00;
    else
      stateB <= state_nextB;
  end

always @( posedge clock_iC )
  begin
    if (reset_iC)
      stateC <= 2'b00;
    else
      stateC <= state_nextC;
  end
reg [1:0] state_notmr;
reg [1:0] state_next_notmr;
// pragma state_vector state_notmr next_state_vector state_next_notmr

always @( * )
  begin
    case (state_notmr)
      2'b00 : state_next_notmr = 2'b01;
      2'b01 : state_next_notmr = 2'b10;
      2'b10 : state_next_notmr = 2'b11;
      2'b11 : state_next_notmr = 2'b00;
    endcase
  end

always @( posedge clock_notmr_i )
  begin
    if (reset_notmr_i)
      state_notmr <= 2'b00;
    else
      state_notmr <= state_next_notmr;
  end

majorityVoter #(.WIDTH(2)) stateVoterA (
    .inA(stateA),
    .inB(stateB),
    .inC(stateC),
    .out(stateVotedA),
    .tmrErr(stateTmrErrorA)
  );

majorityVoter #(.WIDTH(2)) stateVoterB (
    .inA(stateA),
    .inB(stateB),
    .inC(stateC),
    .out(stateVotedB),
    .tmrErr(stateTmrErrorB)
  );

majorityVoter #(.WIDTH(2)) stateVoterC (
    .inA(stateA),
    .inB(stateB),
    .inC(stateC),
    .out(stateVotedC),
    .tmrErr(stateTmrErrorC)
  );
endmodule
