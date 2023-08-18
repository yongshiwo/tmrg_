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
 *  2023/07/10 Manuel Viqueira Rodriguez    : Adding tru_sm                    *
 *  2023/07/20 Manuel Viqueira Rodriguez    : rru working for both modes of operation. Send always region header and trailer.  *
 *  2023/07/27 Manuel Viqueira Rodriguez    : New protocol implemented.        *
**  2023/08/07 Pedro Leitao    : Replaced generates with defines               *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps
module tru #(
    parameter NumbersOfDoubleColumns = 32,
    parameter NumbersOfRows = 512,
    parameter FifoDepth = 100,

    parameter AddrBitWidth = $clog2(NumbersOfRows) + 1,
    parameter NumberOfRRUs = 3,
    parameter NumbersOfDoubleColumnsPerRRU = NumbersOfDoubleColumns / NumberOfRRUs,
    parameter NumbersOfDoubleColumnsExtraInLastRRU = NumbersOfDoubleColumns - NumbersOfDoubleColumnsPerRRU*NumberOfRRUs
) (
    // inouts
    input wire clk_base_i,  // clk40M or clk20M
    input wire clk_base_fifo_i,  // clk40M or clk20M, untriplicated
    input wire clk_ser_i,  // clk160M
    input wire rst_i,  // reset
    input wire frame_pulse_i,  // frame pulse
    output wire [NumbersOfDoubleColumns-1:0] pe_frame_pulse_o,  // frame pulse
    output wire [NumbersOfDoubleColumns-1:0] pe_pixel_reset_bar_o,  // clear pixel per submatrix
    output wire [NumbersOfDoubleColumns-1:0] pe_clear_intg_o, // global integration FF clear, level sensitive
    output wire [NumbersOfDoubleColumns-1:0] pe_clear_ro_o,   // global readout FF clear, level sensitive
    input  wire [NumbersOfDoubleColumns*AddrBitWidth-1:0] pe_pixel_addr_i, // pixel addr per PE. `AddrBitWidth` addr with depth of `NumberOfRRUs*NumbersOfPePerPixelMatrix`
    input wire [NumbersOfDoubleColumns-1:0] pe_valid_hit_i,  // high if there is data
    output wire tx_data_o,  // output serialized data at 160 Mbps

    // configuration bits
    input wire cfg_wr_base_clk_rate_i,  // 0 -> 20 MHz, 1 -> 40 MHz
    input wire [7:0] cfg_ro_intg_window_counter_i,  // intg window counter
    input wire cfg_rru_mode_i  // 0 -> frame crop, 1 -> frame drop
);

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // tmrg default triplicate
  // tmrg do_not_triplicate clk_base_fifo_i

  wire [NumbersOfDoubleColumns-1:0] pe_pixel_reset;
  assign pe_pixel_reset_bar_o = ~pe_pixel_reset;

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Regional Readout Unit
  wire [NumberOfRRUs*17-1:0] rru_tx_data_17b;
  reg [NumberOfRRUs-1:0] rru_tx_data_load;
  wire [NumberOfRRUs-1:0] rru_tx_data_valid;

  wire [NumberOfRRUs-1:0] any_valid_hit_region;

  wire [3:0] frame_counter_wire;
  wire frame_counter_overflow;

  wire [3:0] commited_frame;
  wire pe_frame_pulse_global, pe_clear_intg_global, pe_clear_ro_global;

  reg [3:0] frame_counter_selection, frame_counter_delayed;
  reg frame_counter_overflow_selection, frame_counter_overflow_delayed;

  // Use delayed frame counter or not depending on the mode of operation.
  // This is required because the frame crop mode needs to send the register read clear previous to the frame pulse.
  always @(posedge clk_base_i) begin
    if (!cfg_rru_mode_i) begin
      frame_counter_delayed <= #1 frame_counter_wire;
      frame_counter_overflow_delayed <= #1 frame_counter_overflow;
    end else begin
      frame_counter_delayed <= #1 0;
      frame_counter_overflow_delayed <= #1 0;
    end
  end

  assign frame_counter_selection = cfg_rru_mode_i ? frame_counter_wire : frame_counter_delayed;
  assign frame_counter_overflow_selection = cfg_rru_mode_i ? frame_counter_overflow : frame_counter_overflow_delayed;


  genvar i;
  generate
    for (i = 0; i < NumberOfRRUs; i = i + 1) begin : gen_rru_inst

      // Regional Readout Unit State Machine (or packet formatter?)
      assign any_valid_hit_region[i] = |pe_valid_hit_i[(i*NumbersOfDoubleColumnsPerRRU)+:NumbersOfDoubleColumnsPerRRU];  // aka fast-or
    end
  endgenerate

  `define RRU_INST(index, start_addr, nr_dbl_col) rru #( \
          .RRUAddr(index),\
          .NumbersOfDoubleColumns(nr_dbl_col),\
          .NumbersOfRows(NumbersOfRows),\
          .FifoDepth(FifoDepth)\
  ) rru_inst_``index (\
          .clk_i(clk_base_i),\
          .clk_base_fifo_i(clk_base_fifo_i),\
          .rst_i(rst_i),\
      .any_valid_hit_region_i(any_valid_hit_region[index]),\
      .commited_frame_i(commited_frame),\
      .frame_counter_i(frame_counter_selection),\
          .frame_counter_overflow_i(frame_counter_overflow_selection),\
          .pe_frame_pulse_global_i(pe_frame_pulse_global),\
          .pe_clear_intg_global_i(pe_clear_intg_global),\
          .pe_clear_ro_global_i(pe_clear_ro_global),\
          .pe_pixel_reset_o(pe_pixel_reset[start_addr+:nr_dbl_col]),\
          .pe_pixel_addr_i(pe_pixel_addr_i[start_addr*AddrBitWidth+:nr_dbl_col*AddrBitWidth]),\
          .pe_valid_hit_i(pe_valid_hit_i[start_addr+:nr_dbl_col]),\
          .pe_clear_intg_o(pe_clear_intg_o[start_addr+:nr_dbl_col]),\
          .pe_clear_ro_o(pe_clear_ro_o[start_addr+:nr_dbl_col]),\
          .pe_frame_pulse_o(pe_frame_pulse_o[start_addr+:nr_dbl_col]),\
          .tx_data_load_word_i(rru_tx_data_load[index]),\
          .tx_data_valid_o(rru_tx_data_valid[index]),\
          .tx_data_17b_o(rru_tx_data_17b[index*17+:17]),\
          .cfg_rru_mode_i(cfg_rru_mode_i)\
      );


  `RRU_INST(0, (0 * NumbersOfDoubleColumnsPerRRU), NumbersOfDoubleColumnsPerRRU)
  `RRU_INST(1, (1 * NumbersOfDoubleColumnsPerRRU), NumbersOfDoubleColumnsPerRRU)
  `RRU_INST(2, (2 * NumbersOfDoubleColumnsPerRRU),
            (NumbersOfDoubleColumnsPerRRU + NumbersOfDoubleColumnsExtraInLastRRU))

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Top readout FSM
  wire [15:0] tx_data_16b;
  wire start_checksum;
  wire [7:0] checksum;

  tru_sm #(
      .NumberOfRRUs(NumberOfRRUs)

  ) tru_sm (
      .clk_i(clk_base_i),
      .rst_i(rst_i),
      .rru_tx_data_valid_i(rru_tx_data_valid),
      .rru_tx_data_17b_i(rru_tx_data_17b),
      .tx_data_load_word_i(tx_data_load_word),
      .checksum_i(checksum),

      .start_checksum_o(start_checksum),
      .rru_tx_data_load_o(rru_tx_data_load),
      .tx_data_16b_o(tx_data_16b)
  );


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Frame FSM, control pixel matrix integration or read drop
  frame_sm #(
      .NumberOfRRUs(NumberOfRRUs)
  ) frame_sm (
      .clk_i(clk_base_i),
      .rst_i(rst_i),
      .frame_pulse_i(frame_pulse_i),
      .cfg_rru_mode_i(cfg_rru_mode_i),

      .frame_counter_i(frame_counter_wire),
      .any_valid_hit_region_i(any_valid_hit_region),  // any valid hit in the entire power unit

      .commited_frame_o(commited_frame),

      .pe_frame_pulse_global_o(pe_frame_pulse_global),  // gated frame pulse to the PE
      .pe_clear_intg_global_o(pe_clear_intg_global),  // gated general intg clear
      .pe_clear_ro_global_o(pe_clear_ro_global)  // gated general to clear

  );


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Frame counter
  frame_counter frame_counter (
      .clk_i(clk_base_fifo_i),
      .rst_i(rst_i),
      .frame_pulse_i(frame_pulse_i),

      .frame_counter_o(frame_counter_wire),
      .frame_counter_overflow_o(frame_counter_overflow)
  );


  wire load_xor = |rru_tx_data_load;

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Checksum generator
  checksum_gen checksum_gen (
      .clk_i(clk_base_fifo_i),
      .rst_i(rst_i),
      .start_checksum_i(start_checksum),
      .load_xor_i(load_xor),
      .tx_data_16b_i(tx_data_16b),

      .checksum_o(checksum)
  );

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Serializer
  serializer serializer_inst (
      .clk_i(clk_base_i),
      .clk_ser_i(clk_ser_i),
      .cfg_wr_base_clk_rate_i(cfg_wr_base_clk_rate_i),
      .tx_data_load_word_o(tx_data_load_word),
      .tx_data_16b_i(tx_data_16b),
      .tx_data_o(tx_data_o)
  );

endmodule
