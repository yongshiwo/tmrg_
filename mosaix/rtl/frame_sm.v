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

`timescale 1ps / 1ps

module frame_sm (
    input wire clk_i,
    input wire rst_i,
    input wire frame_pulse_i,
    input wire [3:0] frame_counter_i,
    input wire cfg_rru_mode_i,  // 0 -> frame crop, 1 -> frame drop
    input wire [2:0] any_valid_hit_region_i,  // any valid hit in the entire power unit
    output wire [3:0] commited_frame_o,
    output wire pe_frame_pulse_global_o,  // gated frame pulse to the PE
    output wire pe_clear_intg_global_o,  // gated general intg clear
    output wire pe_clear_ro_global_o  // gated general to clear

);
  // tmrg default triplicate

  // signals
  wire any_valid_hit_global;

  reg pe_clear_intg, pe_clear_intg_next;
  wire pe_clear_intg_nextVoted = pe_clear_intg_next;

  reg pe_clear_ro, pe_clear_ro_next;
  wire pe_clear_ro_nextVoted = pe_clear_ro_next;

  reg pe_frame_pulse, pe_frame_pulse_next;
  wire pe_frame_pulse_nextVoted = pe_frame_pulse_next;

  reg [2:0] sm_frame_count_state, sm_frame_count_state_next;
  wire [2:0] sm_frame_count_state_nextVoted = sm_frame_count_state_next;

  reg [3:0] commited_frame, commited_frame_next;
  wire [15:0] commited_frame_nextVoted = commited_frame_next;


  // States of frame statemachine, for controling current status of frame
  localparam bit [2:0] Idle = 3'b000;
  localparam bit [2:0] Waiting = 3'b001;
  localparam bit [2:0] FramePulse = 3'b010;
  localparam bit [2:0] Reading = 3'b011;
  localparam bit [2:0] ClearingReadReg = 3'b100;
  localparam bit [2:0] ClearingIntgReg = 3'b101;

  /////////////////////////////////////////////
  //Management of frames. Keep account of how many frames were skipped when the RRU and control the pulses with the pixel matrix
  always @* begin

    pe_clear_intg_next = 1'b0;
    pe_clear_ro_next = 1'b0;
    pe_frame_pulse_next = 1'b0;

    commited_frame_next = commited_frame;

    case (sm_frame_count_state)
      Idle: begin
        //If a pulse come while nothing is being done, no waiting is needed if the mode is frame drop.
        if (frame_pulse_i && cfg_rru_mode_i) begin
          sm_frame_count_state_next = Reading;
          pe_frame_pulse_next = 1'b1;

          commited_frame_next = frame_counter_i + 1;
        end
        // If a pulse come while nothing is being done, two cycles need to be wait to keep coordination with the Register clear for READ registers.
        else if (frame_pulse_i && !cfg_rru_mode_i) begin
          sm_frame_count_state_next = Waiting;
        end else begin
          sm_frame_count_state_next = Idle;
        end

      end
      Waiting: begin
        // Skip 1 cycle.
        sm_frame_count_state_next = FramePulse;


      end

      FramePulse: begin
        //
        sm_frame_count_state_next = Reading;
        pe_frame_pulse_next = 1'b1;



      end

      Reading: begin
        pe_frame_pulse_next = 1'b0;

        //In case there was a strobe skiped, the state machine must write a Header and a Trailer in the FIFO to denote the missed strobe.
        if (frame_pulse_i && cfg_rru_mode_i) begin
          sm_frame_count_state_next = ClearingIntgReg;
          pe_clear_intg_next = 1'b1;
        end else if (frame_pulse_i && !cfg_rru_mode_i) begin
          sm_frame_count_state_next = ClearingReadReg;
          pe_clear_ro_next = 1'b1;

        end else if ((any_valid_hit_global == 1'b0) && !cfg_rru_mode_i) begin
          sm_frame_count_state_next = Idle;
        end else if ((any_valid_hit_global == 1'b0) && cfg_rru_mode_i) begin
          sm_frame_count_state_next = Idle;
        end else sm_frame_count_state_next = Reading;

      end
      ClearingReadReg: begin
        pe_clear_ro_next = 1'b0;
        sm_frame_count_state_next = FramePulse;

      end
      ClearingIntgReg: begin
        pe_clear_intg_next = 1'b0;
        sm_frame_count_state_next = Reading;

      end
      default: sm_frame_count_state_next = Idle;
    endcase


  end


  always @(posedge clk_i) begin
    if (rst_i) begin

      sm_frame_count_state <= #1 Idle;

      commited_frame <= #1 4'b0000;

      pe_clear_intg <= #1 1'b0;
      pe_clear_ro <= #1 1'b0;
      pe_frame_pulse <= #1 1'b0;



    end else begin

      sm_frame_count_state <= #1 sm_frame_count_state_nextVoted;
      commited_frame <= #1 commited_frame_nextVoted;
      pe_clear_intg <= #1 pe_clear_intg_nextVoted;
      pe_clear_ro <= #1 pe_clear_ro_nextVoted;
      pe_frame_pulse <= #1 pe_frame_pulse_nextVoted;



    end
  end

  assign any_valid_hit_global = |any_valid_hit_region_i;

  assign commited_frame_o = commited_frame;

  assign pe_frame_pulse_global_o = pe_frame_pulse;
  assign pe_clear_intg_global_o = pe_clear_intg;
  assign pe_clear_ro_global_o = pe_clear_ro;


endmodule
