/* *****************************************************************************
 *  ER2SC                                                                      *
 *  Copyright (C) 2023 ER2SC design team, CERN                                 *
 *                                                                             *
 *  This IP block is free for HEP experiments and other scientific research    *
 *  purposes. Commercial exploitation of a chip containing the IP is not       *
 *  permitted.  You can not redistribute the IP without written permission     *
 *  from the authors. Any modifications of the IP have to be communicated back *
 *  to the authors. The use of the IP should be acknowledged in publications,  *
 *  public presentations, user manual, and other documents.                    *
 *                                                                             *
 *  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
 *  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
 *  FOR A PARTICULAR PURPOSE.                                                  *
 *                                                                             *
 *                                                                             *
 *  History:                                                                   *
 *  2023/04/04 Pedro Leitao    : Created                                       *
 *  2023/06/01 Pedro Leitao    : 160 Mbps fixed RO bandwidth                   *
 *  2023/07/10 Manuel Viqueira Rodriguez    : Adding tru_sm                    *
 *  2023/07/20 Manuel Viqueira Rodriguez    : rru working for both modes of operation. Send always region header and trailer.  *
 *  2023/07/27 Manuel Viqueira Rodriguez    : New protocol implemented.        *
 *                                                                             *
 ******************************************************************************/
`timescale 1ps / 1ps

module tru #(
    parameter NumbersOfPePerPixelMatrix = 26,
    parameter NumbersOfRowsPerPixelMatrix = 427,
    parameter NumberOfRRUs = 3,
    parameter FifoDepth = 128,
    parameter AddrBitWidth = $clog2(NumbersOfRowsPerPixelMatrix) + 1
) (
    // inouts
    input wire clk_i,  // input clock @ 160 MHz
    input wire rst_b_i,  // reset bar
    input wire sync_i,  // sync pulse synchronizer
    output wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_frame_pulse_o,  // frame pulse
    output wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_pixel_reset_o, // clear pixel per submatrix
    output wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_intg_o, // global integration FF clear, level sensitive
    output wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_clear_ro_o,   // global readout FF clear, level sensitive
    input  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix*AddrBitWidth-1:0] pe_pixel_addr_i, // pixel addr per PE. `AddrBitWidth` addr with depth of `NumberOfRRUs*NumbersOfPePerPixelMatrix`
    input  wire [NumberOfRRUs*NumbersOfPePerPixelMatrix-1:0] pe_valid_hit_i, // high if there is data
    output wire tx_data_o,  // output serialized data at 160 Mbps

    // configuration bits
    input wire cfg_wr_base_clk_rate_i,  // 0 -> 20 MHz, 1 -> 40 MHz
    input wire cfg_wr_intg_window_mode_i, // 0 -> event cropping by intg. window, 1 -> intg. window cropped by event
    input wire [14:0] cfg_wr_intg_window_gen_counter_threshold_i,
    output wire [15:0] cfg_ro_intg_window_counter_o,
    input wire cfg_rru_mode_i  // 0 -> frame crop, 1 -> frame drop
);

  // tmrg default triplicate
  // tmrg do_not_triplicate clk_i
  // tmrg do_not_triplicate rst_b_i
  // tmrg do_not_triplicate sync_i
  // tmrg do_not_triplicate pe_frame_pulse_o
  // tmrg do_not_triplicate pe_pixel_reset_o
  // tmrg do_not_triplicate pe_clear_intg_o
  // tmrg do_not_triplicate pe_clear_ro_o
  // tmrg do_not_triplicate pe_pixel_addr_i
  // tmrg do_not_triplicate pe_valid_hit_i
  // tmrg do_not_triplicate tx_data_o
  // tmrg do_not_triplicate cfg_wr_base_clk_rate_i
  // tmrg do_not_triplicate cfg_wr_intg_window_mode_i
  // tmrg do_not_triplicate cfg_wr_intg_window_gen_counter_threshold_i
  // tmrg do_not_triplicate cfg_rru_mode_i
  // tmrg do_not_triplicate cfg_ro_intg_window_counter_o

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // clk'ing
  //wire clk_ser;  // serializer clock at 160 MHz
  wire clk_base;  // base clk, 40 MHz clock or 20 MHz
  wire clk_base_fifo;  // same as base clk, 40 MHz clock or 20 MHz, but targeted to the FIFOs
  //tmrg do_not_triplicate clk_base_fifo
  clk_div clk_div_inst (
      .clk_i(clk_i),
      //.clk_ser_o(clk_ser),
      .clk_base_o(clk_base),
      .clk_base_fifo_o(clk_base_fifo),
      .cfg_wr_base_clk_rate_i(cfg_wr_base_clk_rate_i)
  );

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // reset synchronizer
  // accepts async reset-low, generates sync-release reset high
  wire rst;
  reset_sync reset_sync_clk (
      .clk_i(clk_base),
      .async_reset_b_i(rst_b_i),
      .sync_reset_o(rst)
  );

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // sync_i 2-stage syncronizer
  reg [1:0] sync_rs, sync_rs_next;
  wire [1:0] sync_rsVoted = sync_rs_next;
  wire sync_pulse;
  always @* begin
    sync_rs_next = {sync_rs[0], sync_i};
  end
  always @(posedge clk_base) begin
    sync_rs <= #1 sync_rsVoted;
  end
  assign sync_pulse = sync_rs[1];


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // generates the integration window, depending on chosen mode
  // 0 -> Generates frame pulse on `sync_i`'s rising edge
  // 1 -> Generates self frame pulse, when `frame_pulse_threshold_i` is reached
  wire frame_pulse;
  wire [15:0] cfg_ro_intg_window_counter;
  frame_pulse_generator frame_pulse_generator (
      .clk_i(clk_base),
      .rst_i(rst),
      .sync_i(sync_pulse),
      .frame_pulse_mode_i(cfg_wr_intg_window_mode_i),
      .frame_pulse_threshold_i(cfg_wr_intg_window_gen_counter_threshold_i),
      .frame_pulse_counter_o(cfg_ro_intg_window_counter),
      .frame_pulse_o(frame_pulse)
  );


  /////////////////////////////////////////////////////////////////////////////////////////////////
  // Regional Readout Unit
  wire [NumberOfRRUs*17-1:0] rru_tx_data_16b;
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
  always @(posedge clk_base) begin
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
      assign any_valid_hit_region[i] = |pe_valid_hit_i[(i*NumbersOfPePerPixelMatrix)+:NumbersOfPePerPixelMatrix];  // aka fast-or

      rru #(
          .RRUAddr(i),
          .NumbersOfPePerPixelMatrix(NumbersOfPePerPixelMatrix),
          .NumbersOfRowsPerPixelMatrix(NumbersOfRowsPerPixelMatrix),
          .FifoDepth(FifoDepth)
      ) rru_inst (
          .clk_i(clk_base),
          .clk_base_fifo_i(clk_base_fifo),
          .rst_i(rst),

          .commited_frame_i(commited_frame),

          .pe_frame_pulse_global_i(pe_frame_pulse_global),
          .pe_clear_intg_global_i(pe_clear_intg_global),
          .pe_clear_ro_global_i(pe_clear_ro_global),

          .pe_pixel_reset_o(pe_pixel_reset_o[(i*NumbersOfPePerPixelMatrix)+:NumbersOfPePerPixelMatrix]),
          .pe_pixel_addr_i(pe_pixel_addr_i[(i*NumbersOfPePerPixelMatrix*AddrBitWidth)+:NumbersOfPePerPixelMatrix*AddrBitWidth]),
          .pe_valid_hit_i(pe_valid_hit_i[(i*NumbersOfPePerPixelMatrix)+:NumbersOfPePerPixelMatrix]),
          .pe_clear_intg_o(pe_clear_intg_o[(i*NumbersOfPePerPixelMatrix)+:NumbersOfPePerPixelMatrix]),
          .pe_clear_ro_o(pe_clear_ro_o[(i*NumbersOfPePerPixelMatrix)+:NumbersOfPePerPixelMatrix]),
          .pe_frame_pulse_o(pe_frame_pulse_o[(i*NumbersOfPePerPixelMatrix)+:NumbersOfPePerPixelMatrix]),
          .tx_data_load_word_i(rru_tx_data_load[i]),
          .any_valid_hit_region_i(any_valid_hit_region[i]),
          .frame_counter_i(frame_counter_selection),
          .frame_counter_overflow_i(frame_counter_overflow_selection),


          .tx_data_valid_o(rru_tx_data_valid[i]),
          .tx_data_16b_o  (rru_tx_data_16b[i*17+:17]),
          .cfg_rru_mode_i (cfg_rru_mode_i)
      );
    end
  endgenerate


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Top readout FSM
  wire [15:0] tx_data_16b;
  wire start_checksum;
  wire [7:0] checksum;

  tru_sm #(
      .NumberOfRRUs(NumberOfRRUs)

  ) tru_sm (
      .clk_i(clk_base),
      .rst_i(rst),
      .rru_tx_data_valid_i(rru_tx_data_valid),
      .rru_tx_data_16b_i(rru_tx_data_16b),
      .tx_data_load_word_i(tx_data_load_word),
      .checksum_i(checksum),

      .start_checksum_o(start_checksum),
      .rru_tx_data_load_o(rru_tx_data_load),
      .tx_data_16b_o(tx_data_16b)
  );


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Frame FSM, control pixel matrix integration or read drop
  frame_sm #(
      .NumberOfRRUs(NumberOfRRUs),
      .NumbersOfPePerPixelMatrix(NumbersOfPePerPixelMatrix)
  ) frame_sm (
      .clk_i(clk_base),
      .rst_i(rst),
      .frame_pulse_i(frame_pulse),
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
      .clk_i(clk_base_fifo),
      .rst_i(rst),
      .frame_pulse_i(frame_pulse),

      .frame_counter_o(frame_counter_wire),
      .frame_counter_overflow_o(frame_counter_overflow)
  );


  wire load_xor = |rru_tx_data_load;

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Checksum generator
  checksum_gen checksum_gen (
      .clk_i(clk_base_fifo),
      .rst_i(rst),
      .start_checksum_i(start_checksum),
      .load_xor_i(load_xor),
      .tx_data_16b_i(tx_data_16b),

      .checksum_o(checksum)
  );


  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // Serializer
  serializer serializer_inst (
      .clk_i(clk_base),
      .clk_ser_i(clk_i),
      .cfg_wr_base_clk_rate_i(cfg_wr_base_clk_rate_i),
      .tx_data_load_word_o(tx_data_load_word),
      .tx_data_16b_i(tx_data_16b),
      .tx_data_o(tx_data_o)
  );

  // output assignments
  assign cfg_ro_intg_window_counter_o = cfg_ro_intg_window_counter;

endmodule
