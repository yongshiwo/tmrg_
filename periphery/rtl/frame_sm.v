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
**  2024/01/16 Manuel Viqueira Rodriguez    : Remove "crop" mode of operation, *
**                               rewrite FSM to be MOORE machine               *
**  2024/01/17 Manuel Viqueira Rodriguez    : Registering all frame_sm outputs *
**                                                                             *
********************************************************************************/


module frame_sm (
    // inouts
    input wire clk_i,  // clk base, 40, 20 MHz
    input wire rst_i,  // reset
    input wire frame_pulse_i,  // frame pulse
    input wire all_rru_available_i,  // active high, all rrus are available (FIFOs are not full and rru_sm in IDLE state)
    output wire integration_window_fifo_push_o,  // push integration counter value in trigger fifo
    output wire frame_pulse_o,  // gated frame pulse to the PE
    output wire drop_frame_pulse_o  // gated general intg clear (drop frame in integration registers)

);

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // tmrg default triplicate

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // registered signals
  reg integration_window_fifo_push, integration_window_fifo_push_next;
  wire integration_window_fifo_push_nextVoted = integration_window_fifo_push_next;

  reg frame_pulse, frame_pulse_next;
  wire frame_pulse_nextVoted = frame_pulse_next;

  reg drop_frame_pulse, drop_frame_pulse_next;
  wire drop_frame_pulse_nextVoted = drop_frame_pulse_next;

  reg [1:0] sm_frame_count_state, sm_frame_count_state_next;
  wire [1:0] sm_frame_count_state_nextVoted = sm_frame_count_state_next;

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // States FSM
  localparam bit [1:0] Idle = 2'b00;
  localparam bit [1:0] Frame = 2'b01;
  localparam bit [1:0] DropFrame = 2'b10;

  // ///////////////////////////////////////////
  // sequential FSM
  always @(posedge clk_i) begin
    if (rst_i) begin
      sm_frame_count_state <= Idle;

      integration_window_fifo_push <= '0;
      frame_pulse <= '0;
      drop_frame_pulse <= '0;
    end else begin
      sm_frame_count_state <= sm_frame_count_state_nextVoted;

      integration_window_fifo_push <= integration_window_fifo_push_nextVoted;
      frame_pulse <= frame_pulse_nextVoted;
      drop_frame_pulse <= drop_frame_pulse_nextVoted;
    end
  end

  // ///////////////////////////////////////////
  // combinational MOORE FSM, define next state
  always @* begin
    // Default state
    sm_frame_count_state_next = Idle;

    case (sm_frame_count_state)

      Idle: begin
        if (frame_pulse_i) begin
          if (all_rru_available_i) sm_frame_count_state_next = Frame;
          else sm_frame_count_state_next = DropFrame;
        end else sm_frame_count_state_next = Idle;

      end

      //send frame pulse to matrix and push integration window in trigger FIFO
      Frame: begin
        sm_frame_count_state_next = Idle;
      end

      //send drop frame pulse to matrix
      DropFrame: begin
        sm_frame_count_state_next = Idle;
      end
      default: sm_frame_count_state_next = Idle;

    endcase
  end


  // ///////////////////////////////////////////
  // combinational MOORE FSM, FSM output definition
  always @* begin
    // Default outputs values
    integration_window_fifo_push_next = 1'b0;
    frame_pulse_next = 1'b0;
    drop_frame_pulse_next = 1'b0;

    case (sm_frame_count_state_next)

      Idle: begin
        integration_window_fifo_push_next = 1'b0;
        frame_pulse_next = 1'b0;
        drop_frame_pulse_next = 1'b0;

      end

      //send frame pulse to matrix and push integration window in trigger FIFO
      Frame: begin
        integration_window_fifo_push_next = 1'b1;
        frame_pulse_next = 1'b1;
        drop_frame_pulse_next = 1'b0;
      end

      //send drop frame pulse to matrix
      DropFrame: begin
        integration_window_fifo_push_next = 1'b0;
        frame_pulse_next = 1'b0;
        drop_frame_pulse_next = 1'b1;
      end
      default: begin
        integration_window_fifo_push_next = 1'b0;
        frame_pulse_next = 1'b0;
        drop_frame_pulse_next = 1'b0;
      end

    endcase
  end

  // ///////////////////////////////////////////
  // assignation of outputs
  assign integration_window_fifo_push_o = integration_window_fifo_push;
  assign frame_pulse_o = frame_pulse;
  assign drop_frame_pulse_o = drop_frame_pulse;

endmodule
