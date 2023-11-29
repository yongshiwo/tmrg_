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
**  2023/07/10 Manuel Viqueira    : Created                                    *
**  2023/07/20 Manuel Viqueira Rodriguez    : rru working for both modes of operation. Send always region header and trailer.  *
**  2023/07/27 Manuel Viqueira Rodriguez    : New protocol implemented         *
**  2023/08/30 Manuel Viqueira Rodriguez    : TMRG implemented                 *
**                                                                             *
********************************************************************************/



module tru_sm #(
    parameter NrOfRrus = 4
) (
    input wire clk_i,
    input wire rst_i,
    input wire [NrOfRrus-1:0] rru_tx_data_valid_i,
    input wire [NrOfRrus*17-1:0] rru_tx_data_17b_i,
    input wire tx_data_load_word_i,
    input wire [7:0] checksum_i,

    output wire start_checksum_o,
    output wire [NrOfRrus-1:0] rru_tx_data_load_o,
    output wire [15:0] tx_data_16b_o
);
  // tmrg default triplicate

  // signals
  reg [15:0] tx_data_16b_next;
  wire [15:0] tx_data_16b_nextVoted = tx_data_16b_next;

  reg [NrOfRrus-1:0] rru_tx_data_load_next;
  wire [NrOfRrus-1:0] rru_tx_data_load_nextVoted = rru_tx_data_load_next;

  reg [1:0] region_beign_read, region_beign_read_next;
  wire [1:0] region_beign_read_nextVoted = region_beign_read_next;

  reg [1:0] region_beign_read_following, region_beign_read_following_next;
  wire [1:0] region_beign_read_following_nextVoted = region_beign_read_following_next;

  reg [10:0] frame_counter_read, frame_counter_read_next;
  wire [10:0] frame_counter_read_nextVoted = frame_counter_read_next;

  reg start_checksum_next;
  wire start_checksum_nextVoted = start_checksum_next;

  reg complete, complete_following;
  reg tx_data_load_word_delayed;
  reg change_region, change_region_next;
  wire change_region_nextVoted = change_region_next;

  reg change_region_complete, change_region_complete_next;
  wire change_region_complete_nextVoted = change_region_complete_next;

  reg [1:0] sm_state, sm_state_next;
  wire [1:0] sm_state_nextVoted = sm_state_next;

  reg [NrOfRrus-1:0] region_complete, region_complete_next;
  wire [NrOfRrus-1:0] region_complete_nextVoted = region_complete_next;

  reg [NrOfRrus-1:0] rru_tx_data_load;

  reg [15:0] tx_data_16b;
  reg start_checksum;
  reg [3:0] region_checked;
  reg data_lost;

  //////////////////////////////
  //Communication link word parameters
  localparam bit MSBData = 1'b0;
  //localparam MSBDataExtension = 5'b11001;
  localparam bit [4:0] MSBTileHeader = 5'b10110;
  localparam bit [2:0] MSBRegionHeader = 3'b100;
  localparam bit [4:0] MSBEmptyFrame = 5'b11000;
  localparam bit [3:0] MSBTileTrailer = 4'b1010;
  localparam bit [2:0] MSBReadoutStatus_1 = 3'b111;
  localparam bit [3:0] MSBReadoutStatus_2_3 = 4'b1101;
  //localparam bit [2:0] MSBidle = 3'b101;
  localparam bit [15:0] IdleWord = 16'hBEEF;

  //////////////////////////////
  // States of sm statemachine for TRU
  localparam bit [1:0] Idle = 2'b00;
  localparam bit [1:0] RegionHeader = 2'b01;
  localparam bit [1:0] Data = 2'b10;




  wire [1:0] control_bits = rru_tx_data_17b_i[16+region_beign_read*17-:2];

  // Top TRU fsm
  always @* begin


    if (tx_data_load_word_i) begin

      start_checksum_next = 1'b1;
      change_region_next = 1'b0;
      rru_tx_data_load_next = {NrOfRrus{1'b0}};
      tx_data_16b_next = 16'hBEEF;
      region_complete_next = region_complete;
      frame_counter_read_next = frame_counter_read;
      data_lost = 1'b0;

      case (sm_state)
        Idle: begin
          start_checksum_next  = 1'b0;
          region_complete_next = 3'd0;

          if (!(rru_tx_data_valid_i == 0)) begin
            frame_counter_read_next = frame_counter_read + 1;
            //analyze which regions are empty to skip them
            for (int i = 0; i < NrOfRrus; i++) begin
              if (rru_tx_data_17b_i[16+i*17-:2] == 2'b11) begin
                region_complete_next[i] = 3'd1;
                if (rru_tx_data_17b_i[i*17+:1] == 1'b1) data_lost = 1'b1;
              end
            end
            start_checksum_next   = 1'b0;
            rru_tx_data_load_next = region_complete_next;
            if (&region_complete_next) begin
              sm_state_next = Idle;
              tx_data_16b_next = {MSBEmptyFrame, frame_counter_read};
            end else begin
              sm_state_next = RegionHeader;
              change_region_next = 1'b1;
              tx_data_16b_next = {MSBTileHeader, 3'b000, 8'b00000000};  //Tile address to be added
            end
          end else begin
            sm_state_next = Idle;
            tx_data_16b_next = 16'hBEEF;
          end
        end

        RegionHeader: begin
          tx_data_16b_next = {MSBRegionHeader, region_beign_read, frame_counter_read};
          sm_state_next = Data;
        end

        Data: begin
          rru_tx_data_load_next = {{(NrOfRrus - 1) {1'b0}}, 1'b1} << region_beign_read;
          if (control_bits == 2'b01) begin
            region_complete_next[region_beign_read] = 1'b1;
            if (&(region_complete | rru_tx_data_load_next)) begin
              tx_data_16b_next = {MSBTileTrailer, checksum_i, 4'b0000};
              sm_state_next = Idle;
            end else begin
              tx_data_16b_next = {MSBRegionHeader, region_beign_read_following, frame_counter_read};
              change_region_next = 1'b1;
              sm_state_next = Data;
            end
          end else begin
            tx_data_16b_next = {3'd0, rru_tx_data_17b_i[region_beign_read*17+:15]};
            sm_state_next = Data;
          end

        end


        default: sm_state_next = Idle;
      endcase


    end else begin

      start_checksum_next = start_checksum;
      change_region_next = change_region;
      rru_tx_data_load_next = rru_tx_data_load;
      tx_data_16b_next = tx_data_16b;
      region_complete_next = region_complete;
      frame_counter_read_next = frame_counter_read;
      sm_state_next = sm_state;



    end
  end



  //Selection of the region to be read. Note how it goes in order and goes one step back at the end of the frame, when the counter reach the number of regions
  always @* begin

    region_beign_read_next = region_beign_read;
    region_beign_read_following_next = region_beign_read_following;


    complete = 1'b0;
    complete_following = 1'b0;

    region_checked = 4'd0;

    change_region_complete_next = change_region_complete;

    if (change_region && !change_region_complete) begin
      change_region_complete_next = 1'b1;

      //Next frame starting, increase frame counter and read previous region to avoid reading always in same order
      if (!(|region_complete)) begin
        if (region_beign_read == 2'b00) begin
          region_beign_read_next = 2'b10;
          region_beign_read_following_next = 2'b00;
        end else begin
          region_beign_read_next = region_beign_read - 1;
          region_beign_read_following_next = region_beign_read;
        end
      end  //Continue reading the frame in the following region
      else begin

        for (int j = 0; j < NrOfRrus; j++) begin
          region_checked = j + region_beign_read + 1;
          if (region_checked >= NrOfRrus) region_checked = region_checked - NrOfRrus;
          if (!region_complete[region_checked]) begin
            if (!complete) begin
              region_beign_read_next = region_checked;
              complete = 1'b1;
            end else if (!complete_following) begin
              region_beign_read_following_next = region_checked;
              complete_following = 1'b1;
            end
          end
        end


      end
    end else if (!change_region) change_region_complete_next = 1'b0;


  end


  always @(posedge clk_i) begin
    if (rst_i) begin
      tx_data_16b <= {16{1'b0}};
      rru_tx_data_load <= {NrOfRrus{1'b0}};

      region_beign_read <= 2'b10;
      region_beign_read_following <= 2'b10;
      start_checksum <= 1'b0;
      frame_counter_read <= 8'd0;

      region_complete <= 3'd0;
      sm_state <= Idle;

      change_region <= 1'b0;

      change_region_complete <= 1'b0;

    end else begin

      region_complete <= region_complete_nextVoted;
      tx_data_load_word_delayed <= tx_data_load_word_i;
      region_beign_read <= region_beign_read_nextVoted;
      region_beign_read_following <= region_beign_read_following_nextVoted;

      change_region_complete <= change_region_complete_nextVoted;

      change_region <= change_region_nextVoted;

      tx_data_16b <= tx_data_16b_nextVoted;
      rru_tx_data_load <= rru_tx_data_load_nextVoted;


      start_checksum <= start_checksum_nextVoted;
      frame_counter_read <= frame_counter_read_nextVoted;
      sm_state <= sm_state_nextVoted;
    end
  end

  //Output controls
  assign start_checksum_o = start_checksum;
  assign tx_data_16b_o = tx_data_16b;

  assign rru_tx_data_load_o = rru_tx_data_load & {NrOfRrus{tx_data_load_word_delayed}};

endmodule
