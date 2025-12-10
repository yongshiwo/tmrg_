module test(input clock_i,
            input reset_i,
            input clock_notmr_i,
            input reset_notmr_i);

  // tmrg default triplicate
  // tmrg do_not_triplicate clock_notmr_i
  // tmrg do_not_triplicate reset_notmr_i

  typedef enum logic [1:0] {ZERO, ONE, TWO, THREE} state_e;

  state_e state, state_next;
  state_e stateVoted = state;
  // pragma state_vector state next_state_vector state_next enum state_e

  always_comb begin
    case (stateVoted)
      ZERO: state_next = ONE;
      ONE: state_next = TWO;
      TWO: state_next = THREE;
      THREE: state_next = ZERO;
    endcase
  end

  always_ff @(posedge clock_i) begin
    if (reset_i) state <= ZERO;
    else  state <= state_next;
  end

  state_e state_notmr, state_next_notmr;
  // tmrg do_not_triplicate state_notmr
  // tmrg do_not_triplicate state_next_notmr
  // pragma state_vector state_notmr next_state_vector state_next_notmr enum state_e

  always_comb begin
    case (state_notmr)
      ZERO: state_next_notmr = ONE;
      ONE: state_next_notmr = TWO;
      TWO: state_next_notmr = THREE;
      THREE: state_next_notmr = ZERO;
    endcase
  end

  always_ff @(posedge clock_notmr_i) begin
    if (reset_notmr_i) state_notmr <= ZERO;
    else  state_notmr <= state_next_notmr;
  end

  // State triplicated and not triplicated
  // pragma state_vector state next_state_vector state_next_notmr enum state_e
  // pragma state_vector state_notmr next_state_vector state_next enum state_e
  // pragma state_vector foo next_state_vector state_next enum state_e
  // pragma state_vector state_notmr next_state_vector bar enum state_e
endmodule
