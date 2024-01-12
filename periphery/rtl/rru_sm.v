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
**  2023/12/06 Manuel Viqueira Rodriguez    : Add trigger FIFO, remove "crop"  *
**                               mode of operation and change functionality    *
**                               according to readout topical 2023/11/24       *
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
  // signals
  reg [16:0] fifo_data_in;
  reg fifo_push;
  reg pe_pixel_reset;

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
    if (rst_i) sm_state <= Idle;
    else sm_state <= sm_state_nextVoted;
  end

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  //Adding pipeline pixel address
  reg [14:0] pixel_address_pipeline;

  always @(posedge clk_i) begin
    if (rst_i) begin
      pixel_address_pipeline <= {17{1'b0}};
    end else begin
      pixel_address_pipeline <= pixel_addr_16b_i[14:0];
    end
  end

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  //Adding negedge fliplops for ensuring there are not timing violations at the input of the FIFO (TO BE REVIEWED!)
  reg [16:0] fifo_data_in_negedge;

  always @(negedge clk_i) begin
    if (rst_i) begin
      fifo_data_in_negedge <= {17{1'b0}};
    end else begin
      fifo_data_in_negedge <= fifo_data_in;
    end
  end


  // ///////////////////////////////////////////
  // combinational MOORE FSM
  always @* begin

    // Default outputs values
    fifo_push = 1'b0;
    pe_pixel_reset = 1'b0;
    fifo_data_in = {17{1'b0}};

    case (sm_state)
      Idle: begin
        // Outputs values
        fifo_push = 1'b0;
        pe_pixel_reset = 1'b0;
        fifo_data_in = {17{1'b0}};

        // next state
        if (frame_pulse_i) begin
          if (any_valid_hit_region_i == 1'b0)
            sm_state_next = EmptyFrame;  // If frame pulse && not pixel hit address read
          else sm_state_next = StartFrame;  // If frame pulse && pixel hit address read

        end else sm_state_next = Idle;
      end

      EmptyFrame: begin
        // Outputs values
        fifo_push = 1'b1;
        pe_pixel_reset = 1'b0;
        fifo_data_in = {
          2'b11, 15'b000000000000000
        };  //all regions empty, write 11 in MSB to indicate empty one

        // next state
        sm_state_next = Idle;
      end

      StartFrame: begin
        // Outputs values
        fifo_push = 1'b1;
        pe_pixel_reset = 1'b1;
        fifo_data_in = {
          2'b10, pixel_address_pipeline
        };  // Frame not empty, 10 written in MSB together with first hit address

        // next state
        if (fifo_almost_full_i == 1'b1) sm_state_next = FIFOAlmostFull;
        else if (any_valid_hit_region_i == 1'b0) sm_state_next = EndFrame;
        else sm_state_next = Data;
      end

      Data: begin
        // Outputs values
        fifo_push = 1'b1;
        pe_pixel_reset = 1'b1;
        fifo_data_in = {2'b00, pixel_address_pipeline};  // input data to FIFO

        // next state
        if (fifo_almost_full_i == 1'b1) sm_state_next = FIFOAlmostFull;
        else if (any_valid_hit_region_i == 1'b0) sm_state_next = EndFrame;
        else sm_state_next = Data;

      end

      FIFOAlmostFull: begin
        // Outputs values
        fifo_push = 1'b0;
        pe_pixel_reset = 1'b0;
        fifo_data_in = {17{1'b0}};


        // next state
        if (fifo_almost_full_i == 1'b1) sm_state_next = FIFOAlmostFull;
        else if (any_valid_hit_region_i == 1'b0) sm_state_next = EndFrame;
        else sm_state_next = Data;

      end

      EndFrame: begin
        // Outputs values
        fifo_push = 1'b1;
        pe_pixel_reset = 1'b0;
        fifo_data_in = {
          2'b01, 15'b000000000000000
        };  // Frame not empty, 10 written in MSB together with first hit address

        // next state
        sm_state_next = Idle;
      end

      default: sm_state_next = Idle;

    endcase
  end






  // ///////////////////////////////////////////
  // assignation of outputs
  assign pe_pixel_reset_o = pe_pixel_reset;
  assign fifo_push_o = fifo_push;
  assign fifo_data_input_o = fifo_data_in_negedge;

  assign rru_IDLE = !(|sm_state);  // fast OR to detect IDLE state
  assign rru_available_o = rru_IDLE && !fifo_almost_full_i;  // calculate availability of rru, FIFO available and rru_sm in IDLE state


endmodule
