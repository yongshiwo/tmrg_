module test(input clock_i,
            input reset_i,
            input clock_notmr_i,
            input reset_notmr_i);

  // tmrg default triplicate
  // tmrg do_not_triplicate clock_notmr_i
  // tmrg do_not_triplicate reset_notmr_i

  reg [1:0] state, state_next;
  wire [1:0] stateVoted = state;
  // pragma state_vector state next_state_vector state_next

  always @(*) begin
    case (stateVoted)
      2'b00: state_next = 2'b01;
      2'b01: state_next = 2'b10;
      2'b10: state_next = 2'b11;
      2'b11: state_next = 2'b00;
    endcase
  end

  always @(posedge clock_i) begin
    if (reset_i) state <= 2'b00;
    else  state <= state_next;
  end

  reg [1:0] state_notmr, state_next_notmr;
  // tmrg do_not_triplicate state_notmr
  // tmrg do_not_triplicate state_next_notmr
  // pragma state_vector state_notmr next_state_vector state_next_notmr

  always @(*) begin
    case (state_notmr)
      2'b00: state_next_notmr = 2'b01;
      2'b01: state_next_notmr = 2'b10;
      2'b10: state_next_notmr = 2'b11;
      2'b11: state_next_notmr = 2'b00;
    endcase
  end

  always @(posedge clock_notmr_i) begin
    if (reset_notmr_i) state_notmr <= 2'b00;
    else  state_notmr <= state_next_notmr;
  end

  // State triplicated and not triplicated
  // pragma state_vector state next_state_vector state_next_notmr
  // pragma state_vector state_notmr next_state_vector state_next
  // pragma state_vector foo next_state_vector state_next
  // pragma state_vector state_notmr next_state_vector bar
endmodule
