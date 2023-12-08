/*******************************************************************************
**  MOSAIX                                                                     *
**  Copyright (C) 2023 MOSAIX design team, CERN                                *
**  www.cern.ch/mosaix                                                         *
**                                                                             *
**  This IP block is free for HEP experiments and other scientific research    *
**  purposes. Commercial exploitation of a chip containing the IP is not       *
**  permitted.  You can not redistribute the IP without written permission     *
**  from the authors. Any modifications of the IP hnicated back *
ors. The use of the IP should be acknowledged in publications,  *
**  public presentations, user manual, and other documents.                    *
**                                                                             *
**  This IP is distributed in the hope that it will be useful, but WITHOUT ANY *
**  WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS  *
**  FOR A PARTICULAR PURPOSE.                                                  *
**                                                                             *
**                                                                             *
**  History:                                                                   *
**  2023/10/09 Piotr Dorosz    : Created                                       *
**  2023/11/09 Piotr Dorosz    : Added updated version of GWT-PSI wrapper      *
**                                                                             *
********************************************************************************/
`timescale 1ps / 1ps

module high_speed_channel (
    // control signals
    input clk_40fsm_i,
    input clk_40_i,
    input clk_80_i,
    input clk_160_i,
    input clk_320_i,

    output gwt_psi_ready_o,
    output gwt_psi_enabled_o,

    // resets
    input n_rst_gwt_psi_i,

    // data flow
    input [191:0] data_aligned_i,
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
  reg n_rst_gwt_psi_logic;
  reg n_rst_gwt_psi_ref;
  reg n_rst_gwt_psi_dll;
  reg n_rst_gwt_psi_bgr;
  wire n_rst_gwt_psi_from_sc;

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

  // ////////////////////////////////////////////////////////////////
  // Control logic for GWT-PSI
  // Resets need to be deasserted in a specific order
  assign gwt_psi_ready_o = cfg_ro_gwt_psi_status__lock_dll && cfg_ro_gwt_psi_status__lock_pll;
  assign gwt_psi_enabled_o = cfg_rw_gwt_psi_cfg_part1__en;

  assign n_rst_gwt_psi_from_sc = cfg_rw_gwt_psi_cfg_part1__rst || cfg_rw_gwt_psi_cfg_part1__rst_pll_ref || cfg_rw_gwt_psi_cfg_part1__rst_dll || cfg_rw_gwt_psi_cfg_part1__rst_bgr;

  parameter SEND_BGR_PULSE = 3'b000;
  parameter START_PLL = 3'b001;
  parameter WAIT_FOR_PLL = 3'b010;
  parameter WAIT_FOR_DLL = 3'b011;
  parameter READY = 3'b100;
  reg [2:0] state;

  reg [7:0] fsm_cnt_rst_bgr;
  reg [7:0] fsm_cnt_rst_start_pll;
  reg [7:0] fsm_cnt_rst_wait_pll;
  reg [7:0] fsm_cnt_rst_wait_dll;

  // Power-up state machine
  always @(posedge clk_40fsm_i) begin
    if (!n_rst_gwt_psi_i || !n_rst_gwt_psi_from_sc) begin
      state <= #1 SEND_BGR_PULSE;
      n_rst_gwt_psi_logic <= #1 1'b0;
      n_rst_gwt_psi_ref <= #1 1'b0;
      n_rst_gwt_psi_dll <= #1 1'b0;
      n_rst_gwt_psi_bgr <= #1 1'b0;
      fsm_cnt_rst_bgr <= #1 0;
      fsm_cnt_rst_start_pll <= #1 0;
      fsm_cnt_rst_wait_pll <= #1 0;
      fsm_cnt_rst_wait_dll <= #1 0;
    end else begin
      n_rst_gwt_psi_logic <= #1 1'b0;
      n_rst_gwt_psi_ref <= #1 1'b0;
      n_rst_gwt_psi_dll <= #1 1'b0;
      n_rst_gwt_psi_bgr <= #1 1'b0;
      fsm_cnt_rst_bgr <= #1 0;
      fsm_cnt_rst_start_pll <= #1 0;
      case (state)
        SEND_BGR_PULSE: begin
          n_rst_gwt_psi_logic <= #1 1'b0;
          n_rst_gwt_psi_ref   <= #1 1'b0;
          n_rst_gwt_psi_dll   <= #1 1'b0;
          n_rst_gwt_psi_bgr   <= #1 1'b1;
          if (fsm_cnt_rst_bgr < cfg_rw_gwt_psi_fsm_part1__cnt_rst_bgr_cfg) begin
            fsm_cnt_rst_bgr <= #1 fsm_cnt_rst_bgr + 1'b1;
            state <= #1 SEND_BGR_PULSE;
          end else state <= #1 START_PLL;
        end
        START_PLL: begin
          n_rst_gwt_psi_logic <= #1 1'b0;
          n_rst_gwt_psi_ref   <= #1 1'b0;
          n_rst_gwt_psi_dll   <= #1 1'b0;
          n_rst_gwt_psi_bgr   <= #1 1'b0;
          if (fsm_cnt_rst_start_pll < cfg_rw_gwt_psi_fsm_part1__cnt_rst_start_pll_cfg) begin
            fsm_cnt_rst_start_pll <= #1 fsm_cnt_rst_start_pll + 1'b1;
            state <= #1 START_PLL;
          end else state <= #1 WAIT_FOR_PLL;
        end
        WAIT_FOR_PLL: begin
          n_rst_gwt_psi_logic <= #1 1'b0;
          n_rst_gwt_psi_ref   <= #1 1'b1;
          n_rst_gwt_psi_dll   <= #1 1'b0;
          n_rst_gwt_psi_bgr   <= #1 1'b0;
          if (fsm_cnt_rst_wait_pll < cfg_rw_gwt_psi_fsm_part2__cnt_rst_wait_pll_cfg) begin
            fsm_cnt_rst_wait_pll <= #1 fsm_cnt_rst_wait_pll + 1'b1;
            state <= #1 WAIT_FOR_PLL;
          end else if (cfg_ro_gwt_psi_status__lock_pll) begin
            state <= #1 WAIT_FOR_DLL;
            fsm_cnt_rst_wait_pll <= #1 0;
          end else state <= #1 WAIT_FOR_PLL;
        end
        WAIT_FOR_DLL: begin
          n_rst_gwt_psi_logic <= #1 1'b0;
          n_rst_gwt_psi_ref   <= #1 1'b1;
          n_rst_gwt_psi_dll   <= #1 1'b1;
          n_rst_gwt_psi_bgr   <= #1 1'b0;
          if (fsm_cnt_rst_wait_dll < cfg_rw_gwt_psi_fsm_part2__cnt_rst_wait_dll_cfg) begin
            fsm_cnt_rst_wait_dll <= #1 fsm_cnt_rst_wait_dll + 1'b1;
            state <= #1 WAIT_FOR_DLL;
          end else if (cfg_ro_gwt_psi_status__lock_dll) begin
            state <= #1 READY;
            fsm_cnt_rst_wait_dll <= #1 0;
          end else state <= #1 WAIT_FOR_DLL;
        end
        READY: begin
          n_rst_gwt_psi_logic <= #1 1'b1;
          n_rst_gwt_psi_ref <= #1 1'b1;
          n_rst_gwt_psi_dll <= #1 1'b1;
          n_rst_gwt_psi_bgr <= #1 1'b0;
          state <= #1 READY;
        end
        default: begin
          state <= #1 SEND_BGR_PULSE;
          n_rst_gwt_psi_logic <= #1 1'b0;
          n_rst_gwt_psi_ref <= #1 1'b0;
          n_rst_gwt_psi_dll <= #1 1'b0;
          n_rst_gwt_psi_bgr <= #1 1'b0;
          fsm_cnt_rst_bgr <= #1 0;
          fsm_cnt_rst_start_pll <= #1 0;
          fsm_cnt_rst_wait_pll <= #1 0;
          fsm_cnt_rst_wait_dll <= #1 0;
        end
      endcase
    end
  end


  lpgbtlink_tx lpgbtlink_tx (
      .clk_40M_i(clk_40fsm_i),
      .clk_40M_ser_i(clk_40_i),
      .clk_80M_ser_i(clk_80_i),
      .clk_160M_ser_i(clk_160_i),
      .clk_320M_ser_i(clk_320_i),
      .uplink_data_0_i({16'd0, data_aligned_i[15:0]}),
      .uplink_data_1_i({16'd0, data_aligned_i[31:16]}),
      .uplink_data_2_i({16'd0, data_aligned_i[47:32]}),
      .uplink_data_3_i({16'd0, data_aligned_i[63:48]}),
      .uplink_data_4_i({16'd0, data_aligned_i[79:64]}),
      .uplink_data_5_i({16'd0, data_aligned_i[95:80]}),
      .uplink_scrambler_bypass_i(cfg_rw_uplink_cfg__scrambler_bypass),
      .uplink_scrambler_reset_i(cfg_rw_uplink_cfg__scrambler_rst),
      .uplink_fec_bypass_i(cfg_rw_uplink_cfg__fec_bypass),
      .uplink_interleaver_bypass_i(cfg_rw_uplink_cfg__interleaver_bypass),
      .uplink_tx_data_rate_i(cfg_rw_uplink_cfg__data_rate),
      .uplink_test_pattern_i(cfg_rw_uplink_cfg__test_pattern),
      .uplink_constant_test_pattern_i({
        cfg_rw_uplink_ctp_high_cfg__constant_test_pattern,
        cfg_rw_uplink_ctp_low_cfg__constant_test_pattern
      }),
      .uplink_enable_i(cfg_rw_uplink_cfg__enable),
      .uplink_tx_data_32b320M_o(data_fec_320)
  );

  gwt_psi_wrapper gwt_psi_wrapper (
      .clk_i(clk_320_i),
      .rst_i(n_rst_gwt_psi_logic),
      .en_i(cfg_rw_gwt_psi_cfg_part1__en),
      .data_32b_320M_i(data_fec_320),
      .cfg_su_dll_i(cfg_rw_gwt_psi_cfg_part1__cfg_dll_su),
      .en_su_dll_i(cfg_rw_gwt_psi_cfg_part1__en_dll_su),
      .clk_ref_i(clk_40_i),
      .rst_ref_i(n_rst_gwt_psi_ref),
      .cfg_pll_i({cfg_rw_gwt_psi_cfg_part1__cfg_pll_hi, cfg_rw_gwt_psi_cfg_part2__cfg_pll_lo}),
      .rst_dll_i(n_rst_gwt_psi_dll),
      .cfg_dll_i(cfg_rw_gwt_psi_cfg_part1__cfg_dll),
      .sdata_o(data_o),
      .sdata_n_o(data_bar_o),
      .lock_pll_o(cfg_ro_gwt_psi_status__lock_pll),
      .lock_dll_o(cfg_ro_gwt_psi_status__lock_dll),
      .monitor_o(cfg_ro_gwt_psi_status__monitor),
      .rst_bgr_i(n_rst_gwt_psi_bgr),
      .cfg_ldo_i(cfg_rw_gwt_psi_cfg_part1__cfg_ldo),
      .cfg_bgr_i(cfg_rw_gwt_psi_cfg_part3__cfg_bgr)
  );


endmodule
