// Filename        : fsm_enums_variable.sv
// Description     : FSM implementation using enums, with Voted signal declared as a variable (logic), not a net (wire).
// Author          : Adrian Fiergolski <Adrian.Fiergolski@cern.ch>
// Created On      : Wed Feb  4 13:42:02 2026
//
// Copyright (c) 2026 by CERN.

module fsm_enums_variable
  (
   input logic  clk_i,
   input logic  rst_ni,
  
   output logic transfer_o
   );
    
    typedef enum logic[1:0] {IDLE, TRANSFER, STOP} state_t;

    state_t state, stateVoted, nState;
    assign stateVoted = state;

    always_comb begin : FSM_COMB
        transfer_o = 0;
        
        case(stateVoted)
          IDLE:
            nState = TRANSFER;
          
          TRANSFER: begin
              transfer_o = 1'b1;
              nState = STOP;
          end
          
          STOP:
            nState = IDLE;
        endcase // case (state)
    end // block: FSM_COMB
    
    always_ff @(posedge clk_i or negedge rst_ni ) begin : FSM_SEQ
        if( !rst_ni)
          state <= IDLE;
        else
          state <= nState;
    end

endmodule // fsm_enums_variable
