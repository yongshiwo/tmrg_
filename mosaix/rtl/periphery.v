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
**  2023/08/03 Pedro Leitao    : Created                                       *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps
module periphery #(
    parameter NumbersOfDoubleColumns = 32,
    parameter NumbersOfRows          = 512,
    parameter AddrBitWidth           = $clog2(NumbersOfRows) + 1,
    parameter FifoDepth              = 100
) (
    input wire [7:0] tile_addr_i,

    // interface with sbb is differential
    input  wire sbb_clk_p_i,     // 160 MHz clock, differential
    input  wire sbb_clk_n_i,     // 160 MHz clock, differential
    input  wire sbb_rst_bar_p_i, // quasi-static, reset bar
    input  wire sbb_rst_bar_n_i, // quasi-static, reset bar
    input  wire sbb_sync_p_i,    // very slow clock (>1us), async
    input  wire sbb_sync_n_i,    // very slow clock (>1us), async
    input  wire sbb_scclk_p_i,   // 2.5 MHz slow control clock
    input  wire sbb_scclk_n_i,   // 2.5 MHz slow control clock
    input  wire sbb_scwr_p_i,    //
    input  wire sbb_scwr_n_i,    //
    output wire sbb_scrd_p_o,    //
    output wire sbb_scrd_n_o,    //
    output wire sbb_tx_data_p_o, //
    output wire sbb_tx_data_n_o, //

    output wire ubias_scclk_o,  // these interface the unit bias
    output wire ubias_scrst_o,  // these interface the unit bias
    output wire ubias_scwr_o,   // these interface the unit bias
    input  wire ubias_scrd_i,   // these interface the unit bias

    output wire [NumbersOfDoubleColumns-1:0] pe_frame_pulse_o,  // frame pulse
    output wire [NumbersOfDoubleColumns-1:0] pe_pixel_reset_bar_o,  // clear pixel per submatrix
    output wire [NumbersOfDoubleColumns-1:0] pe_clear_intg_o,      // global integration FF clear, level sensitive
    output wire [NumbersOfDoubleColumns-1:0] pe_clear_ro_o,        // global readout FF clear, level sensitive
    input  wire [NumbersOfDoubleColumns*AddrBitWidth-1:0]  pe_pixel_addr_i,      // pixel addr per PE. `AddrBitWidth` addr with depth of `NumberOfRRUs*NumbersOfPePerPixelMatrix`
    input wire [NumbersOfDoubleColumns-1:0] pe_valid_hit_i  // high if there is data
);
  // wire definitions
  wire rst;

  // ////////////////////////////////////////////////////////////////
  // sbb interfaces, diff2se and se2diff
  wire sbb_clk;
  wire sbb_rst_bar;
  wire sbb_sync;
  wire sbb_scclk;
  wire sbb_scwr;
  wire sbb_scrd;
  wire sbb_tx_data;
  wire [4:0] sbb_addr;

  sbb_per_interfaces sbb_per_interfaces_inst (
      .sbb_clk_p_i(sbb_clk_p_i),
      .sbb_clk_n_i(sbb_clk_n_i),
      .sbb_rst_bar_p_i(sbb_rst_bar_p_i),
      .sbb_rst_bar_n_i(sbb_rst_bar_n_i),
      .sbb_sync_p_i(sbb_sync_p_i),
      .sbb_sync_n_i(sbb_sync_n_i),
      .sbb_scclk_p_i(sbb_scclk_p_i),
      .sbb_scclk_n_i(sbb_scclk_n_i),
      .sbb_scwr_p_i(sbb_scwr_p_i),
      .sbb_scwr_n_i(sbb_scwr_n_i),
      .sbb_scrd_p_o(sbb_scrd_p_o),
      .sbb_scrd_n_o(sbb_scrd_n_o),
      .sbb_tx_data_p_o(sbb_tx_data_p_o),
      .sbb_tx_data_n_o(sbb_tx_data_n_o),
      .sbb_clk_o(sbb_clk),
      .sbb_rst_bar_o(sbb_rst_bar),
      .sbb_sync_o(sbb_sync),
      .sbb_scclk_o(sbb_scclk),
      .sbb_scwr_o(sbb_scwr),
      .sbb_scrd_i(sbb_scrd),
      .sbb_tx_data_i(sbb_tx_data)
  );


  // ////////////////////////////////////////////////////////////////
  // sc_endpoint - carbon copy from mosaix_rtl/slow_control/rtl/gen/sc_tile_periphery_endpoint_inst.svh


  wire [8:0] sc_tile_periphery_address;
  wire [8:0] sc_tile_periphery_bcast_address;
  wire sc_tile_periphery_bcast_enable;
  wire sc_tile_periphery_clk;
  wire sc_tile_periphery_rst;
  wire sc_tile_periphery_wr;
  wire sc_tile_periphery_rd;
  wire cfg_rw_clock_config__base_clk_rate;
  wire cfg_rw_readout_config__rru_mode;
  wire cfg_rw_integration_window_config__intg_window_mode;
  wire [14:0] cfg_rw_integration_window_config__intg_window_gen_counter_threshold;
  wire [15:0] cfg_ro_integration_window_readout__intg_window_counter;

  sc_tile_periphery_endpoint sc_tile_periphery_endpoint (
      .cfg_rw_clock_config__base_clk_rate(cfg_rw_clock_config__base_clk_rate),
      .cfg_rw_readout_config__rru_mode(cfg_rw_readout_config__rru_mode),
      .cfg_rw_integration_window_config__intg_window_mode (cfg_rw_integration_window_config__intg_window_mode),
      .cfg_rw_integration_window_config__intg_window_gen_counter_threshold (cfg_rw_integration_window_config__intg_window_gen_counter_threshold),
      .cfg_ro_integration_window_readout__intg_window_counter (cfg_ro_integration_window_readout__intg_window_counter),
      .slow_control_address(sc_tile_periphery_address),
      .slow_control_bcast_address(sc_tile_periphery_bcast_address),
      .slow_control_bcast_enable(sc_tile_periphery_bcast_enable),
      .slow_control_clk(sc_tile_periphery_clk),
      .slow_control_rst(sc_tile_periphery_rst),
      .slow_control_wr(sc_tile_periphery_wr),
      .slow_control_rd(sc_tile_periphery_rd)
  );

  assign sc_tile_periphery_address = {tile_addr_i, 1'b1};
  assign sc_tile_periphery_bcast_address = {tile_addr_i, 1'b1};
  assign sc_tile_periphery_bcast_enable = 1'b1;
  assign sc_tile_periphery_clk = sbb_scclk;
  assign sc_tile_periphery_rst = rst;
  assign sc_tile_periphery_wr = sbb_scwr;

  // or'ing of sc_periphery_endpoint and sc_ubias_endpoint
  assign sbb_scrd = sc_tile_periphery_rd | ubias_scrd_i;

  // ubias interface
  assign ubias_scclk_o = sbb_scclk;
  assign ubias_scrst_o = rst;
  assign ubias_scwr_o = sbb_scwr;


  // ////////////////////////////////////////////////////////////////

  wire clk160M;
  assign clk160M = sbb_clk;
  wire rst_bar;
  assign rst_bar = sbb_rst_bar;
  wire sync;
  assign sync = sbb_sync;

  // ////////////////////////////////////////////////////////////////
  // clk'ing
  wire clk_ser;  // serializer clock at 160 MHz
  wire clk_base;  // base clk, 40 MHz clock or 20 MHz
  wire clk_base_fifo;  // same as base clk, 40 MHz clock or 20 MHz, but targeted to the FIFOs
  wire cfg_wr_base_clk_rate;
  wire scclk;
  //tmrg do_not_triplicate clk_base_fifo
  clk_div clk_div_inst (
      .clk_i(clk160M),
      .clk_ser_o(clk_ser),
      .clk_base_o(clk_base),
      .clk_base_fifo_o(clk_base_fifo),
      .scclk_o(scclk),
      .cfg_wr_base_clk_rate_i(cfg_wr_base_clk_rate)
  );

  // ////////////////////////////////////////////////////////////////
  // reset synchronizer
  // accepts async reset-low, generates sync-release reset high
  reset_sync reset_sync_clk (
      .clk_i(clk_base),
      .async_reset_b_i(rst_bar),
      .sync_reset_o(rst)
  );

  // ////////////////////////////////////////////////////////////////
  // sync synchronizer
  wire syncsync;
  async_sync async_sync_inst (
      .clk_i  (clk_base),
      .async_i(sync),
      .sync_o (syncsync)
  );

  // ////////////////////////////////////////////////////////////////
  // generates the integration window, depending on chosen mode
  // 0 -> Generates frame pulse on `sync_i`'s rising edge
  // 1 -> Generates self frame pulse, when `frame_pulse_threshold_i` is reached
  wire frame_pulse;
  wire [15:0] cfg_ro_intg_window_counter;
  wire cfg_wr_intg_window_mode;
  wire [14:0] cfg_wr_intg_window_gen_counter_threshold;
  frame_pulse_generator frame_pulse_generator (
      .clk_i(clk_base),
      .rst_i(rst),
      .sync_i(syncsync),
      .frame_pulse_mode_i(cfg_wr_intg_window_mode),
      .frame_pulse_threshold_i(cfg_wr_intg_window_gen_counter_threshold),
      .frame_pulse_counter_o(cfg_ro_intg_window_counter),
      .frame_pulse_o(frame_pulse)
  );

  // ////////////////////////////////////////////////////////////////
  // top readout unit (includes regional readout unit)
  wire cfg_wr_rru_mode;  // 0 -> frame crop, 1 -> frame drop
  tru #(
      .NumbersOfDoubleColumns(NumbersOfDoubleColumns),
      .NumbersOfRows(NumbersOfRows),
      .FifoDepth(FifoDepth)
  ) tru (
      .clk_base_i(clk_base),
      .clk_base_fifo_i(clk_base_fifo),
      .clk_ser_i(clk_ser),
      .rst_i(rst),
      .frame_pulse_i(frame_pulse),

      .pe_frame_pulse_o(pe_frame_pulse_o),
      .pe_pixel_reset_bar_o(pe_pixel_reset_bar_o),
      .pe_clear_intg_o(pe_clear_intg_o),
      .pe_clear_ro_o(pe_clear_ro_o),
      .pe_pixel_addr_i(pe_pixel_addr_i),
      .pe_valid_hit_i(pe_valid_hit_i),

      .tx_data_o(sbb_tx_data),

      .cfg_wr_base_clk_rate_i(cfg_wr_base_clk_rate),
      .cfg_ro_intg_window_counter_i(cfg_ro_intg_window_counter[7:0]),
      .cfg_rru_mode_i(cfg_wr_rru_mode)
  );

  // ////////////////////////////////////////////////////////////////
  // matrix controller block
  // it controls the PULSE_EN, MASK, etc

  // ////////////////////////////////////////////////////////////////
  // testout?
  //assign testout = 0

endmodule
