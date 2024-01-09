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


module sensor_tile #(
    parameter Top1Bottom0        = 1,
    parameter SensorTileIndex    = 0,
    parameter FifoDepth          = 128,
    parameter NumberOfCols       = 156,
    parameter NumberOfRows       = 427,
    parameter NumberOfDoubleCols = NumberOfCols / 2,
    parameter DColRowAddrBitW    = $clog2(NumberOfRows) + 1,
    parameter SColRowAddrBitW    = $clog2(NumberOfRows)
) (
    // control
    input  wire [4:0] sbb_addr_i,             // ssb addr
    input  wire       sbb_clk_p_i,            // 160 MHz clock
    input  wire       sbb_clk_n_i,            // 160 MHz clock
    input  wire       sc_rst_i,               // quasi-static, reset bar
    input  wire       sc_sync_i,              // very slow clock (>1us), async
    input  wire       sc_wr_i,                // 2.5 Mbps slow control write line
    output wire       sc_rd_o,                // 2.5 Mbps slow control read line
    output wire       sbb_tx_data_p_o,        // 160 Mbps readout line
    output wire       sbb_tx_data_n_o,        // 160 Mbps readout line
    input  wire       sw_avdd_en_i,           // control of the power switches
    input  wire       sw_dvdd_en_i,           // control of the power switches
    input  wire       sw_psub_en_i,           // control of the power switches
    input  wire       ubias_mon_tile_sel_i,   // control of the monitoring block via the PM_SC block
    inout  wire       ubias_mon_volt_mon_io,  // global line for ubias monitoring
    inout  wire       ubias_mon_curr_mon_io   // global line for ubias monitoring
);

  // ////////////////////////////////////////////////////////////////
  // Wires
  wire [                NumberOfDoubleCols-1:0] perip_frame;
  wire [                NumberOfDoubleCols-1:0] perip_pix_rst;
  wire [                NumberOfDoubleCols-1:0] perip_clr_int;
  wire [                NumberOfDoubleCols-1:0] perip_clr_ro;
  wire [NumberOfDoubleCols*DColRowAddrBitW-1:0] perip_hit_row_addr;
  wire [                NumberOfDoubleCols-1:0] perip_hit_valid;
  wire [                NumberOfDoubleCols-1:0] perip_pulse_cmd;
  wire                                          perip_dpulse_sel;
  wire                                          perip_cfg_data;
  wire [                      NumberOfCols-1:0] perip_cfg_col_sel;
  wire                                          perip_cfg_pulse_en;
  wire                                          perip_cfg_mask;
  wire [                   SColRowAddrBitW-1:0] perip_cfg_row_addr;

  // analog signals
  wire [                NumberOfDoubleCols-1:0] ubias_ibias;
  wire [                NumberOfDoubleCols-1:0] ubias_ireset;
  wire [                NumberOfDoubleCols-1:0] ubias_idb;
  wire [                NumberOfDoubleCols-1:0] ubias_ibiasn;
  wire [                NumberOfDoubleCols-1:0] ubias_vs;
  wire [                NumberOfDoubleCols-1:0] ubias_vrcas;
  wire [                NumberOfDoubleCols-1:0] ubias_vcasb;
  wire [                NumberOfDoubleCols-1:0] ubias_vcasn;
  wire [                NumberOfDoubleCols-1:0] ubias_vpulseh;
  wire [                NumberOfDoubleCols-1:0] ubias_vpulsel;

  // ubias conn
  wire [                                   9:0] ubias_bgr_set;
  wire [                                   3:0] ubias_tune_curr;
  wire [                                   3:0] ubias_tune_volt;
  wire [                                   6:0] ubias_ndac_ibias;
  wire [                                   6:0] ubias_ndac_ireset;
  wire                                          ubias_en_hr_ireset;
  wire [                                   6:0] ubias_ndac_idb;
  wire [                                   6:0] ubias_ndac_vs;
  wire [                                   8:0] ubias_ndac_vcasb;
  wire [                                   8:0] ubias_ndac_vpulseh;
  wire                                          ubias_en_amp_pwr_boost;
  wire [                NumberOfDoubleCols-1:0] ubias_ibias_io;
  wire [                NumberOfDoubleCols-1:0] ubias_ibiasn_io;
  wire [                NumberOfDoubleCols-1:0] ubias_vcasn_io;
  wire [                NumberOfDoubleCols-1:0] ubias_ireset_io;
  wire [                NumberOfDoubleCols-1:0] ubias_vrcas_io;
  wire [                NumberOfDoubleCols-1:0] ubias_idb_io;
  wire [                NumberOfDoubleCols-1:0] ubias_vs_io;
  wire [                NumberOfDoubleCols-1:0] ubias_vcasb_io;
  wire [                NumberOfDoubleCols-1:0] ubias_vpulseh_io;
  wire [                NumberOfDoubleCols-1:0] ubias_vpulsel_io;

  // ////////////////////////////////////////////////////////////////
  // to be placed abutted to the periphery
  wire                                          top1_bottom0;
  wire [                                   1:0] tile_addr;
  tile_addr_gen #(
      .Top1Bottom0(Top1Bottom0),
      .SensorTileIndex(SensorTileIndex)
  ) tile_addr_gen_inst (
      .top1_bottom0_o (top1_bottom0),
      .rsu_tile_addr_o(tile_addr)
  );

  // ////////////////////////////////////////////////////////////////
  // unit bias
  //  - includes unit bias macrocell
  //  - direct drive of cfg signal from periphery
  wire [4:0] mon_curr_sel_i_nc;
  wire [8:0] mon_volt_sel_i_nc;
  unit_bias_wrapper #(
      .NumberOfDoubleCols(NumberOfDoubleCols)
  ) unit_bias_wrapper_inst (
      .ibias_io(ubias_ibias_io),
      .ibiasn_io(ubias_ibiasn_io),
      .vcasn_io(ubias_vcasn_io),
      .ireset_io(ubias_ireset_io),
      .vrcas_io(ubias_vrcas_io),
      .idb_io(ubias_idb_io),
      .vs_io(ubias_vs_io),
      .vcasb_io(ubias_vcasb_io),
      .vpulseh_io(ubias_vpulseh_io),
      .vpulsel_io(ubias_vpulsel_io),
      .bgr_set_i(ubias_bgr_set),
      .tune_curr_i(ubias_tune_curr),
      .tune_volt_i(ubias_tune_volt),
      .ndac_ibias_i(ubias_ndac_ibias),
      .ndac_ireset_i(ubias_ndac_ireset),
      .en_hr_ireset_i(ubias_en_hr_ireset),
      .ndac_idb_i(ubias_ndac_idb),
      .ndac_vs_i(ubias_ndac_vs),
      .ndac_vcasb_i(ubias_ndac_vcasb),
      .ndac_vpulseh_i(ubias_ndac_vpulseh),
      .en_amp_pwr_boost_i(ubias_en_amp_pwr_boost),
      .mon_tile_sel_i(ubias_mon_tile_sel_i),
      .mon_curr_sel_i(mon_curr_sel_i_nc),        // unclear where these should from for now. see https://indico.cern.ch/event/1364180/?note=261519#83-aob
      .mon_volt_sel_i(mon_volt_sel_i_nc),        // unclear where these should from for now. see https://indico.cern.ch/event/1364180/?note=261519#83-aob
      .mon_volt_mon_io(ubias_mon_volt_mon_io),
      .mon_curr_mon_io(ubias_mon_curr_mon_io)
  );

  // ////////////////////////////////////////////////////////////////
  // pixel matrix
  pixel_matrix_wrapper #(
      .SensorTileIndex(SensorTileIndex),
      .NumberOfRows(NumberOfRows),
      .NumberOfCols(NumberOfCols)
  ) pixel_matrix_wrapper_inst (
      .perip_frame_i       (perip_frame),
      .perip_pix_rst_i     (perip_pix_rst),
      .perip_clr_int_i     (perip_clr_int),
      .perip_clr_ro_i      (perip_clr_ro),
      .perip_hit_row_addr_o(perip_hit_row_addr),
      .perip_hit_valid_o   (perip_hit_valid),
      .perip_pulse_cmd_i   (perip_pulse_cmd),
      .perip_dpulse_sel_i  (perip_dpulse_sel),
      .perip_cfg_data_i    (perip_cfg_data),
      .perip_cfg_col_sel_i (perip_cfg_col_sel),
      .perip_cfg_pulse_en_i(perip_cfg_pulse_en),
      .perip_cfg_mask_i    (perip_cfg_mask),
      .perip_cfg_row_addr_i(perip_cfg_row_addr),
      .ubias_ibias_i       (ubias_ibias_io),
      .ubias_ireset_i      (ubias_ireset_io),
      .ubias_idb_i         (ubias_idb_io),
      .ubias_ibiasn_i      (ubias_ibiasn_io),
      .ubias_vs_i          (ubias_vs_io),
      .ubias_vrcas_i       (ubias_vrcas_io),
      .ubias_vcasb_i       (ubias_vcasb_io),
      .ubias_vcasn_i       (ubias_vcasn_io),
      .ubias_vpulseh_i     (ubias_vpulseh_io),
      .ubias_vpulsel_i     (ubias_vpulsel_io)
  );

  // ////////////////////////////////////////////////////////////////
  // Power switches
  wire pm_en_psub = sw_avdd_en_i;
  wire pm_en_avdd = sw_dvdd_en_i;
  wire pm_en_dvdd = sw_psub_en_i;

  power_switches_wrapper power_switches_wrapper_inst (
      .pm_en_psub_i(pm_en_psub),
      .pm_en_avdd_i(pm_en_avdd),
      .pm_en_dvdd_i(pm_en_dvdd)
  );

  // ////////////////////////////////////////////////////////////////
  // Periphery

  // check 'rsu/rtl/defines' for defines
  `PERIPHERY_MOD_NAME periphery_inst (
      .sbb_clk_p_i         (sbb_clk_p_i),
      .sbb_clk_n_i         (sbb_clk_n_i),
      .sbb_tx_data_p_o     (sbb_tx_data_p_o),
      .sbb_tx_data_n_o     (sbb_tx_data_n_o),
      .top1_bottom0_i      (top1_bottom0),
      .tile_addr_i         (tile_addr),
      .sbb_addr_i          (sbb_addr_i),
      .sc_rst_i            (sc_rst_i),
      .sc_sync_i           (sc_sync_i),
      .sc_wr_i             (sc_wr_i),
      .sc_rd_o             (sc_rd_o),
      .perip_frame_o       (perip_frame),
      .perip_pix_rst_o     (perip_pix_rst),
      .perip_clr_int_o     (perip_clr_int),
      .perip_clr_ro_o      (perip_clr_ro),
      .perip_hit_row_addr_i(perip_hit_row_addr),
      .perip_hit_valid_i   (perip_hit_valid),
      .perip_pulse_cmd_o   (perip_pulse_cmd),
      .perip_dpulse_sel_o  (perip_dpulse_sel),
      .perip_cfg_data_o    (perip_cfg_data),
      .perip_cfg_col_sel_o (perip_cfg_col_sel),
      .perip_cfg_pulse_en_o(perip_cfg_pulse_en),
      .perip_cfg_mask_o    (perip_cfg_mask),
      .perip_cfg_row_addr_o(perip_cfg_row_addr),
      .bgr_set_o           (ubias_bgr_set),
      .tune_curr_o         (ubias_tune_curr),
      .tune_volt_o         (ubias_tune_volt),
      .ndac_ibias_o        (ubias_ndac_ibias),
      .ndac_ireset_o       (ubias_ndac_ireset),
      .en_hr_ireset_o      (ubias_en_hr_ireset),
      .ndac_idb_o          (ubias_ndac_idb),
      .ndac_vs_o           (ubias_ndac_vs),
      .ndac_vcasb_o        (ubias_ndac_vcasb),
      .ndac_vpulseh_o      (ubias_ndac_vpulseh),
      .en_amp_pwr_boost_o  (ubias_en_amp_pwr_boost)
  );

endmodule
