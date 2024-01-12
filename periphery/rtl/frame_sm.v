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
**  2023/12/06 Manuel Viqueira Rodriguez    : Add trigger FIFO, remove "crop"  *
**                               mode of operation and change functionality    *
**                               according to readout topical 2023/11/24       *
**                                                                             *
********************************************************************************/


module frame_sm (
    // inouts
    input wire clk_i,  // clk base, 40, 20 MHz
    input wire rst_i,  // reset
    input wire frame_pulse_i,  // frame pulse
    input wire all_rru_available_i,  // active high, all rrus are available (FIFOs are not full and rru_sm in IDLE state)
    output wire trigger_fifo_push_n_o,  // push integration counter value in trigger fifo
    output wire frame_pulse_o,  // gated frame pulse to the PE
    output wire drop_frame_pulse_o  // gated general intg clear (drop frame in integration registers)

);

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // tmrg default triplicate

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // signals
  reg trigger_fifo_push;
  reg frame_pulse;
  reg drop_frame_pulse;

  reg [1:0] sm_frame_count_state, sm_frame_count_state_next;
  wire [1:0] sm_frame_count_state_nextVoted = sm_frame_count_state_next;

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // States FSM
  localparam bit [1:0] Idle = 2'b00;
  localparam bit [1:0] Frame = 2'b01;
  localparam bit [1:0] DropFrame = 2'b10;

  // ///////////////////////////////////////////
  // combinational MOORE FSM
  always @* begin

    // Default outputs values
    trigger_fifo_push = 1'b0;
    frame_pulse = 1'b0;
    drop_frame_pulse = 1'b0;

    case (sm_frame_count_state)

      Idle: begin
        // Outputs values
        trigger_fifo_push = 1'b0;
        frame_pulse = 1'b0;
        drop_frame_pulse = 1'b0;

        // next state
        if (frame_pulse_i) begin
          if (all_rru_available_i) sm_frame_count_state_next = Frame;
          else sm_frame_count_state_next = DropFrame;
        end else sm_frame_count_state_next = Idle;

      end

      //send frame pulse to matrix and push integration window in trigger FIFO
      Frame: begin
        // Outputs values
        trigger_fifo_push = 1'b1;
        frame_pulse = 1'b1;
        drop_frame_pulse = 1'b0;

        // next state
        sm_frame_count_state_next = Idle;
      end

      //send drop frame pulse to matrix
      DropFrame: begin
        // Outputs values
        trigger_fifo_push = 1'b0;
        frame_pulse = 1'b0;
        drop_frame_pulse = 1'b1;

        // next state
        sm_frame_count_state_next = Idle;
      end
      default: sm_frame_count_state_next = Idle;

    endcase
  end


  // ///////////////////////////////////////////
  // sequential FSM
  always @(posedge clk_i) begin
    if (rst_i) begin
      sm_frame_count_state <= Idle;
    end else begin
      sm_frame_count_state <= sm_frame_count_state_nextVoted;
    end
  end


  // ///////////////////////////////////////////
  // assignation of outputs
  assign trigger_fifo_push_n_o = !trigger_fifo_push;
  assign frame_pulse_o = frame_pulse;
  assign drop_frame_pulse_o = drop_frame_pulse;

endmodule
