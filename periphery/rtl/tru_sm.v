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
**  2023/07/20 Manuel Viqueira Rodriguez    : rru working for both modes of    *
**                               operation. Send always region header and      *
**                               trailer.                                      *
**  2023/07/27 Manuel Viqueira Rodriguez    : New protocol implemented         *
**  2023/08/30 Manuel Viqueira Rodriguez    : TMRG implemented                 *
**  2024/01/16 Manuel Viqueira Rodriguez    : Remove "crop" mode of operation, *
**                               coordination between regions done through     *
**                               integration window FIFO, implementing status  *
**                               word when integration windows are dropped.    *
**                                                                             *
********************************************************************************/


module tru_sm #(
    parameter NrOfRrus = 4
) (
    // inouts
    input wire clk_i,  // clk base, 40, 20 MHz
    input wire rst_i,  // reset
    input wire [NrOfRrus-1:0] fifo_empty_i,  // regional FIFO empty
    input wire [NrOfRrus*17-1:0] rru_fifo_data_17b_i,  // output data from regional FIFO to tru_sm
    input wire tx_data_load_word_i,  // serializer request next 16b word to send
    input wire [7:0] checksum_i,  // 8 bits checksum to be send with tile trailer
    input wire [7:0] tile_addr_i,  // tile address
    input wire integration_window_fifo_empty_i,  // integration window FIFO empty
    input wire [31:0] intg_window_from_fifo_i,  // output data from integration window FIFO to tru_sm

    output wire integration_window_fifo_pop_o,  // request to pop word from regional FIFO
    output wire [NrOfRrus-1:0] fifo_pop_o,  // request to pop word from integration window FIFO
    output wire clear_checksum_o,  // enable the checksum flip-flops
    output wire [15:0] tx_data_16b_o  // 16 bits data send to serializer
);

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // tmrg default triplicate


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // signals registered in flip-flops
  reg [15:0] tx_data_16b, tx_data_16b_next;  // word to be send through the serializer
  wire [15:0] tx_data_16b_nextVoted = tx_data_16b_next;

  reg [1:0] region_being_read, region_being_read_next;  // Regional FIFO currently being read
  wire [1:0] region_being_read_nextVoted = region_being_read_next;

  reg [31:0] current_integration_window, current_integration_window_next;
  wire [31:0] current_integration_window_nextVoted = current_integration_window_next;

  reg [NrOfRrus-1:0] region_complete, region_complete_next;
  wire [NrOfRrus-1:0] region_complete_nextVoted = region_complete_next;

  reg [2:0] sm_state, sm_state_next;
  wire [2:0] sm_state_nextVoted = sm_state_next;


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // unregistered signals
  reg [1:0] following_region_to_read;  // The region FIFO (RRU) to be transmitted after the next region trailer
  reg clear_checksum;
  reg [NrOfRrus-1:0] fifo_pop;
  reg integration_window_fifo_pop;

  wire [1:0] control_bits = rru_fifo_data_17b_i[16+region_being_read*17-:2];


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  //Communication link word parameters
  localparam bit MSBData = 1'b0;
  localparam MSBDataExtension = 5'b11001;  //Reserved word type in protocol. Currently not used
  localparam bit [4:0] MSBTileHeader = 5'b10110;
  localparam bit [2:0] MSBRegionHeader = 3'b100;
  localparam bit [4:0] MSBEmptyFrame = 5'b11000;
  localparam bit [3:0] MSBTileTrailer = 4'b1010;
  localparam bit [2:0] MSBReadoutStatus_1 = 3'b111;
  localparam bit [3:0] MSBReadoutStatus_2_3 = 4'b1101;
  localparam bit [15:0] IdleWord = 16'hBEEF;

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // States of sm statemachine for TRU
  localparam bit [2:0] Idle = 3'b000;
  localparam bit [2:0] RegionHeader = 3'b001;
  localparam bit [2:0] Data = 3'b010;
  localparam bit [2:0] ReadoutStatus_1 = 3'b011;
  localparam bit [2:0] ReadoutStatus_2 = 3'b100;


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  //Selection of the region to be read in order skipped the regions with no hits (completed)
  always @* begin
    following_region_to_read = 0;
    for (int j = 0; j < NrOfRrus; j = j + 1) begin
      if (region_complete[j] == 0) begin
        following_region_to_read = j;
        break;
      end
    end
  end


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // combinational MEALY FSM
  always @* begin


    //Default output and signal values:
    integration_window_fifo_pop = 1'b0;
    current_integration_window_next = current_integration_window;
    clear_checksum = 1'b0;
    fifo_pop = {NrOfRrus{1'b0}};
    tx_data_16b_next = IdleWord;
    region_complete_next = region_complete;
    region_being_read_next = region_being_read;

    case (sm_state)
      Idle: begin
        // In idle state, clear all completed regions
        region_complete_next = {NrOfRrus{1'b0}};

        // If any of the regional FIFOs are not empty, it means we have data to send
        if (!fifo_empty_i[0] && !integration_window_fifo_empty_i) begin

          // If there is no jump and there is data in the regional FIFO
          if (intg_window_from_fifo_i == (current_integration_window + 1)) begin
            //analyze which regions are empty to skip them
            for (int i = 0; i < NrOfRrus; i++) begin
              if (rru_fifo_data_17b_i[16+i*17-:2] == 2'b11) begin
                region_complete_next[i] = 1'b1;
              end
            end
            fifo_pop = region_complete_next;
            integration_window_fifo_pop = 1'b1;
            current_integration_window_next = intg_window_from_fifo_i;

            // If all regions are empty, the system will send a EmptyFrame word
            if (&region_complete_next) begin
              tx_data_16b_next = {MSBEmptyFrame, intg_window_from_fifo_i[10:0]};
              sm_state_next = Idle;

              // If not all regions are empty, send a tile header and move to the first region FIFO
            end else begin
              tx_data_16b_next = {MSBTileHeader, 3'b000, tile_addr_i};  //Reserved bits to be added
              region_being_read_next = following_region_to_read;
              sm_state_next = RegionHeader;
            end

            // If the integration window FIFO output value (i.e. the id of the received sync pulses) is
            // larger than (the ID of the last integration window transmitted + 1),
            // it means that there was a jump (some integration window was not processed)
            // so a status word must be sent to acknowledge the lost integration window
          end else begin

            tx_data_16b_next = {
              MSBReadoutStatus_1, 5'b00000, intg_window_from_fifo_i[31:24]
            };  //Status bits to be added
            current_integration_window_next = intg_window_from_fifo_i - 1;
            sm_state_next = ReadoutStatus_1;


          end

        end else begin
          sm_state_next = Idle;
          tx_data_16b_next = IdleWord;
        end
      end


      RegionHeader: begin
        tx_data_16b_next = {
          MSBRegionHeader, following_region_to_read, current_integration_window[10:0]
        };
        clear_checksum = 1'b1;
        region_complete_next[following_region_to_read] = 1'b1;
        region_being_read_next = following_region_to_read;  // Select the following region to read
        sm_state_next = Data;

      end

      Data: begin
        clear_checksum = 1'b1;
        fifo_pop = {{(NrOfRrus - 1) {1'b0}}, 1'b1} << region_being_read;

        // Check if end of integration window marker is detected
        if (control_bits == 2'b01) begin

          // check if all regions were read, so we can send the frame trailer
          if (&(region_complete)) begin
            tx_data_16b_next = {MSBTileTrailer, checksum_i, 4'b0000};
            sm_state_next = Idle;

            // if there are regions still to be read, read those ones
          end else begin
            tx_data_16b_next = {
              MSBRegionHeader, following_region_to_read, current_integration_window[10:0]
            };
            region_being_read_next = following_region_to_read;
            region_complete_next[following_region_to_read] = 1'b1;
            sm_state_next = Data;
          end

          // if the regional FIFO still have pixel hits to be read, read it
        end else begin
          tx_data_16b_next = {3'd0, rru_fifo_data_17b_i[region_being_read*17+:15]};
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

  end


  // ///////////////////////////////////////////
  // sequential FSM
  always @(posedge clk_i) begin
    if (rst_i) begin
      tx_data_16b <= {16{1'b0}};
      region_being_read <= 2'b10;
      current_integration_window <= {32{1'b0}};
      region_complete <= {NrOfRrus{1'b0}};
      sm_state <= Idle;

    end else begin

      //  Load the values of the FSM only when the serializer request a new word
      if (tx_data_load_word_i) begin
        region_complete <= region_complete_nextVoted;
        region_being_read <= region_being_read_nextVoted;
        current_integration_window <= current_integration_window_nextVoted;
        tx_data_16b <= tx_data_16b_nextVoted;
        sm_state <= sm_state_nextVoted;

      end
    end
  end

  // ///////////////////////////////////////////
  // assignation of outputs
  assign clear_checksum_o = clear_checksum;
  assign tx_data_16b_o = tx_data_16b;
  assign integration_window_fifo_pop_o = (integration_window_fifo_pop && tx_data_load_word_i);
  assign fifo_pop_o = fifo_pop & {NrOfRrus{tx_data_load_word_i}};

endmodule
