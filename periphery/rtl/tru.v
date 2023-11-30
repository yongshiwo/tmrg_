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
**  2023/07/20 Manuel Viqueira Rodriguez    : rru working for both modes of operation. Send always region header and trailer.  *
**  2023/07/27 Manuel Viqueira Rodriguez    : New protocol implemented.        *
**  2023/08/07 Pedro Leitao    : Replaced generates with defines               *
**  2023/08/24 Manuel Viqueira Rodriguez    : Replaced defines with generates for tmr compatibility, substitute frame counter with async_counter *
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
    input wire clk_base_i,  // clk40M
    input wire clk_base_fifo_i,  // clk40M, untriplicated
    input wire clk_ser_i,  // clk160M
    input wire rst_i,  // reset
    input wire frame_pulse_i,  // frame pulse
    input wire [7:0] tile_addr_i,  // tile address
    input wire [NumberOfDoubleCols*AddrBitWidth-1:0] perip_hit_row_addr_i, // pixel addr per PE. `AddrBitWidth` addr with depth of 3*NumbersOfPePerPixelMatrix`
    input wire [NumberOfDoubleCols-1:0] perip_hit_valid_i,  // high if there is data
    output wire [NumberOfDoubleCols-1:0] perip_frame_o,  // frame pulse
    output wire [NumberOfDoubleCols-1:0] perip_pix_rst_o,  // clear pixel per submatrix
    output wire [NumberOfDoubleCols-1:0] perip_clr_int_o, // global integration FF clear, level sensitive
    output wire [NumberOfDoubleCols-1:0] perip_clr_ro_o,   // global readout FF clear, level sensitive
    output wire tx_data_o,  // output serialized data at 160 Mbps

    // configuration bits
    input wire cfg_clk_base_freq_i, // config frequency of base and base FIFO clk: 1'b0 = 40MHz, 1'b1 = 20MHz
    input wire cfg_clk_ser_freq_i, // config frequency of serializer clk: 1'b0 = 40MHz, 1'b1 = 20MHz
    input wire [31:0] cfg_ro_intg_window_counter_i  // intg window counter
);

  parameter NumberOfDoubleColsPerRRU = NumberOfDoubleCols / NrOfRrus;
  parameter NumberOfDoubleColsInLastRRU = NumberOfDoubleCols - NumberOfDoubleColsPerRRU * (NrOfRrus-1);

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // tmrg default triplicate
  // tmrg do_not_triplicate clk_base_fifo_i
  // tmrg do_not_triplicate clk_ser_i
  // tmrg do_not_triplicate tx_data_o

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Regional Readout Unit
  wire [NrOfRrus*17-1:0] rru_tx_data_17b;
  wire [NrOfRrus-1:0] rru_tx_data_load;
  wire [NrOfRrus-1:0] rru_tx_data_valid;
  wire [NrOfRrus-1:0] any_valid_hit_region;
  wire any_valid_hit_in_matrix;

  wire [4:0] frame_counter;
  wire frame_counter_overflow;

  wire [3:0] commited_frame;
  wire pe_frame_pulse_global, pe_clear_intg_global, pe_clear_ro_global;

  wire cfg_rru_mode_i = 1;

  wire tx_data_load_word;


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
            .commited_frame_i(commited_frame),
            .frame_counter_i(frame_counter[3:0]),
            .frame_counter_overflow_i(frame_counter_overflow),
            .pe_frame_pulse_global_i(pe_frame_pulse_global),
            .pe_clear_intg_global_i(pe_clear_intg_global),
            .pe_clear_ro_global_i(pe_clear_ro_global),
            .perip_frame_o(perip_frame_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsPerRRU)]),
            .perip_pix_rst_o(perip_pix_rst_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsPerRRU)]),
            .perip_clr_int_o(perip_clr_int_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsPerRRU)]),
            .perip_clr_ro_o(perip_clr_ro_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsPerRRU)]),
            .perip_hit_row_addr_i(perip_hit_row_addr_i[(i*(NumberOfDoubleColsPerRRU)*AddrBitWidth)+:(NumberOfDoubleColsPerRRU)*AddrBitWidth]),
            .perip_hit_valid_i(perip_hit_valid_i[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsPerRRU)]),
            .tx_data_load_word_i(rru_tx_data_load[i]),
            .tx_data_valid_o(rru_tx_data_valid[i]),
            .tx_data_17b_o(rru_tx_data_17b[i*17+:17])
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
            .commited_frame_i(commited_frame),
            .frame_counter_i(frame_counter[3:0]),
            .frame_counter_overflow_i(frame_counter_overflow),
            .pe_frame_pulse_global_i(pe_frame_pulse_global),
            .pe_clear_intg_global_i(pe_clear_intg_global),
            .pe_clear_ro_global_i(pe_clear_ro_global),
            .perip_frame_o(perip_frame_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsInLastRRU)]),
            .perip_pix_rst_o(perip_pix_rst_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsInLastRRU)]),
            .perip_clr_int_o(perip_clr_int_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsInLastRRU)]),
            .perip_clr_ro_o(perip_clr_ro_o[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsInLastRRU)]),
            .perip_hit_row_addr_i(perip_hit_row_addr_i[(i*(NumberOfDoubleColsPerRRU)*AddrBitWidth)+:(NumberOfDoubleColsInLastRRU)*AddrBitWidth]),
            .perip_hit_valid_i(perip_hit_valid_i[(i*(NumberOfDoubleColsPerRRU))+:(NumberOfDoubleColsInLastRRU)]),
            .tx_data_load_word_i(rru_tx_data_load[i]),
            .tx_data_valid_o(rru_tx_data_valid[i]),
            .tx_data_17b_o(rru_tx_data_17b[i*17+:17])
        );
      end
    end
  endgenerate

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Top readout FSM
  wire [15:0] tx_data_16b;
  wire start_checksum;
  wire [7:0] checksum;

  tru_sm #(
      .NrOfRrus(NrOfRrus)
  ) tru_sm (
      .clk_i(clk_base_i),
      .rst_i(rst_i),
      .rru_tx_data_valid_i(rru_tx_data_valid),
      .rru_tx_data_17b_i(rru_tx_data_17b),
      .tx_data_load_word_i(tx_data_load_word),
      .checksum_i(checksum),
      .tile_addr_i(tile_addr_i),
      .start_checksum_o(start_checksum),
      .rru_tx_data_load_o(rru_tx_data_load),
      .tx_data_16b_o(tx_data_16b)
  );


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Frame FSM, control pixel matrix integration or read drop
  assign any_valid_hit_in_matrix = |any_valid_hit_region;
  frame_sm frame_sm (
      .clk_i(clk_base_i),
      .rst_i(rst_i),
      .frame_pulse_i(frame_pulse_i),

      .frame_counter_i(frame_counter[3:0]),
      .any_valid_hit_in_matrix_i(any_valid_hit_in_matrix),  // any valid hit in the entire power unit

      .commited_frame_o(commited_frame),

      .pe_frame_pulse_global_o(pe_frame_pulse_global),  // gated frame pulse to the PE
      .pe_clear_intg_global_o(pe_clear_intg_global),  // gated general intg clear
      .pe_clear_ro_global_o(pe_clear_ro_global)  // gated general to clear

  );


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Frame counter
  async_counter #(
      .CounterBitWidth (5),
      .CountRisingEdges(1)
  ) frame_counter_gen (
      .clock_i (clk_base_i),
      .reset_i (rst_i),
      .signal_i(frame_pulse_i),
      .count_o (frame_counter)
  );

  assign frame_counter_overflow = frame_counter[4];

  wire load_xor = |rru_tx_data_load;

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Checksum generator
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
