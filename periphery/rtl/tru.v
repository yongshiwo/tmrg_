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
**  2023/04/04 Pedro Leitao    : Created                                       *
**  2023/06/01 Pedro Leitao    : Fixed RO bandwidth to 160 Mbps                *
**  2023/07/10 Manuel Viqueira Rodriguez    : Adding tru_sm                    *
**  2023/07/20 Manuel Viqueira Rodriguez    : rru working for both modes of    *
**                               operation. Send always region header and      *
**                               trailer.                                      *
**  2023/07/27 Manuel Viqueira Rodriguez    : New protocol implemented.        *
**  2023/08/07 Pedro Leitao    : Replaced generates with defines               *
**  2023/08/24 Manuel Viqueira Rodriguez    : Replaced defines with generates  *
**                               for tmr compatibility, substitute frame       *
**                               counter with async_counter                    *
**  2023/12/05 Manuel Viqueira Rodriguez    : Add trigger FIFO, remove "crop"  *
**                               mode of operation and change functionality    *
**                               according to readout topical 2023/11/24       *
**                                                                             *
********************************************************************************/


module tru #(
    parameter NrOfRrus = 4,
    parameter NumberOfDoubleCols = 32,
    parameter NumberOfRows = 512,
    parameter FifoDepth = 100,
    parameter AddrBitWidth = $clog2(NumberOfRows) + 1
) (
    // inouts
    input wire clk_base_i,  // clk base, 40, 20 MHz
    input wire clk_base_fifo_i,  // clk4 40, 20 MHz untriplicated
    input wire clk_ser_i,  // clk 160, 80, 40 MHz
    input wire rst_i,  // reset
    input wire frame_pulse_i,  // frame pulse
    input wire [7:0] tile_addr_i,  // tile address {top_bottom(1b), rsu(5b), tile(2b)}
    output wire tx_data_o,  // output serialized data at 160, 80, 40 Mbps

    // inouts with pixel matrix
    input wire [NumberOfDoubleCols*AddrBitWidth-1:0] perip_hit_row_addr_i, // pixel addr per PE. `AddrBitWidth` addr with depth of 3*NumbersOfPePerPixelMatrix`
    input wire [NumberOfDoubleCols-1:0] perip_hit_valid_i,  // high if there is data available in the double column
    output wire [NumberOfDoubleCols-1:0] perip_frame_o,  // frame pulse
    output wire [NumberOfDoubleCols-1:0] perip_pix_rst_o,  // clear pixel per submatrix
    output wire [NumberOfDoubleCols-1:0] perip_clr_int_o, // global integration FF clear, level sensitive
    output wire [NumberOfDoubleCols-1:0] perip_clr_ro_o,   // global readout FF clear, level sensitive

    // configuration bits
    input wire [31:0] cfg_ro_intg_window_counter_i  // intg window counter
);

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // tmrg default triplicate
  // tmrg do_not_triplicate clk_base_fifo_i
  // tmrg do_not_triplicate clk_ser_i
  // tmrg do_not_triplicate tx_data_o


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Calculation of configuration parameters
  parameter NumberOfDoubleColsPerRRU = NumberOfDoubleCols / NrOfRrus;
  parameter NumberOfDoubleColsInLastRRU = NumberOfDoubleCols - NumberOfDoubleColsPerRRU * (NrOfRrus-1);


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Trigger fifo wrapper
  wire trigger_fifo_push_n;
  wire trigger_fifo_pop_n;
  wire trigger_fifo_empty;
  wire [31:0] intg_window_read;

  fifo_wrapper #(
      .width(32),
      .depth(160)
  ) trigger_fifo (
      .clk_t_i(clk_base_i),
      .clk_b_i(clk_base_fifo_i),
      .rst_i(rst_i),
      .push_req_n(trigger_fifo_push_n),
      .pop_req_n(trigger_fifo_pop_n),
      .data_in(cfg_ro_intg_window_counter_i),
      .empty(trigger_fifo_empty),
      .almost_empty(),
      .half_full(),
      .almost_full(),
      .full(),
      .error(),
      .data_out(intg_window_read)
  );


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Frame FSM, control pixel matrix frame and dropped frames
  wire frame_pulse, drop_frame_pulse;
  wire all_rru_available;

  frame_sm frame_sm (
      .clk_i(clk_base_i),
      .rst_i(rst_i),
      .frame_pulse_i(frame_pulse_i),
      .all_rru_available_i(all_rru_available),
      .trigger_fifo_push_n_o(trigger_fifo_push_n),
      .frame_pulse_o(frame_pulse),
      .drop_frame_pulse_o(drop_frame_pulse)

  );

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Regional Readout Unit
  wire [NrOfRrus*17-1:0] rru_tx_data_17b;
  wire [NrOfRrus-1:0] fifo_pop;
  wire [NrOfRrus-1:0] fifo_empty;
  wire [NrOfRrus-1:0] any_valid_hit_region;
  wire [NrOfRrus-1:0] rru_available;

  assign all_rru_available = &rru_available;  // fast-and of rru_sm IDLE state


  generate
    for (genvar i = 0; i < NrOfRrus; i = i + 1) begin : gen_rru_inst
      // NumberOfDoubleColsPerRRU
      // NumberOfDoubleColsInLastRRU
      if (i < NrOfRrus - 1) begin : gen_rru
        assign any_valid_hit_region[i] = |perip_hit_valid_i[(i*NumberOfDoubleColsPerRRU)+:NumberOfDoubleColsPerRRU];  // aka fast-or
        rru #(
            .RRUAddr(i),
            .NumberOfDoubleCols(NumberOfDoubleColsPerRRU),
            .NumberOfRows(NumberOfRows),
            .FifoDepth(FifoDepth)
        ) rru_inst (
            .clk_i(clk_base_i),
            .clk_base_fifo_i(clk_base_fifo_i),
            .rst_i(rst_i),
            .any_valid_hit_region_i(any_valid_hit_region[i]),
            .frame_pulse_i(frame_pulse),
            .drop_frame_pulse_i(drop_frame_pulse),
            .rru_available_o(rru_available[i]),
            .perip_frame_o(perip_frame_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsPerRRU)]),
            .perip_pix_rst_o(perip_pix_rst_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsPerRRU)]),
            .perip_clr_int_o(perip_clr_int_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsPerRRU)]),
            .perip_clr_ro_o(perip_clr_ro_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsPerRRU)]),
            .perip_hit_row_addr_i(perip_hit_row_addr_i[(i*(NumberOfDoubleColsPerRRU)*AddrBitWidth)+:(NumberOfDoubleColsPerRRU)*AddrBitWidth]),
            .perip_hit_valid_i(perip_hit_valid_i[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsPerRRU)]),
            .fifo_pop_i(fifo_pop[i]),
            .fifo_empty_o(fifo_empty[i]),
            .fifo_data_17b_o(rru_tx_data_17b[i*17+:17])
        );
      end else begin : gen_rru
        assign any_valid_hit_region[i] = |perip_hit_valid_i[(i*NumberOfDoubleColsPerRRU)+:NumberOfDoubleColsInLastRRU];  // aka fast-or
        rru #(
            .RRUAddr(i),
            .NumberOfDoubleCols(NumberOfDoubleColsInLastRRU),
            .NumberOfRows(NumberOfRows),
            .FifoDepth(FifoDepth)
        ) rru_inst (
            .clk_i(clk_base_i),
            .clk_base_fifo_i(clk_base_fifo_i),
            .rst_i(rst_i),
            .any_valid_hit_region_i(any_valid_hit_region[i]),
            .frame_pulse_i(frame_pulse),
            .drop_frame_pulse_i(drop_frame_pulse),
            .rru_available_o(rru_available[i]),
            .perip_frame_o(perip_frame_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsInLastRRU)]),
            .perip_pix_rst_o(perip_pix_rst_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsInLastRRU)]),
            .perip_clr_int_o(perip_clr_int_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsInLastRRU)]),
            .perip_clr_ro_o(perip_clr_ro_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsInLastRRU)]),
            .perip_hit_row_addr_i(perip_hit_row_addr_i[(i*(NumberOfDoubleColsPerRRU)*AddrBitWidth)+:(NumberOfDoubleColsInLastRRU)*AddrBitWidth]),
            .perip_hit_valid_i(perip_hit_valid_i[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsInLastRRU)]),
            .fifo_pop_i(fifo_pop[i]),
            .fifo_empty_o(fifo_empty[i]),
            .fifo_data_17b_o(rru_tx_data_17b[i*17+:17])
        );
      end
    end
  endgenerate


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Top readout FSM
  wire tx_data_load_word;
  wire [15:0] tx_data_16b;
  wire start_checksum;
  wire [7:0] checksum;

  tru_sm #(
      .NrOfRrus(NrOfRrus)
  ) tru_sm (
      .clk_i(clk_base_i),
      .rst_i(rst_i),
      .fifo_empty_i(fifo_empty),
      .rru_tx_data_17b_i(rru_tx_data_17b),
      .tx_data_load_word_i(tx_data_load_word),
      .checksum_i(checksum),
      .tile_addr_i(tile_addr_i),
      .trigger_fifo_empty_i(trigger_fifo_empty),
      .intg_window_from_fifo_i(intg_window_read),
      .start_checksum_o(start_checksum),
      .trigger_fifo_pop_n_o(trigger_fifo_pop_n),
      .fifo_pop_o(fifo_pop),
      .tx_data_16b_o(tx_data_16b)
  );


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Checksum generator
  wire load_xor = |fifo_pop;

  checksum_gen checksum_gen (
      .clk_i(clk_base_i),
      .rst_i(rst_i),
      .start_checksum_i(start_checksum),
      .load_xor_i(load_xor),
      .tx_data_16b_i(tx_data_16b),
      .checksum_o(checksum)
  );

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Serializer
  serializer serializer_inst (
      .rst_i(rst_i),
      .clk_base_i(clk_base_i),
      .clk_ser_i(clk_ser_i),
      .tx_data_load_word_o(tx_data_load_word),
      .tx_data_16b_i(tx_data_16b),
      .tx_data_o(tx_data_o)
  );

endmodule
