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
**  2023/07/20 Manuel Viqueira Rodriguez    : rru working for both modes of operation. Send always region header and trailer.  *
**  2023/07/27 Manuel Viqueira Rodriguez    : New protocol implemented.        *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps
module rru_sm #(
    parameter RRUAddr = 0,
    parameter FifoDepth = 72,
    parameter NumberOfDoubleCols = 32
) (
    input wire clk_i,
    input wire clk_base_fifo_i,
    input wire rst_i,
    input wire cfg_rru_mode_i,  // 0 -> frame crop, 1 -> frame drop
    input wire [3:0] commited_frame_i,
    input wire pe_frame_pulse_global_i,
    input wire pe_clear_intg_global_i,
    input wire pe_clear_ro_global_i,
    input wire any_valid_hit_region_i,  // any valid hit inside the region
    input wire [15:0] pixel_addr_16b_i,  // resolved pixel hit addr
    input wire [NumberOfDoubleCols-1:0] pe_to_clear_i,  // which PE to clear
    input wire [3:0] frame_counter_i,  //frame counter
    input wire frame_counter_overflow_i,  //frame counter overflowing the counter size
    input wire tx_data_load_word_i,
    output wire tx_data_valid_o,
    output wire [16:0] tx_data_17b_o,
    output wire [NumberOfDoubleCols-1:0] perip_frame_o,  // gated frame pulse to the PE
    output wire [NumberOfDoubleCols-1:0] perip_pix_rst_o,  // gated pixel_reset pulse to PE
    output wire [NumberOfDoubleCols-1:0] perip_clr_int_o,  // gated general intg clear
    output wire [NumberOfDoubleCols-1:0] perip_clr_ro_o  // gted generat ro clear


);

  // tmrg default triplicate
  // tmrg do_not_triplicate fifo_empty
  // tmrg do_not_triplicate fifo_almost_empty
  // tmrg do_not_triplicate fifo_half_full
  // tmrg do_not_triplicate fifo_almost_full
  // tmrg do_not_triplicate fifo_full
  // tmrg do_not_triplicate fifo_error
  // tmrg do_not_triplicate tx_data_17b_o


  // signals
  reg [1:0] sm_state, sm_state_next;
  wire [1:0] sm_stateVoted = sm_state_next;

  reg [16:0] fifo_data_in, fifo_data_in_next;
  wire [16:0] fifo_data_inVoted = fifo_data_in_next;

  reg  [16:0] fifo_data_in_negedge;

  reg fifo_push, fifo_push_next;
  wire fifo_pushVoted = fifo_push_next;

  reg [NumberOfDoubleCols-1:0] pe_pixel_reset, pe_pixel_reset_next;
  wire [NumberOfDoubleCols-1:0] pe_pixel_resetVoted = pe_pixel_reset_next;

  reg [3:0] written_frame_counter, written_frame_counter_next;
  wire [3:0] written_frame_counter_nextVoted = written_frame_counter_next;

  reg  [4:0] written_frame_counter_current;

  reg written_frame_counter_overflow, written_frame_counter_overflow_next;
  wire written_frame_counter_overflow_nextVoted = written_frame_counter_overflow_next;


  //fifo connections
  wire fifo_empty;
  wire fifo_almost_empty;
  wire fifo_half_full;
  wire fifo_almost_full;
  wire fifo_full;
  wire fifo_error;
  wire fifo_pop_n;
  assign fifo_pop_n = ~tx_data_load_word_i;
  wire fifo_push_n;
  assign fifo_push_n = ~fifo_push;
  wire [1:0] rru_addr = RRUAddr;

  //////////////////////////////
  // States of sm statemachine for
  localparam bit [1:0] Idle = 2'b00;
  localparam bit [1:0] WriteData = 2'b01;
  localparam bit [1:0] FIFOAlmostFull = 2'b10;

  always @* begin
    fifo_push_next = 1'b0;
    pe_pixel_reset_next = 1'b0;
    fifo_data_in_next = {17{1'b0}};

    written_frame_counter_next = written_frame_counter;
    written_frame_counter_overflow_next = written_frame_counter_overflow;

    case (sm_state)
      Idle: begin
        //In case there was a strobe skiped, the state machine will store in the frame 11 in the MSB and a 1 in the LSB.
        if ((fifo_almost_full == 1'b0) && ((written_frame_counter < frame_counter_i) || (written_frame_counter_overflow != frame_counter_overflow_i))) begin
          written_frame_counter_current = (written_frame_counter + 1);

          //If there is a new frame not skipped, read it
          if ((( written_frame_counter_current[3:0] == frame_counter_i) && !cfg_rru_mode_i) || ((written_frame_counter_current[3:0] == commited_frame_i) && cfg_rru_mode_i)) begin

            //region empty, write 11 in the MSB and 0 in the LSB to differenciate a skipped frame from an empty one
            if (any_valid_hit_region_i == 1'b0) begin
              sm_state_next = Idle;
              fifo_data_in_next = {2'b11, 15'b000000000000000};
            end

        //The frame is the correct and a 10 is written in the MSB together with a hit adress
            else begin
              sm_state_next = WriteData;
              fifo_data_in_next = {2'b10, pixel_addr_16b_i[14:0]};
              pe_pixel_reset_next = pe_to_clear_i;
            end


            //The frame was skipped
          end else begin
            fifo_data_in_next = {2'b11, 15'b000000000000001};
            sm_state_next = Idle;
          end

          fifo_push_next = 1'b1;

          written_frame_counter_next = written_frame_counter + 1;
          if (written_frame_counter_next == 4'b0000)
            written_frame_counter_overflow_next = !written_frame_counter_overflow;


        end else sm_state_next = Idle;


      end

      WriteData: begin


        //Frame cropped
        if ((((written_frame_counter < frame_counter_i) || (written_frame_counter_overflow != frame_counter_overflow_i)))  && !cfg_rru_mode_i) begin
          sm_state_next = Idle;
          fifo_data_in_next = {2'b01, 15'b000000000000001};
          fifo_push_next = 1'b1;

          //Frame finished
        end else if (any_valid_hit_region_i == 1'b0) begin
          sm_state_next = Idle;
          fifo_data_in_next = {2'b01, 15'b000000000000000};
          fifo_push_next = 1'b1;

          //FIFO almost full
        end else if (fifo_almost_full == 1'b1) begin
          sm_state_next = FIFOAlmostFull;

          //Continue reading frame
        end else begin
          sm_state_next = WriteData;
          fifo_data_in_next = {2'b00, pixel_addr_16b_i[14:0]};
          pe_pixel_reset_next = pe_to_clear_i;
          fifo_push_next = 1'b1;

        end

      end
      FIFOAlmostFull: begin

        //Frame cropped
        if ((((written_frame_counter < frame_counter_i) || (written_frame_counter_overflow != frame_counter_overflow_i)))  && !cfg_rru_mode_i) begin
          sm_state_next = Idle;
          fifo_data_in_next = {2'b01, 15'b000000000000001};
          fifo_push_next = 1'b1;

          //Continue reading frame
        end else if (fifo_almost_full == 1'b0) begin
          sm_state_next = WriteData;
          fifo_data_in_next = {2'b00, pixel_addr_16b_i[14:0]};
          pe_pixel_reset_next = pe_to_clear_i;
          fifo_push_next = 1'b1;

          //FIFO almost full
        end else begin
          sm_state_next = FIFOAlmostFull;
        end

      end

      default: sm_state_next = Idle;




    endcase
  end

  always @(posedge clk_i) begin
    if (rst_i) begin
      sm_state <= #1 Idle;
      fifo_data_in <= #1{17{1'b0}};
      fifo_push <= #1 1'b0;
      pe_pixel_reset <= #1{NumberOfDoubleCols{1'b0}};

      written_frame_counter <= #1 4'b0000;
      written_frame_counter_overflow <= #1 1'b0;



    end else begin
      sm_state <= #1 sm_stateVoted;
      fifo_data_in <= #1 fifo_data_inVoted;
      fifo_push <= #1 fifo_pushVoted;
      pe_pixel_reset <= #1 pe_pixel_resetVoted;

      written_frame_counter <= #1 written_frame_counter_nextVoted;
      written_frame_counter_overflow <= #1 written_frame_counter_overflow_nextVoted;



    end
  end

  //Adding negedge fliplops for ensuring there are not timing violations at the input of the FIFO
  always @(negedge clk_i) begin
    if (rst_i) begin
      fifo_data_in_negedge <= #1{17{1'b0}};
    end else begin
      fifo_data_in_negedge <= #1 fifo_data_in;
    end
  end


  // fifo wrapper
  fifo_wrapper #(
      .width(17),
      .depth(FifoDepth)
  ) fifo_wrapper (
      .clk(clk_base_fifo_i),
      .rst_i(rst_i),
      .push_req_n(fifo_push_n),
      .pop_req_n(fifo_pop_n),
      .data_in(fifo_data_in_negedge),
      .empty(fifo_empty),
      .almost_empty(fifo_almost_empty),
      .half_full(fifo_half_full),
      .almost_full(fifo_almost_full),
      .full(fifo_full),
      .error(fifo_error),
      .data_out(tx_data_17b_o)
  );

  assign tx_data_valid_o = ~fifo_empty;

  //assign written_frame_counter_current = (written_frame_counter + 1);

  //!fifo_almost_full was included to avoid 1 second glitchs due to the #1 delay of the signal pe_pixel_reset
  assign perip_pix_rst_o = (clk_i && !fifo_almost_full) ? pe_pixel_reset : {NumberOfDoubleCols{1'b0}};

  assign perip_clr_int_o = {NumberOfDoubleCols{pe_clear_intg_global_i}};
  assign perip_clr_ro_o = {NumberOfDoubleCols{pe_clear_ro_global_i}};

  assign perip_frame_o = {NumberOfDoubleCols{pe_frame_pulse_global_i}};

endmodule
