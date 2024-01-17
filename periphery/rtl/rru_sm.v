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
**  2023/06/05 Pedro Leitao    : Created                                       *
**  2023/07/20 Manuel Viqueira Rodriguez    : rru working for both modes of    *
**                               operation. Send always region header and      *
**                               trailer.                                      *
**  2023/07/27 Manuel Viqueira Rodriguez    : New protocol implemented.        *
**  2024/01/16 Manuel Viqueira Rodriguez    : Remove "crop" mode of operation, *
**                               move FIFO from rru_sm to rru, rewrite FSM to  *
**                               be MOORE machine                              *
**  2024/01/17 Manuel Viqueira Rodriguez    : Removing negedge flop, and       *
**                               registering all rru_sm outputs                *
**                                                                             *
********************************************************************************/


module rru_sm #(
    parameter RRUAddr = 0,
    parameter NumberOfDoubleCols = 32
) (
    // inouts
    input wire clk_i,  // clk base, 40, 20 MHz
    input wire rst_i,  // reset
    input wire frame_pulse_i,  // frame pulse
    input wire any_valid_hit_region_i,  // at least 1 pixel hit detected in the region matrix
    input wire [15:0] pixel_addr_16b_i,  // first encoded pixel address in order (from 0 to NumberOfDoubleCols-1)
    output wire rru_available_o,  // active high, Availability of rru (FIFO not full and rru_sm in IDLE state)
    output wire pe_pixel_reset_o,  // active high to reset pixel hit in submatrix

    //fifo inouts
    input wire fifo_almost_full_i,
    output wire fifo_push_o,
    output wire [16:0] fifo_data_input_o
);

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // tmrg default triplicate

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // registered signals
  reg [16:0] fifo_data_in, fifo_data_in_next;
  wire [16:0] fifo_data_in_nextVoted = fifo_data_in_next;

  reg fifo_push, fifo_push_next;
  wire fifo_push_nextVoted = fifo_push_next;

  reg pe_pixel_reset, pe_pixel_reset_next;
  wire pe_pixel_reset_nextVoted = pe_pixel_reset_next;


  reg [2:0] sm_state, sm_state_next;
  wire [2:0] sm_state_nextVoted = sm_state_next;

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // States FSM
  localparam bit [2:0] Idle = 3'b000;
  localparam bit [2:0] EmptyFrame = 2'b001;
  localparam bit [2:0] StartFrame = 2'b010;
  localparam bit [2:0] Data = 3'b011;
  localparam bit [2:0] FIFOAlmostFull = 3'b100;
  localparam bit [2:0] EndFrame = 3'b101;

  // ///////////////////////////////////////////
  // sequential FSM
  always @(posedge clk_i) begin
    if (rst_i) begin
      sm_state <= Idle;

      fifo_push <= '0;
      pe_pixel_reset <= '0;
      fifo_data_in <= '0;
    end else begin
      sm_state <= sm_state_nextVoted;

      fifo_push <= fifo_push_nextVoted;
      pe_pixel_reset <= pe_pixel_reset_nextVoted;
      fifo_data_in <= fifo_data_in_nextVoted;
    end
  end

  // ///////////////////////////////////////////
  // combinational MOORE FSM, define next state
  always @* begin

    // Default state
    sm_state_next = Idle;

    case (sm_state)
      Idle: begin
        if (frame_pulse_i) begin
          if (any_valid_hit_region_i == 1'b0)
            sm_state_next = EmptyFrame;  // If frame pulse && not pixel hit address read
          else sm_state_next = StartFrame;  // If frame pulse && pixel hit address read
        end else sm_state_next = Idle;
      end

      EmptyFrame: begin
        sm_state_next = Idle;
      end

      StartFrame: begin
        if (fifo_almost_full_i == 1'b1) sm_state_next = FIFOAlmostFull;
        else if (any_valid_hit_region_i == 1'b0) sm_state_next = EndFrame;
        else sm_state_next = Data;
      end

      Data: begin
        if (fifo_almost_full_i == 1'b1) sm_state_next = FIFOAlmostFull;
        else if (any_valid_hit_region_i == 1'b0) sm_state_next = EndFrame;
        else sm_state_next = Data;

      end

      FIFOAlmostFull: begin
        if (fifo_almost_full_i == 1'b1) sm_state_next = FIFOAlmostFull;
        else if (any_valid_hit_region_i == 1'b0) sm_state_next = EndFrame;
        else sm_state_next = Data;

      end

      EndFrame: begin
        sm_state_next = Idle;
      end

      default: sm_state_next = Idle;

    endcase
  end


  // ///////////////////////////////////////////
  // combinational MOORE FSM, FSM output definition
  always @* begin

    // Default outputs values
    fifo_push_next = 1'b0;
    pe_pixel_reset_next = 1'b0;
    fifo_data_in_next = {17{1'b0}};

    case (sm_state_next)
      Idle: begin
        fifo_push_next = 1'b0;
        pe_pixel_reset_next = 1'b0;
        fifo_data_in_next = {17{1'b0}};
      end

      EmptyFrame: begin
        fifo_push_next = 1'b1;
        pe_pixel_reset_next = 1'b0;
        fifo_data_in_next = {
          2'b11, 15'b000000000000000
        };  //all regions empty, write 11 in MSB to indicate empty one
      end

      StartFrame: begin
        fifo_push_next = 1'b1;
        pe_pixel_reset_next = 1'b1;
        fifo_data_in_next = {
          2'b10, pixel_addr_16b_i[14:0]
        };  // Frame not empty, 10 written in MSB together with first hit address
      end

      Data: begin
        fifo_push_next = 1'b1;
        pe_pixel_reset_next = 1'b1;
        fifo_data_in_next = {2'b00, pixel_addr_16b_i[14:0]};  // input data to FIFO
      end

      FIFOAlmostFull: begin
        fifo_push_next = 1'b0;
        pe_pixel_reset_next = 1'b0;
        fifo_data_in_next = {17{1'b0}};

      end

      EndFrame: begin
        fifo_push_next = 1'b1;
        pe_pixel_reset_next = 1'b0;
        fifo_data_in_next = {
          2'b01, 15'b000000000000000
        };  // Frame not empty, 10 written in MSB together with first hit address
      end

      default: begin
        fifo_push_next = 1'b0;
        pe_pixel_reset_next = 1'b0;
        fifo_data_in_next = {17{1'b0}};
      end

    endcase
  end


  // ///////////////////////////////////////////
  // assignation of outputs
  assign pe_pixel_reset_o = pe_pixel_reset;
  assign fifo_push_o = fifo_push;
  assign fifo_data_input_o = fifo_data_in;

  assign rru_IDLE = !(|sm_state);  // fast OR to detect IDLE state
  assign rru_available_o = rru_IDLE && !fifo_almost_full_i;  // calculate availability of rru, FIFO available and rru_sm in IDLE state

endmodule
