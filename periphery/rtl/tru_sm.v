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
    input wire [7:0] tile_addr_i,  // tile address
    input wire trigger_fifo_empty_i,
    input wire [31:0] intg_window_from_fifo_i,


    output wire trigger_fifo_pop_n_o,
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

  reg first_region, first_region_next;
  wire first_region_nextVoted = first_region_next;

  reg [1:0] region_beign_read, region_beign_read_next;
  wire [1:0] region_beign_read_nextVoted = region_beign_read_next;

  reg [1:0] region_beign_read_following, region_beign_read_following_next;
  wire [1:0] region_beign_read_following_nextVoted = region_beign_read_following_next;

  reg trigger_fifo_pop, trigger_fifo_pop_next;
  wire trigger_fifo_pop_nextVoted = trigger_fifo_pop_next;

  reg [31:0] sending_integration_window, sending_integration_window_next;
  wire [31:0] sending_integration_window_nextVoted = sending_integration_window_next;

  reg start_checksum_next;
  wire start_checksum_nextVoted = start_checksum_next;


  reg tx_data_load_word_delayed;


  reg [2:0] sm_state, sm_state_next;
  wire [2:0] sm_state_nextVoted = sm_state_next;

  reg [NrOfRrus-1:0] region_complete, region_complete_next;
  wire [NrOfRrus-1:0] region_complete_nextVoted = region_complete_next;

  reg [NrOfRrus-1:0] rru_tx_data_load;

  reg [15:0] tx_data_16b;
  reg start_checksum;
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
  localparam bit [2:0] Idle = 3'b000;
  localparam bit [2:0] RegionHeader = 3'b001;
  localparam bit [2:0] Data = 3'b010;

  localparam bit [2:0] ReadoutStatus_1 = 3'b011;
  localparam bit [2:0] ReadoutStatus_2 = 3'b100;




  wire [1:0] control_bits = rru_tx_data_17b_i[16+region_beign_read*17-:2];

  // Top TRU fsm
  always @* begin

    trigger_fifo_pop_next = 1'b0;
    sending_integration_window_next = sending_integration_window;

    if (tx_data_load_word_i) begin

      start_checksum_next = 1'b1;
      rru_tx_data_load_next = {NrOfRrus{1'b0}};
      tx_data_16b_next = 16'hBEEF;
      region_complete_next = region_complete;
      region_beign_read_next = region_beign_read;

      data_lost = 1'b0;


      case (sm_state)
        Idle: begin
          start_checksum_next = 1'b0;
          region_complete_next = 3'd0;
          first_region_next = 1'b1;

          if (!(rru_tx_data_valid_i == 0)) begin

            // If the integration counter is not same or 1 more than the committed frame, it means that a drop frame have occurred
            if (!trigger_fifo_empty_i && !((intg_window_from_fifo_i == (sending_integration_window + 1)) || (intg_window_from_fifo_i == (sending_integration_window )))) begin
              sm_state_next = ReadoutStatus_1;
              sending_integration_window_next = intg_window_from_fifo_i - 1;
              tx_data_16b_next = {
                MSBReadoutStatus_1, 5'b00000, intg_window_from_fifo_i[31:24]
              };  //Status bits to be added

            end else begin
              //analyze which regions are empty to skip them
              for (int i = 0; i < NrOfRrus; i++) begin
                if (rru_tx_data_17b_i[16+i*17-:2] == 2'b11) begin
                  region_complete_next[i] = 3'd1;
                  if (rru_tx_data_17b_i[i*17+:1] == 1'b1) data_lost = 1'b1;
                end
              end
              start_checksum_next   = 1'b0;
              rru_tx_data_load_next = region_complete_next;

              // If all regions are empty, the system will send a EmptyFrame word
              if (&region_complete_next) begin
                sm_state_next = Idle;
                trigger_fifo_pop_next = 1'b1;
                sending_integration_window_next = intg_window_from_fifo_i;
                tx_data_16b_next = {MSBEmptyFrame, intg_window_from_fifo_i[10:0]};
              end else begin
                sm_state_next = RegionHeader;
                region_beign_read_next = region_beign_read_following;
                trigger_fifo_pop_next = 1'b1;
                sending_integration_window_next = intg_window_from_fifo_i;
                tx_data_16b_next = {
                  MSBTileHeader, 3'b000, tile_addr_i
                };  //Reserved bits to be added
              end

            end

          end else begin
            sm_state_next = Idle;
            tx_data_16b_next = 16'hBEEF;
          end
        end

        RegionHeader: begin
          first_region_next = 1'b0;
          tx_data_16b_next = {
            MSBRegionHeader, region_beign_read_following, sending_integration_window[10:0]
          };
          region_beign_read_next = region_beign_read_following;
          sm_state_next = Data;

        end

        Data: begin
          first_region_next = 1'b0;
          rru_tx_data_load_next = {{(NrOfRrus - 1) {1'b0}}, 1'b1} << region_beign_read;
          if (control_bits == 2'b01) begin
            region_complete_next[region_beign_read] = 1'b1;
            if (&(region_complete | rru_tx_data_load_next)) begin
              first_region_next = 1'b1;
              tx_data_16b_next = {MSBTileTrailer, checksum_i, 4'b0000};
              sm_state_next = Idle;
            end else begin
              tx_data_16b_next = {
                MSBRegionHeader, region_beign_read_following, sending_integration_window[10:0]
              };
              region_beign_read_next = region_beign_read_following;
              sm_state_next = Data;
            end
          end else begin
            tx_data_16b_next = {3'd0, rru_tx_data_17b_i[region_beign_read*17+:15]};
            sm_state_next = Data;
          end
        end

        ReadoutStatus_1: begin
          tx_data_16b_next = {MSBReadoutStatus_2_3, intg_window_from_fifo_i[23:12]};
          sm_state_next = ReadoutStatus_2;
        end

        ReadoutStatus_2: begin
          tx_data_16b_next = {MSBReadoutStatus_2_3, intg_window_from_fifo_i[11:0]};
          sm_state_next = Idle;
        end


        default: sm_state_next = Idle;
      endcase


    end else begin

      start_checksum_next = start_checksum;
      rru_tx_data_load_next = rru_tx_data_load;
      tx_data_16b_next = tx_data_16b;
      region_complete_next = region_complete;
      region_beign_read_next = region_beign_read;
      first_region_next = first_region;
      sm_state_next = sm_state;



    end
  end



  //Selection of the region to be read. In order
  reg [NrOfRrus:0] temp_vector;


  always @* begin

    region_beign_read_following_next = 0;


    temp_vector = region_complete;
    if (first_region) begin
      for (int j = 0; j < NrOfRrus; j = j + 1) begin
        if (temp_vector[j] == 0) begin
          region_beign_read_following_next = j;
          break;
        end
      end
    end else begin
      temp_vector[region_beign_read] = 1;
      for (int j = region_beign_read; j < NrOfRrus; j = j + 1) begin
        if (temp_vector[j] == 0) begin
          region_beign_read_following_next = j;
          break;
        end
      end
    end


  end


  always @(posedge clk_i) begin
    if (rst_i) begin
      tx_data_16b <= {16{1'b0}};
      rru_tx_data_load <= {NrOfRrus{1'b0}};

      first_region <= 1'b1;
      region_beign_read <= 2'b10;
      region_beign_read_following <= 2'b10;
      start_checksum <= 1'b0;

      trigger_fifo_pop <= 1'b0;
      sending_integration_window <= {32{1'b0}};

      region_complete <= 3'd0;
      sm_state <= Idle;

    end else begin

      first_region <= first_region_nextVoted;
      region_complete <= region_complete_nextVoted;
      tx_data_load_word_delayed <= tx_data_load_word_i;
      region_beign_read <= region_beign_read_nextVoted;
      region_beign_read_following <= region_beign_read_following_nextVoted;


      tx_data_16b <= tx_data_16b_nextVoted;
      rru_tx_data_load <= rru_tx_data_load_nextVoted;

      trigger_fifo_pop <= trigger_fifo_pop_nextVoted;
      sending_integration_window <= sending_integration_window_nextVoted;

      start_checksum <= start_checksum_nextVoted;
      sm_state <= sm_state_nextVoted;
    end
  end

  //Output controls
  assign start_checksum_o = start_checksum;
  assign tx_data_16b_o = tx_data_16b;

  assign trigger_fifo_pop_n_o = !trigger_fifo_pop;

  assign rru_tx_data_load_o = rru_tx_data_load & {NrOfRrus{tx_data_load_word_delayed}};

endmodule
