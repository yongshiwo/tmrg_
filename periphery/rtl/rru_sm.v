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


module rru_sm #(
    parameter RRUAddr = 0,
    parameter FifoDepth = 72,
    parameter NumberOfDoubleCols = 32
) (
    input wire clk_i,
    input wire clk_base_fifo_i,
    input wire rst_i,
    input wire pe_frame_pulse_global_i,
    input wire pe_clear_intg_global_i,
    input wire any_valid_hit_region_i,  // any valid hit inside the region
    input wire [15:0] pixel_addr_16b_i,  // resolved pixel hit addr
    input wire [NumberOfDoubleCols-1:0] pe_to_clear_i,  // which PE to clear
    input wire tx_data_load_word_i,
    output wire rru_available_o,
    output wire tx_data_valid_o,
    output wire [16:0] tx_data_17b_o,
    output wire [NumberOfDoubleCols-1:0] perip_frame_o,  // gated frame pulse to the PE
    output wire [NumberOfDoubleCols-1:0] perip_pix_rst_o,  // gated pixel_reset pulse to PE
    output wire [NumberOfDoubleCols-1:0] perip_clr_int_o,  // gated general intg clear
    output wire [NumberOfDoubleCols-1:0] perip_clr_ro_o  // gated general ro clear


);

  // tmrg default triplicate
  // tmrg do_not_triplicate clk_base_fifo_i


  // signals
  reg [1:0] sm_state, sm_state_next;
  wire [1:0] sm_state_nextVoted = sm_state_next;

  reg [16:0] fifo_data_in, fifo_data_in_next;
  wire [16:0] fifo_data_in_nextVoted = fifo_data_in_next;

  reg  [16:0] fifo_data_in_negedge;

  reg fifo_push, fifo_push_next;
  wire fifo_push_nextVoted = fifo_push_next;

  reg [NumberOfDoubleCols-1:0] pe_pixel_reset, pe_pixel_reset_next;
  wire [NumberOfDoubleCols-1:0] pe_pixel_resetVoted = pe_pixel_reset_next;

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
  localparam bit [1:0] FIFOAlmostFull = 2'b11;



  // Pipeline in frame input to ensure proper functionality
  reg frame_pipe;
  always @(posedge clk_i) begin
    if (rst_i) begin
      frame_pipe <= 1'b0;
    end else begin
      frame_pipe <= pe_frame_pulse_global_i;
    end
  end





  always @* begin
    fifo_push_next = 1'b0;
    pe_pixel_reset_next = {NumberOfDoubleCols{1'b0}};
    fifo_data_in_next = {17{1'b0}};

    case (sm_state)
      Idle: begin
        //In case there was a strobe skipped, the state machine will store in the frame 11 in the MSB and a 1 in the LSB.
        if (frame_pipe) begin
          //region empty, write 11 in the MSB and 0 in the LSB to differentiate a skipped frame from an empty one
          if (any_valid_hit_region_i == 1'b0) begin
            sm_state_next = Idle;
            fifo_data_in_next = {2'b11, 15'b000000000000000};
          end  //The frame is the correct and a 10 is written in the MSB together with a hit address
          else begin
            sm_state_next = WriteData;
            fifo_data_in_next = {2'b10, pixel_addr_16b_i[14:0]};
            pe_pixel_reset_next = pe_to_clear_i;
          end

          fifo_push_next = 1'b1;


        end else sm_state_next = Idle;


      end

      WriteData: begin


        //Frame cropped
        if (any_valid_hit_region_i == 1'b0) begin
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
        if (fifo_almost_full == 1'b0) begin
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
      sm_state <= Idle;
      fifo_data_in <= {17{1'b0}};
      fifo_push <= 1'b0;
      pe_pixel_reset <= {NumberOfDoubleCols{1'b0}};

    end else begin
      sm_state <= sm_state_nextVoted;
      fifo_data_in <= fifo_data_in_nextVoted;
      fifo_push <= fifo_push_nextVoted;
      pe_pixel_reset <= pe_pixel_resetVoted;

    end
  end

  //Adding negedge fliplops for ensuring there are not timing violations at the input of the FIFO
  always @(negedge clk_i) begin
    if (rst_i) begin
      fifo_data_in_negedge <= {17{1'b0}};
    end else begin
      fifo_data_in_negedge <= fifo_data_in;
    end
  end


  // fifo wrapper
  fifo_wrapper #(
      .width(17),
      .depth(FifoDepth)
  ) fifo_wrapper (
      .clk_t_i(clk_i),
      .clk_b_i(clk_base_fifo_i),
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

  assign rru_available_o = sm_state[0];  // last bit indicate the state idle, availability of rru indicaqted by this bit

  assign tx_data_valid_o = ~fifo_empty;

  assign perip_pix_rst_o = clk_i ? pe_pixel_reset : {NumberOfDoubleCols{1'b0}};

  assign perip_clr_int_o = {NumberOfDoubleCols{pe_clear_intg_global_i}};
  assign perip_clr_ro_o = {NumberOfDoubleCols{1'b0}};

  assign perip_frame_o = {NumberOfDoubleCols{pe_frame_pulse_global_i}};

endmodule
