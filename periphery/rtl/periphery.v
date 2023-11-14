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


module periphery #(
    parameter NrOfRrus           = 4,
    parameter FifoDepth          = 160,
    parameter NumberOfDoubleCols = 78,
    parameter NumberOfCols       = NumberOfDoubleCols * 2,
    parameter NumberOfRows       = 427,
    parameter DColRowAddrBitW    = $clog2(NumberOfRows) + 1,
    parameter SColRowAddrBitW    = $clog2(NumberOfRows)
) (

    // interface with sbb is differential
    input wire top1_bottom0_i,  // top=1,bottom=0
    input  wire [1:0] rsu_tile_addr_i,   // address within the rsu; 1->6 : bottom ; 7 - 12 : top ; 0:invalid; 13-15:invalid
    input wire [4:0] sbb_tile_addr_p_i,  // address set by the sbb
    input wire [4:0] sbb_tile_addr_n_i,  // address set by the sbb
    input wire sbb_clk_p_i,  // 160 MHz clock, differential
    input wire sbb_clk_n_i,  // 160 MHz clock, differential
    input wire sbb_rst_bar_p_i,  // quasi-static, reset bar
    input wire sbb_rst_bar_n_i,  // quasi-static, reset bar
    input wire sbb_sync_p_i,  // very slow clock (>1us), async
    input wire sbb_sync_n_i,  // very slow clock (>1us), async
    input wire sbb_scclk_p_i,  // 2.5 MHz slow control clock
    input wire sbb_scclk_n_i,  // 2.5 MHz slow control clock
    input wire sbb_scwr_p_i,  //
    input wire sbb_scwr_n_i,  //
    output wire sbb_scrd_p_o,  //
    output wire sbb_scrd_n_o,  //
    output wire sbb_tx_data_p_o,  //
    output wire sbb_tx_data_n_o,  //

    output wire [NumberOfDoubleCols-1:0] perip_frame_o,  // frame pulse
    output wire [NumberOfDoubleCols-1:0] perip_pix_rst_o,  // clear pixel after readout
    output wire [NumberOfDoubleCols-1:0] perip_clr_int_o,// global integration FF clear, level sensitive
    output wire [NumberOfDoubleCols-1:0] perip_clr_ro_o, // global readout FF clear, level sensitive
    input wire [NumberOfDoubleCols*DColRowAddrBitW-1:0] perip_hit_row_addr_i, // row addr of pixel with a hti (1 per double col)
    input wire [NumberOfDoubleCols-1:0] perip_hit_valid_i,  // high if there is data
    output wire [NumberOfDoubleCols-1:0] perip_pulse_cmd_o,  // Pulse command
    output wire perip_dpulse_sel_o,  // Pulse command drives dpulse instead of apulse
    output wire perip_cfg_data_o,  // configuration data
    output wire [NumberOfCols-1:0] perip_cfg_col_sel_o, // col address where configuration has to be applied
    output wire perip_cfg_pulse_en_o,  // select pulse_en latch
    output wire perip_cfg_mask_o,  // select mask latch
    output wire [SColRowAddrBitW-1:0] perip_cfg_row_addr_o, // row address where cfg_pulse_en and cfg_mask have to be applied
    output wire [9:0] bgr_set_o,
    output wire [3:0] tune_curr_o,
    output wire [3:0] tune_volt_o,
    output wire [6:0] ndac_ibias_o,
    output wire [6:0] ndac_ireset_o,
    output wire en_hr_ireset_o,
    output wire [6:0] ndac_idb_o,
    output wire [6:0] ndac_vs_o,
    output wire [8:0] ndac_vcasb_o,
    output wire [8:0] ndac_vpulseh_o,
    output wire en_amp_pwr_boost_o,
    output wire mon_tile_sel_o,
    output wire [4:0] mon_curr_sel_o,
    output wire [8:0] mon_volt_sel_o

);

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // tmrg default triplicate

  // do not triplicate any of the IOs
  // tmrg do_not_triplicate top1_bottom0_i
  // tmrg do_not_triplicate rsu_tile_addr_i
  // tmrg do_not_triplicate sbb_tile_addr_p_i
  // tmrg do_not_triplicate sbb_tile_addr_n_i
  // tmrg do_not_triplicate sbb_clk_p_i
  // tmrg do_not_triplicate sbb_clk_n_i
  // tmrg do_not_triplicate sbb_rst_bar_p_i
  // tmrg do_not_triplicate sbb_rst_bar_n_i
  // tmrg do_not_triplicate sbb_sync_p_i
  // tmrg do_not_triplicate sbb_sync_n_i
  // tmrg do_not_triplicate sbb_scclk_p_i
  // tmrg do_not_triplicate sbb_scclk_n_i
  // tmrg do_not_triplicate sbb_scwr_p_i
  // tmrg do_not_triplicate sbb_scwr_n_i
  // tmrg do_not_triplicate sbb_scrd_p_o
  // tmrg do_not_triplicate sbb_scrd_n_o
  // tmrg do_not_triplicate sbb_tx_data_p_o
  // tmrg do_not_triplicate sbb_tx_data_n_o
  // tmrg do_not_triplicate perip_frame_o
  // tmrg do_not_triplicate perip_pix_rst_o
  // tmrg do_not_triplicate perip_clr_int_o
  // tmrg do_not_triplicate perip_clr_ro_o
  // tmrg do_not_triplicate perip_hit_row_addr_i
  // tmrg do_not_triplicate perip_hit_valid_i
  // tmrg do_not_triplicate perip_pulse_cmd_o
  // tmrg do_not_triplicate perip_dpulse_sel_o
  // tmrg do_not_triplicate perip_cfg_data_o
  // tmrg do_not_triplicate perip_cfg_col_sel_o
  // tmrg do_not_triplicate perip_cfg_pulse_en_o
  // tmrg do_not_triplicate perip_cfg_mask_o
  // tmrg do_not_triplicate perip_cfg_row_addr_o
  // tmrg do_not_triplicate bgr_set_o
  // tmrg do_not_triplicate tune_curr_o
  // tmrg do_not_triplicate tune_volt_o
  // tmrg do_not_triplicate ndac_ibias_o
  // tmrg do_not_triplicate ndac_ireset_o
  // tmrg do_not_triplicate en_hr_ireset_o
  // tmrg do_not_triplicate ndac_idb_o
  // tmrg do_not_triplicate ndac_vs_o
  // tmrg do_not_triplicate ndac_vcasb_o
  // tmrg do_not_triplicate ndac_vpulseh_o
  // tmrg do_not_triplicate en_amp_pwr_boost_o
  // tmrg do_not_triplicate mon_tile_sel_o
  // tmrg do_not_triplicate mon_curr_sel_o
  // tmrg do_not_triplicate mon_volt_sel_o

  // do not triplicate internal signals
  // tmrg do_not_triplicate sbb_clk
  // tmrg do_not_triplicate clk_40Mbase_fifo
  // tmrg do_not_triplicate clk_160Mser
  // tmrg do_not_triplicate sbb_tx_data tx_data_o


  // wire definitions
  wire rst;
  wire rst_sc;

  // ////////////////////////////////////////////////////////////////
  // sbb interfaces
  wire sbb_clk;
  wire sbb_rst_bar;
  wire sbb_sync;
  wire sbb_scclk;
  wire sbb_scwr;
  wire sbb_scrd;
  wire sbb_tx_data;
  wire sbb_tx_bias_io;
  wire [4:0] sbb_tx_cal_i;
  wire sbb_tx_en_i;
  wire [4:0] sbb_tile_addr;

  sbb_periphery_interfaces_wrapper sbb_periphery_interfaces_wrapper_inst (
      .sbb_tile_addr_p_i(sbb_tile_addr_p_i),
      .sbb_tile_addr_n_i(sbb_tile_addr_n_i),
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
      .sbb_tile_addr_o(sbb_tile_addr),
      .sbb_clk_o(sbb_clk),
      .sbb_rst_bar_o(sbb_rst_bar),
      .sbb_sync_o(sbb_sync),
      .sbb_scclk_o(sbb_scclk),
      .sbb_scwr_o(sbb_scwr),
      .sbb_scrd_i(sbb_scrd),
      .sbb_tx_data_i(sbb_tx_data),
      .bias_io(sbb_tx_bias_io),
      .sbb_tx_cal_i(sbb_tx_cal_i),
      .en_i(sbb_tx_en_i)
  );

  // ////////////////////////////////////////////////////////////////
  wire [7:0] tile_addr;
  sensor_tile_addr_decoder sensor_tile_addr_decoder_inst (
      .top1_bottom0_i(top1_bottom0_i),
      .rsu_tile_addr_i(rsu_tile_addr_i),
      .sbb_addr_i(sbb_tile_addr),
      .tile_addr_o(tile_addr)
  );

  // ////////////////////////////////////////////////////////////////
  // sc_endpoint
  `include "sc_tile_periphery_endpoint_inst.svh"
  assign sc_tile_periphery_address = tile_addr;
  assign sc_tile_periphery_bcast_address = tile_addr;
  assign sc_tile_periphery_bcast_enable = 1'b1;
  assign sc_tile_periphery_clk = sbb_scclk;
  assign sc_tile_periphery_rst = rst_sc;
  assign sc_tile_periphery_wr = sbb_scwr;
  assign sbb_scrd = sc_tile_periphery_rd;

  // ////////////////////////////////////////////////////////////////
  wire rst_bar;
  assign rst_bar = sbb_rst_bar;
  wire sync;
  assign sync = sbb_sync;

  // ////////////////////////////////////////////////////////////////
  // clk'ing
  wire clk_160Mser;
  wire clk_40Mbase;  // base clk, 40 MHz clk
  wire clk_40Mbase_fifo;  // same as base clk, 40 MHz but targeted to the untriplicated part of the FIFOs
  wire scclk;

  clk_div clk_div_inst (
      .clk_i(sbb_clk),
      .clk_160Mser_o(clk_160Mser),
      .clk_40Mbase_o(clk_40Mbase),
      .clk_40Mbase_fifo_o(clk_40Mbase_fifo)
  );

  // ////////////////////////////////////////////////////////////////
  // reset synchronizer
  // accepts async reset-low, generates sync-release reset high
  reset_sync reset_sync_clk (
      .clk_i(clk_40Mbase),
      .async_reset_b_i(rst_bar),
      .sync_reset_o(rst)
  );

  reset_sync reset_sc_sync_clk (
      .clk_i(sbb_scclk),
      .async_reset_b_i(rst_bar),
      .sync_reset_o(rst_sc)
  );

  // ////////////////////////////////////////////////////////////////
  // sync synchronizer
  wire syncsync;
  async_sync async_sync_inst (
      .clk_i  (clk_40Mbase),
      .async_i(sync),
      .sync_o (syncsync)
  );

  // ////////////////////////////////////////////////////////////////
  // generates the integration window, depending on chosen mode
  // 0 -> Generates frame pulse on `sync_i`'s rising edge
  // 1 -> Generates self frame pulse, when `frame_pulse_threshold_i` is reached
  wire frame_pulse;
  wire cfg_wr_intg_window_mode;
  wire [14:0] cfg_wr_intg_window_gen_counter_threshold;
  wire [15:0] cfg_ro_intg_window_counter;
  assign cfg_ro_integration_window_readout__intg_window_counter = cfg_ro_intg_window_counter;
  assign cfg_wr_intg_window_mode = cfg_rw_integration_window_config__intg_window_mode;
  assign cfg_wr_intg_window_gen_counter_threshold = cfg_rw_integration_window_config__intg_window_gen_counter_threshold;
  frame_pulse_generator frame_pulse_generator (
      .clk_i(clk_40Mbase),
      .rst_i(rst),
      .sync_i(syncsync),
      .frame_pulse_mode_i(cfg_wr_intg_window_mode),
      .frame_pulse_threshold_i(cfg_wr_intg_window_gen_counter_threshold),
      .frame_pulse_counter_o(cfg_ro_intg_window_counter),
      .frame_pulse_o(frame_pulse)
  );

  // ////////////////////////////////////////////////////////////////
  // top readout unit (includes regional readout units)
  wire cfg_wr_rru_mode;  // 0 -> frame crop, 1 -> frame drop
  assign cfg_wr_rru_mode = cfg_rw_readout_config__rru_mode;
  tru #(
      .NrOfRrus(NrOfRrus),
      .NumberOfDoubleCols(NumberOfDoubleCols),
      .NumberOfRows(NumberOfRows),
      .FifoDepth(FifoDepth)
  ) tru (
      .clk_40Mbase_i(clk_40Mbase),
      .clk_40Mbase_fifo_i(clk_40Mbase_fifo),
      .clk_160Mser_i(clk_160Mser),
      .rst_i(rst),
      .frame_pulse_i(frame_pulse),
      .perip_frame_o(perip_frame_o),
      .perip_pix_rst_o(perip_pix_rst_o),
      .perip_clr_int_o(perip_clr_int_o),
      .perip_clr_ro_o(perip_clr_ro_o),
      .perip_hit_row_addr_i(perip_hit_row_addr_i),
      .perip_hit_valid_i(perip_hit_valid_i),
      .tx_data_o(sbb_tx_data),
      .cfg_ro_intg_window_counter_i(cfg_ro_intg_window_counter[7:0]),
      .cfg_rru_mode_i(cfg_wr_rru_mode)
  );

  // ////////////////////////////////////////////////////////////////
  // matrix controller block
  // it controls the PULSE_EN, MASK, etc
  matrix_controller #(
      .NumberOfDoubleCols(NumberOfDoubleCols),
      .NumberOfRows(NumberOfRows)
  ) matrix_controller_inst (
      .clk(clk_40Mbase),
      .rst(rst)
  );

endmodule
