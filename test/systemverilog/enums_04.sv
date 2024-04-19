module a();
  typedef enum logic [1:0] {FsmIdle = 2'b00, FsmWait_Sample = 2'b01, FsmTrans = 2'b11} state_t;
  state_t state;
  state_t state_next;
  state_t state_nextVoted = state_next;
endmodule
