/*******************************************************************************
**  MOSAIX                                                                     *
**  Copyright (C) 2023 MOSAIX design team, CERN                                *
**  www.cern.ch/mosaix                                                         *
**                                                                             *
**  This IP block is free for HEP experiments and other scientific research    *
**  purposes. Commercial exploitation of a chip containing the IP is not       *
**  permitted.  You can not redistribute the IP without written permission     *
**  from the authors. Any modifications of the IP have to be communicated back *
**  to the authors. The use of the IP should be acknowledged in publications,  *
**  public presentations, user manual, and other documents.                    *
**                                                                             *
**  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
**  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
**  FOR A PARTICULAR PURPOSE.                                                  *
**                                                                             *
**                                                                             *
**  History:                                                                   *
**  2023/07/10 Manuel Viqueira Rodriguez    : Created                          *
**  2023/07/27 Manuel Viqueira Rodriguez    : New protocol implemented         *
**  2023/08/30 Manuel Viqueira Rodriguez    : TMRG implemented                 *
**                                                                             *
********************************************************************************/



module frame_sm (
    input wire clk_i,
    input wire rst_i,
    input wire frame_pulse_i,
    input wire [3:0] frame_counter_i,
    input wire rru_available_all_matrix_i,  // any valid hit in the matrix
    output wire trigger_fifo_push_n_o, // push the value of the integration counter in the trigger fifo
    output wire pe_frame_pulse_global_o,  // gated frame pulse to the PE
    output wire pe_clear_intg_global_o  // gated general intg clear

);
  // tmrg default triplicate

  // signals
  reg trigger_fifo_push, trigger_fifo_push_next;
  wire trigger_fifo_push_nextVoted = trigger_fifo_push_next;

  reg pe_clear_intg, pe_clear_intg_next;
  wire pe_clear_intg_nextVoted = pe_clear_intg_next;

  reg pe_frame_pulse, pe_frame_pulse_next;
  wire pe_frame_pulse_nextVoted = pe_frame_pulse_next;

  reg [1:0] sm_frame_count_state, sm_frame_count_state_next;
  wire [1:0] sm_frame_count_state_nextVoted = sm_frame_count_state_next;


  // States of frame statemachine, for controlling current status of frame
  localparam bit [1:0] Idle = 2'b00;
  localparam bit [1:0] Reading = 2'b10;
  localparam bit [1:0] ClearingIntgReg = 2'b11;

  /////////////////////////////////////////////
  //Management of frames. Keep account of how many frames were skipped when the RRU and control the pulses with the pixel matrix
  always @* begin

    pe_clear_intg_next = 1'b0;
    pe_frame_pulse_next = 1'b0;

    trigger_fifo_push_next = 1'b0;

    case (sm_frame_count_state)
      Idle: begin
        //If a pulse come while nothing is being done, no waiting is needed if the mode is frame drop.
        if (frame_pulse_i) begin

          if (rru_available_all_matrix_i) begin
            sm_frame_count_state_next = Idle;
            pe_clear_intg_next = 1'b1;

          end else begin
            sm_frame_count_state_next = Idle;
            pe_frame_pulse_next = 1'b1;
            trigger_fifo_push_next = 1'b1;

          end
        end else begin
          sm_frame_count_state_next = Idle;
        end

      end
      default: sm_frame_count_state_next = Idle;
    endcase
  end


  always @(posedge clk_i) begin
    if (rst_i) begin

      sm_frame_count_state <= Idle;

      pe_clear_intg <= 1'b0;
      pe_frame_pulse <= 1'b0;



    end else begin

      sm_frame_count_state <= sm_frame_count_state_nextVoted;

      trigger_fifo_push <= trigger_fifo_push_nextVoted;

      pe_clear_intg <= pe_clear_intg_nextVoted;
      pe_frame_pulse <= pe_frame_pulse_nextVoted;



    end
  end

  assign trigger_fifo_push_n_o = !trigger_fifo_push;

  assign pe_frame_pulse_global_o = pe_frame_pulse;
  assign pe_clear_intg_global_o = pe_clear_intg;
  assign pe_clear_ro_global_o = 1'b0;


endmodule
