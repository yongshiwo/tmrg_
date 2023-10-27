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
**  2023/10/09 Piotr Dorosz    : Created                                       *
**                                                                             *
********************************************************************************/
`timescale 1ps / 1ps

module hi_speed_channel (
    // control signals
    input clk_40fsm_i,
    input clk_40_i,
    input clk_80_i,
    input clk_160_i,
    input clk_320_i,

    output gwt_dll_locked_o,
    output gwt_enabled_o,

    // resets
    input rst_gwt_analog_i,
    input rst_gwt_digital_i,
    input rst_gwt_fifo_i,

    // data flow
    input [95:0] data_aligned_i,
    output data_o,
    output data_bar_o,

    // slow control
    input sc_clk_i,
    input sc_rst_i,
    input sc_wr_i,
    output sc_rd_o,
    input [8:0] sc_addr_i
);

  wire [31:0] data_fec_320;


  // ////////////////////////////////////////////////////////////////
  // sc_endpoint - carbon copy from mosaix_rtl/slow_control/rtl/gen/sc_hsch_endpoint_inst.svh
  `include "sc_hsch_endpoint_inst.svh"

  assign sc_hsch_address = sc_addr_i;
  assign sc_hsch_bcast_address = sc_addr_i;
  assign sc_hsch_bcast_enable = 1'b1;
  assign sc_hsch_clk = sc_clk_i;
  assign sc_hsch_rst = sc_rst_i;
  assign sc_hsch_wr = sc_wr_i;
  assign sc_rd_o = sc_hsch_rd;

  assign gwt_dll_locked_o = cfg_ro_gwt_psi_status__lock;
  assign gwt_enabled_o = cfg_rw_gwt_psi_cfg__enable;

  lpgbtlink_tx lpgbtlink_tx (
      .clk_40M_i(clk_40fsm_i),
      .clk_40M_ser_i(clk_40_i),
      .clk_80M_ser_i(clk_80_i),
      .clk_160M_ser_i(clk_160_i),
      .clk_320M_ser_i(clk_320_i),
      .uplink_data_0_i(data_aligned_i[15:0]),
      .uplink_data_1_i(data_aligned_i[31:16]),
      .uplink_data_2_i(data_aligned_i[47:32]),
      .uplink_data_3_i(data_aligned_i[63:48]),
      .uplink_data_4_i(data_aligned_i[79:64]),
      .uplink_data_5_i(data_aligned_i[95:80]),
      .uplink_scrambler_bypass_i(cfg_rw_uplink_cfg__scrambler_bypass),
      .uplink_scrambler_reset_i(cfg_rw_uplink_cfg__scrambler_rst),
      .uplink_fec_bypass_i(cfg_rw_uplink_cfg__fec_bypass),
      .uplink_interleaver_bypass_i(cfg_rw_uplink_cfg__interleaver_bypass),
      .uplink_test_pattern_i(cfg_rw_uplink_cfg__test_pattern),
      .uplink_constant_test_pattern_i({
        cfg_rw_uplink_ctp_high_cfg__constant_test_pattern,
        cfg_rw_uplink_ctp_low_cfg__constant_test_pattern
      }),
      .uplink_tx_data_32b320M_o(data_fec_320)
  );

  gwt_psi_wrapper gwt_psi_wrapper (
      .clk_gwt_psi_ref_40M_i(clk_40_i),  // 40M reference for GWT serializer
      .clk_fifo_wr_320M_i(clk_320_i),  // fifo write clk at 320M
      .data_32b_320M_i(data_fec_320),
      .reset_digital_i(rst_gwt_digital_i),
      .reset_fifo_i(rst_gwt_fifo_i),
      .reset_analog_core_i(rst_gwt_analog_i),
      .gwt_psi_enable(cfg_rw_gwt_psi_cfg__enable),
      .dll_lock_threshold_i(cfg_rw_gwt_psi_cfg__dll_lock_threshold),
      .dll_confirm_count_select_i(cfg_rw_gwt_psi_cfg__dll_confirm_count_select),
      .dll_lock_o(cfg_ro_gwt_psi_status__lock),
      .startup_enable_i(cfg_rw_gwt_psi_cfg__startup_enable),
      .data_out_o(data_o),
      .data_out_bar_o(data_bar_o)
  );
endmodule
