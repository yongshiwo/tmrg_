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
    parameter NumberOfCols       = 32,
    parameter NumberOfRows       = 427,
    parameter NumberOfDoubleCols = NumberOfCols / 2,
    parameter DColRowAddrBitW    = $clog2(NumberOfRows) + 1,
    parameter SColRowAddrBitW    = $clog2(NumberOfRows)
) (

    // outside world interfaces
    input  wire       top1_bottom0_i,   // top=1,bottom=0
    input  wire [1:0] tile_addr_i,      // address within the rsu; 1 to 3
    input  wire [4:0] sbb_addr_i,       // sbb addr, 0:broadcast; 1-24
    input  wire       sbb_clk_p_i,      // 160 MHz clock, differential
    input  wire       sbb_clk_n_i,      // 160 MHz clock, differential
    output wire       sbb_tx_data_p_o,  // 160 Mbps differential data output
    output wire       sbb_tx_data_n_o,  // 160 Mbps differential data output
    input  wire       sc_rst_i,         // reset, quasi-static
    input  wire       sc_sync_i,        // very slow clock (>1us), async
    input  wire       sc_wr_i,          // chip control slow control
    output wire       sc_rd_o,          // chip control slow control

    // pixel matrix interfaces
    output wire [NumberOfDoubleCols-1:0] perip_frame_o,  // frame pulse
    output wire [NumberOfDoubleCols-1:0] perip_pix_rst_o,  // clear pixel after readout
    output wire [NumberOfDoubleCols-1:0] perip_clr_int_o,                       // global integration FF clear, level sensitive
    output wire [NumberOfDoubleCols-1:0] perip_clr_ro_o,                        // global readout FF clear, level sensitive
    input  wire [NumberOfDoubleCols*DColRowAddrBitW-1:0] perip_hit_row_addr_i,  // row addr of pixel with a hti (1 per double col)
    input wire [NumberOfDoubleCols-1:0] perip_hit_valid_i,  // high if there is data
    output wire [NumberOfDoubleCols-1:0] perip_pulse_cmd_o,  // Pulse command
    output wire perip_dpulse_sel_o,  // Pulse command drives dpulse instead of apulse
    output wire perip_cfg_data_o,  // configuration data
    output wire [NumberOfCols-1:0] perip_cfg_col_sel_o,                         // col address where configuration has to be applied
    output wire perip_cfg_pulse_en_o,  // select pulse_en latch
    output wire perip_cfg_mask_o,  // select mask latch
    output wire [SColRowAddrBitW-1:0] perip_cfg_row_addr_o,                     // row address where cfg_pulse_en and cfg_mask have to be applied

    // ubias interfaces
    output wire [9:0] bgr_set_o,          // ubias control
    output wire [3:0] tune_curr_o,        // ubias control
    output wire [3:0] tune_volt_o,        // ubias control
    output wire [6:0] ndac_ibias_o,       // ubias control
    output wire [6:0] ndac_ireset_o,      // ubias control
    output wire       en_hr_ireset_o,     // ubias control
    output wire [6:0] ndac_idb_o,         // ubias control
    output wire [6:0] ndac_vs_o,          // ubias control
    output wire [8:0] ndac_vcasb_o,       // ubias control
    output wire [8:0] ndac_vpulseh_o,     // ubias control
    output wire       en_amp_pwr_boost_o  // ubias control
);

  // ///////////////////////////////////////////////////////////////////////////////////////////////
  // tmrg default triplicate
  // tmrg do_not_triplicate top1_bottom0_i
  // tmrg do_not_triplicate tile_addr_i
  // tmrg do_not_triplicate sbb_addr_i
  // tmrg do_not_triplicate sbb_clk_p_i
  // tmrg do_not_triplicate sbb_clk_n_i
  // tmrg do_not_triplicate sbb_tx_data_p_o
  // tmrg do_not_triplicate sbb_tx_data_n_o
  // tmrg do_not_triplicate sc_rst_i
  // tmrg do_not_triplicate sc_sync_i
  // tmrg do_not_triplicate sc_wr_i
  // tmrg do_not_triplicate sc_rd_o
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

  // do not triplicate internal signals
  // tmrg do_not_triplicate sbb_clk
  // tmrg do_not_triplicate clk_40Mbase_fifo
  // tmrg do_not_triplicate clk_160Mser
  // tmrg do_not_triplicate sbb_tx_data

  // ////////////////////////////////////////////////////////////////
  // pdomain interfaces
  wire [4:0] sbb_addr;
  wire sbb_clk;
  wire sc_rst;
  wire sc_sync;
  wire sc_wr;
  wire sc_rd;

  pdomain_periphery_interfaces_wrapper pdomain_periphery_interfaces_wrapper_inst (
      .sbb_addr_i(sbb_addr_i),
      .sbb_addr_o(sbb_addr),
      .sbb_clk_p_i(sbb_clk_p_i),
      .sbb_clk_n_i(sbb_clk_n_i),
      .sbb_clk_o(sbb_clk),
      .sc_rst_i(sc_rst_i),
      .sc_rst_o(sc_rst),
      .sc_sync_i(sc_sync_i),
      .sc_sync_o(sc_sync),
      .sc_wr_i(sc_wr_i),
      .sc_wr_o(sc_wr),
      .sc_rd_i(sc_rd),
      .sc_rd_o(sc_rd_o),
      .sbb_tx_data_i(sbb_tx_data),
      .sbb_tx_data_p_o(sbb_tx_data_p_o),
      .sbb_tx_data_n_o(sbb_tx_data_n_o)
  );

  // ////////////////////////////////////////////////////////////////
  wire [7:0] tile_addr;
  wire [7:0] tile_bcast_addr;
  wire [7:0] tile_bcast_addr_mask;
  sensor_tile_addr_decoder sensor_tile_addr_decoder_inst (
      .top1_bottom0_i(top1_bottom0_i),
      .tile_addr_i(tile_addr_i),
      .sbb_addr_i(sbb_addr),
      .tile_addr_o(tile_addr),
      .tile_bcast_addr_o(tile_bcast_addr),
      .tile_bcast_addr_mask_o(tile_bcast_addr_mask)
  );

  // ////////////////////////////////////////////////////////////////
  // clk'ing
  wire clk_160Mser;
  wire clk_40Mbase;  // base clk, 40 MHz clk
  wire clk_40Mbase_fifo;  // same as base clk, 40 MHz but targeted to the untriplicated part of the FIFOs

  clk_div clk_div_inst (
      .clk_i(sbb_clk),
      .clk_160Mser_o(clk_160Mser),
      .clk_40Mbase_o(clk_40Mbase),
      .clk_40Mbase_fifo_o(clk_40Mbase_fifo)
  );

  // ////////////////////////////////////////////////////////////////
  // reset synchronizer
  // accepts async reset high, generates sync-release reset high
  wire rst;
  per_reset_sync reset_sync_clk (
      .clk_i(clk_40Mbase),
      .async_reset_i(sc_rst),
      .sync_reset_o(rst)
  );

  // ////////////////////////////////////////////////////////////////
  // tile sc_endpoint
  `include "sc_tile_endpoint_inst.svh"
  assign sc_tile_endpoint_address = tile_addr;
  assign sc_tile_endpoint_bcast_address = tile_bcast_addr;
  assign sc_tile_endpoint_bcast_address_mask = tile_bcast_addr_mask;
  assign sc_tile_endpoint_bcast_enable = 1'b1;
  assign sc_tile_clk = clk_40Mbase;
  assign sc_tile_rst = rst;
  assign sc_tile_wr = sc_wr;
  assign sc_rd = sc_tile_rd;

  // ////////////////////////////////////////////////////////////////
  // sync synchronizer
  // this only synchronizes the sync to clk40M base
  wire sync;
  async_sync async_sync_inst (
      .clk_i  (clk_40Mbase),
      .async_i(sc_sync),
      .sync_o (sync)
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
      .sync_i(sync),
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

  // ////////////////////////////////////////////////////////////////
  // ubias from endpoint
  assign bgr_set_o          = cfg_rw_bgr_set__bgr_set;
  assign tune_curr_o        = cfg_rw_bgr_dac__tune_curr;
  assign tune_volt_o        = cfg_rw_bgr_dac__tune_volt;
  assign ndac_ibias_o       = cfg_rw_ndac_ibias__ndac_ibias;
  assign ndac_ireset_o      = cfg_rw_ndac_ireset__ndac_ireset;
  assign en_hr_ireset_o     = cfg_rw_en_hr_ireset__en_hr_ireset;
  assign ndac_idb_o         = cfg_rw_ndac_idb__ndac_idb;
  assign ndac_vs_o          = cfg_rw_ndac_vs__ndac_vs;
  assign ndac_vcasb_o       = cfg_rw_ndac_vcasb__ndac_vcasb;
  assign ndac_vpulseh_o     = cfg_rw_ndac_vpulseh__ndac_vpulseh;
  assign en_amp_pwr_boost_o = cfg_rw_en_amp_pwr_boost__en_amp_pwr_boost;

endmodule
