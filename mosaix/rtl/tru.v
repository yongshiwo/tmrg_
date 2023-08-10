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
  wire [NumberOfRRUs*16-1:0] rru_tx_data_16b;
  reg [NumberOfRRUs-1:0] rru_tx_data_load, next_rru_tx_data_load;
  wire [NumberOfRRUs-1:0] rru_tx_data_valid;

  `define RRU_INST(index, start_addr, nr_dbl_col) rru #( \
          .RRUAddr(index),\
          .NumbersOfDoubleColumns(nr_dbl_col),\
          .NumbersOfRows(NumbersOfRows),\
          .FifoDepth(FifoDepth)\
  ) rru_inst_``index (\
          .clk_i(clk_base_i),\
          .clk_base_fifo_i(clk_base_fifo_i),\
          .rst_i(rst_i),\
          .frame_pulse_i(frame_pulse_i),\
          .pe_pixel_reset_o(pe_pixel_reset[start_addr+:nr_dbl_col]),\
          .pe_pixel_addr_i(pe_pixel_addr_i[start_addr*AddrBitWidth+:nr_dbl_col*AddrBitWidth]),\
          .pe_valid_hit_i(pe_valid_hit_i[start_addr+:nr_dbl_col]),\
          .pe_clear_intg_o(pe_clear_intg_o[start_addr+:nr_dbl_col]),\
          .pe_clear_ro_o(pe_clear_ro_o[start_addr+:nr_dbl_col]),\
          .pe_frame_pulse_o(pe_frame_pulse_o[start_addr+:nr_dbl_col]),\
          .tx_data_load_word_i(rru_tx_data_load[index]),\
          .tx_data_valid_o(rru_tx_data_valid[index]),\
          .tx_data_16b_o(rru_tx_data_16b[index*16+:16]),\
          .cfg_ro_intg_window_counter_i(cfg_ro_intg_window_counter_i),\
          .cfg_rru_mode_i(cfg_rru_mode_i)\
      );

  `RRU_INST(0, (0 * NumbersOfDoubleColumnsPerRRU), NumbersOfDoubleColumnsPerRRU)
  `RRU_INST(1, (1 * NumbersOfDoubleColumnsPerRRU), NumbersOfDoubleColumnsPerRRU)
  `RRU_INST(2, (2 * NumbersOfDoubleColumnsPerRRU),
            (NumbersOfDoubleColumnsPerRRU + NumbersOfDoubleColumnsExtraInLastRRU))

  // tini-tiny tru sm, really not what it should be
  wire tx_data_load_word;
  reg [15:0] tx_data_16b, next_tx_data_16b;

  integer i_for_gen_tru_sm;
  always @* begin
    next_rru_tx_data_load = 0;
    next_tx_data_16b = 16'hCAFE;
    for (
        i_for_gen_tru_sm = NumberOfRRUs - 1;
        i_for_gen_tru_sm >= 0;
        i_for_gen_tru_sm = i_for_gen_tru_sm - 1
    ) begin : gen_tru_sm
      if (rru_tx_data_valid[i_for_gen_tru_sm]) begin
        next_rru_tx_data_load = tx_data_load_word << i_for_gen_tru_sm;
        next_tx_data_16b = rru_tx_data_16b[i_for_gen_tru_sm*16+:16];
      end
    end
  end

  always @(posedge clk_base_i) begin
    tx_data_16b <= #1 next_tx_data_16b;
    rru_tx_data_load <= #1 next_rru_tx_data_load;
  end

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
