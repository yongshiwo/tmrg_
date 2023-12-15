/* *****************************************************************************
 *  MOSAIX                                                                     *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                *
 *  www.cern.ch/mosaix                                                         *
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
 *  2023/11/07 Pedro Leitao    : Created                                       *
 *                                                                             *
 ******************************************************************************/

// check 'rsu/rtl/defines' for defines

// verilog_lint: waive-start module-filename

module `RSU_MOD_NAME
 (
    input wire [4:0] t_sbb_addr_p_i,  // static addr,     from the sbb on the left
    input wire [4:0] t_sbb_addr_n_i,  // static addr,     from the sbb on the left
    output wire [4:0] t_sbb_addr_p_o,  // static addr + 1, to the sbb on the right
    output wire [4:0] t_sbb_addr_n_o,  // static addr + 1, to the sbb on the right
    input wire t_sbb_clk_p_i,  // 160 MHz clock, from the sbb on the left
    input wire t_sbb_clk_n_i,  // 160 MHz clock, from the sbb on the left
    output wire t_sbb_clk_p_o,  // 160 MHz clock, to the sbb on the right
    output wire t_sbb_clk_n_o,  // 160 MHz clock, to the sbb on the right
    input wire t_sbb_rst_bar_p_i,  // quasi-static, reset bar, from the sbb on the left
    input wire t_sbb_rst_bar_n_i,  // quasi-static, reset bar, from the sbb on the left
    output wire t_sbb_rst_bar_p_o,  // quasi-static, reset bar, to the sbb on the right
    output wire t_sbb_rst_bar_n_o,  // quasi-static, reset bar, to the sbb on the right
    input wire t_sbb_sync_p_i,  // very slow clock (>1us), async, from the sbb on the left
    input wire t_sbb_sync_n_i,  // very slow clock (>1us), async, from the sbb on the left
    output wire t_sbb_sync_p_o,  // very slow clock (>1us), async, to the sbb on the right
    output wire t_sbb_sync_n_o,  // very slow clock (>1us), async, to the sbb on the right
    input wire t_sbb_scwr_p_i,  // slow control write, 2.5 Mbps, from the sbb on the left
    input wire t_sbb_scwr_n_i,  // slow control write, 2.5 Mbps, from the sbb on the left
    output wire t_sbb_scwr_p_o,  // slow control write, 2.5 Mbps, to the sbb on the right
    output wire t_sbb_scwr_n_o,  // slow control write, 2.5 Mbps, to the sbb on the right
    output wire t_sbb_scrd_p_o,  // slow control write, to the sbb on the left
    output wire t_sbb_scrd_n_o,  // slow control write, to the sbb on the left
    input wire t_sbb_scrd_p_i,  // slow control write, from the sbb on the right
    input wire t_sbb_scrd_n_i,  // slow control write, from the sbb on the right
    output wire [72-1:0] t_sbb_tx_data_p_o,  // 72x 160Mbps link, to the sbb on the left
    output wire [72-1:0] t_sbb_tx_data_n_o,  // 72x 160Mbps link, to the sbb on the left
    input wire [72-1:0] t_sbb_tx_data_p_i,  // 72x -3 160Mbps link, from the sbb on the right
    input wire [72-1:0] t_sbb_tx_data_n_i,  // 72x -3 160Mbps link, from the sbb on the right
    input wire  t_pm_sc_rst_i,                 // power management slow control
    output wire t_pm_sc_rst_o,                 // power management slow control
    input wire  t_pm_sc_clk_i,                 // power management slow control
    output wire t_pm_sc_clk_o,                 // power management slow control
    input wire  [1:0] t_pm_sc_ctr_i,           // power management slow control
    output wire [1:0] t_pm_sc_ctr_o,           // power management slow control
    input wire  t_pm_sc_data_from_lec_side_i,  // power management slow control
    output wire t_pm_sc_data_from_lec_side_o,  // power management slow control
    input wire  t_pm_sc_data_from_rec_side_i,  // power management slow control
    output wire t_pm_sc_data_from_rec_side_o,  // power management slow control
    inout wire t_ubias_mon_volt_mon_io, // global monitoring for ubias
    inout wire t_ubias_mon_curr_mon_io, // global monitoring for ubias

    input wire [4:0] b_sbb_addr_p_i,  // static addr,     from the sbb on the left
    input wire [4:0] b_sbb_addr_n_i,  // static addr,     from the sbb on the left
    output wire [4:0] b_sbb_addr_p_o,  // static addr + 1, to the sbb on the right
    output wire [4:0] b_sbb_addr_n_o,  // static addr + 1, to the sbb on the right
    input wire b_sbb_clk_p_i,  // 160 MHz clock, from the sbb on the left
    input wire b_sbb_clk_n_i,  // 160 MHz clock, from the sbb on the left
    output wire b_sbb_clk_p_o,  // 160 MHz clock, to the sbb on the right
    output wire b_sbb_clk_n_o,  // 160 MHz clock, to the sbb on the right
    input wire b_sbb_rst_bar_p_i,  // quasi-static, reset bar, from the sbb on the left
    input wire b_sbb_rst_bar_n_i,  // quasi-static, reset bar, from the sbb on the left
    output wire b_sbb_rst_bar_p_o,  // quasi-static, reset bar, to the sbb on the right
    output wire b_sbb_rst_bar_n_o,  // quasi-static, reset bar, to the sbb on the right
    input wire b_sbb_sync_p_i,  // very slow clock (>1us), async, from the sbb on the left
    input wire b_sbb_sync_n_i,  // very slow clock (>1us), async, from the sbb on the left
    output wire b_sbb_sync_p_o,  // very slow clock (>1us), async, to the sbb on the right
    output wire b_sbb_sync_n_o,  // very slow clock (>1us), async, to the sbb on the right
    input wire b_sbb_scwr_p_i,  // slow control write, 2.5 Mbps, from the sbb on the left
    input wire b_sbb_scwr_n_i,  // slow control write, 2.5 Mbps, from the sbb on the left
    output wire b_sbb_scwr_p_o,  // slow control write, 2.5 Mbps, to the sbb on the right
    output wire b_sbb_scwr_n_o,  // slow control write, 2.5 Mbps, to the sbb on the right
    output wire b_sbb_scrd_p_o,  // slow control write, to the sbb on the left
    output wire b_sbb_scrd_n_o,  // slow control write, to the sbb on the left
    input wire b_sbb_scrd_p_i,  // slow control write, from the sbb on the right
    input wire b_sbb_scrd_n_i,  // slow control write, from the sbb on the right
    output wire [72-1:0] b_sbb_tx_data_p_o,  // 72x 160Mbps link, to the sbb on the left
    output wire [72-1:0] b_sbb_tx_data_n_o,  // 72x 160Mbps link, to the sbb on the left
    input wire [72-1:0] b_sbb_tx_data_p_i,  // 72x -3 160Mbps link, from the sbb on the right
    input wire [72-1:0] b_sbb_tx_data_n_i,  // 72x -3 160Mbps link, from the sbb on the right
    input wire  b_pm_sc_rst_i,                 // power management slow control
    output wire b_pm_sc_rst_o,                 // power management slow control
    input wire  b_pm_sc_clk_i,                 // power management slow control
    output wire b_pm_sc_clk_o,                 // power management slow control
    input wire  [1:0] b_pm_sc_ctr_i,           // power management slow control
    output wire [1:0] b_pm_sc_ctr_o,           // power management slow control
    input wire  b_pm_sc_data_from_lec_side_i,  // power management slow control
    output wire b_pm_sc_data_from_lec_side_o,  // power management slow control
    input wire  b_pm_sc_data_from_rec_side_i,  // power management slow control
    output wire b_pm_sc_data_from_rec_side_o,  // power management slow control
    inout wire b_ubias_mon_volt_mon_io, // global monitoring for ubias
    inout wire b_ubias_mon_curr_mon_io // global monitoring for ubias
);

`ifndef RSU_CREATE_BLACKBOX

  // stitched backbone wiring
  localparam NrSbb=4;
  wire [NrSbb-1:0][4:0] sbb_addr_i_p;
  wire [NrSbb-1:0][4:0] sbb_addr_i_n;
  wire [NrSbb-1:0][4:0] sbb_addr_o_p;
  wire [NrSbb-1:0][4:0] sbb_addr_o_n;
  wire [NrSbb-1:0][4:0][2:0] sbb_addr_local_p;
  wire [NrSbb-1:0][4:0][2:0] sbb_addr_local_n;
  wire [NrSbb-1:0] sbb_clk_i_p;
  wire [NrSbb-1:0] sbb_clk_i_n;
  wire [NrSbb-1:0] sbb_clk_o_p;
  wire [NrSbb-1:0] sbb_clk_o_n;
  wire [NrSbb-1:0][2:0] sbb_clk_local_p;
  wire [NrSbb-1:0][2:0] sbb_clk_local_n;
  wire [NrSbb-1:0] sbb_rst_bar_i_p;
  wire [NrSbb-1:0] sbb_rst_bar_i_n;
  wire [NrSbb-1:0] sbb_rst_bar_o_p;
  wire [NrSbb-1:0] sbb_rst_bar_o_n;
  wire [NrSbb-1:0][2:0] sbb_rst_bar_local_p;
  wire [NrSbb-1:0][2:0] sbb_rst_bar_local_n;
  wire [NrSbb-1:0] sbb_sync_i_p;
  wire [NrSbb-1:0] sbb_sync_i_n;
  wire [NrSbb-1:0] sbb_sync_o_p;
  wire [NrSbb-1:0] sbb_sync_o_n;
  wire [NrSbb-1:0][2:0] sbb_sync_local_p;
  wire [NrSbb-1:0][2:0] sbb_sync_local_n;
  wire [NrSbb-1:0] sbb_scwr_i_p;
  wire [NrSbb-1:0] sbb_scwr_i_n;
  wire [NrSbb-1:0] sbb_scwr_o_p;
  wire [NrSbb-1:0] sbb_scwr_o_n;
  wire [NrSbb-1:0][2:0] sbb_scwr_local_p;
  wire [NrSbb-1:0][2:0] sbb_scwr_local_n;
  wire [NrSbb-1:0] sbb_scrd_o_p;
  wire [NrSbb-1:0] sbb_scrd_o_n;
  wire [NrSbb-1:0] sbb_scrd_i_p;
  wire [NrSbb-1:0] sbb_scrd_i_n;
  wire [NrSbb-1:0][2:0] sbb_scrd_local_p;
  wire [NrSbb-1:0][2:0] sbb_scrd_local_n;
  wire [NrSbb-1:0][71:0] sbb_tx_data_o_p;
  wire [NrSbb-1:0][71:0] sbb_tx_data_o_n;
  wire [NrSbb-1:0][71:0] sbb_tx_data_i_p;
  wire [NrSbb-1:0][71:0] sbb_tx_data_i_n;
  wire [NrSbb-1:0][2:0] sbb_tx_data_local_p;
  wire [NrSbb-1:0][2:0] sbb_tx_data_local_n;
  wire [NrSbb-1:0][7:0] sbb_cfg;

  // sensor tile wiring
  localparam NrTiles=12;
  wire [NrTiles-1:0][4:0] tile_addr_p;
  wire [NrTiles-1:0][4:0] tile_addr_n;
  wire [NrTiles-1:0] tile_clk_p;
  wire [NrTiles-1:0] tile_clk_n;
  wire [NrTiles-1:0] tile_rst_bar_p;
  wire [NrTiles-1:0] tile_rst_bar_n;
  wire [NrTiles-1:0] tile_sync_p;
  wire [NrTiles-1:0] tile_sync_n;
  wire [NrTiles-1:0] tile_scwr_p;
  wire [NrTiles-1:0] tile_scwr_n;
  wire [NrTiles-1:0] tile_scrd_p;
  wire [NrTiles-1:0] tile_scrd_n;
  wire [NrTiles-1:0] tile_tx_data_p;
  wire [NrTiles-1:0] tile_tx_data_n;
  wire [NrTiles-1:0][2:0] tile_pm_en_switch;
  wire [NrTiles-1:0] tile_ubias_mon_tile_sel;
  wire [NrTiles-1:0][4:0] tile_ubias_mon_curr_sel;
  wire [NrTiles-1:0][8:0] tile_ubias_mon_volt_sel;
  wire [NrTiles-1:0] tile_ubias_mon_volt_mon_io;
  wire [NrTiles-1:0] tile_ubias_mon_curr_mon_io;

  // pm sc wiring
  localparam NrPmSc=12;
  wire [NrPmSc-1:0]              pm_sc_rst_i;
  wire [NrPmSc-1:0]              pm_sc_rst_o;
  wire [NrPmSc-1:0]              pm_sc_clk_i;
  wire [NrPmSc-1:0]              pm_sc_clk_o;
  wire [NrPmSc-1:0]     [1:0]    pm_sc_ctr_i;
  wire [NrPmSc-1:0]     [1:0]    pm_sc_ctr_o;
  wire [NrPmSc-1:0]              pm_sc_data_from_lec_side_i;
  wire [NrPmSc-1:0]              pm_sc_data_from_lec_side_o;
  wire [NrPmSc-1:0]              pm_sc_data_from_rec_side_i;
  wire [NrPmSc-1:0]              pm_sc_data_from_rec_side_o;
  wire [NrPmSc-1:0] [(8+9+5+1+3)-1:0]  pm_sc_mem; //3:switches;1:mon_sel;5:mon_curr_sel;9:mon_curr_sel;8:sbb_cfg

  // stitched backbone wrapper module definition
  `define SBB_BUFFER_WRAPPER(index) \
    sbb_buffer_wrapper sbb_buffer_wrapper_inst_``index (\
        .sbb_addr_p_i(sbb_addr_i_p[index]),\
        .sbb_addr_n_i(sbb_addr_i_n[index]),\
        .sbb_addr_p_o(sbb_addr_o_p[index]),\
        .sbb_addr_n_o(sbb_addr_o_n[index]),\
        .sbb_addr_local_p_o(sbb_addr_local_p[index]),\
        .sbb_addr_local_n_o(sbb_addr_local_n[index]),\
        .sbb_clk_p_i(sbb_clk_i_p[index]),\
        .sbb_clk_n_i(sbb_clk_i_n[index]),\
        .sbb_clk_p_o(sbb_clk_o_p[index]),\
        .sbb_clk_n_o(sbb_clk_o_n[index]),\
        .sbb_clk_local_p_o(sbb_clk_local_p[index]),\
        .sbb_clk_local_n_o(sbb_clk_local_n[index]),\
        .sbb_rst_bar_p_i(sbb_rst_bar_i_p[index]),\
        .sbb_rst_bar_n_i(sbb_rst_bar_i_n[index]),\
        .sbb_rst_bar_p_o(sbb_rst_bar_o_p[index]),\
        .sbb_rst_bar_n_o(sbb_rst_bar_o_n[index]),\
        .sbb_rst_bar_local_p_o(sbb_rst_bar_local_p[index]),\
        .sbb_rst_bar_local_n_o(sbb_rst_bar_local_n[index]),\
        .sbb_sync_p_i(sbb_sync_i_p[index]),\
        .sbb_sync_n_i(sbb_sync_i_n[index]),\
        .sbb_sync_p_o(sbb_sync_o_p[index]),\
        .sbb_sync_n_o(sbb_sync_o_n[index]),\
        .sbb_sync_local_p_o(sbb_sync_local_p[index]),\
        .sbb_sync_local_n_o(sbb_sync_local_n[index]),\
        .sbb_scwr_p_i(sbb_scwr_i_p[index]),\
        .sbb_scwr_n_i(sbb_scwr_i_n[index]),\
        .sbb_scwr_p_o(sbb_scwr_o_p[index]),\
        .sbb_scwr_n_o(sbb_scwr_o_n[index]),\
        .sbb_scwr_local_p_o(sbb_scwr_local_p[index]),\
        .sbb_scwr_local_n_o(sbb_scwr_local_n[index]),\
        .sbb_scrd_p_o(sbb_scrd_o_p[index]),\
        .sbb_scrd_n_o(sbb_scrd_o_n[index]),\
        .sbb_scrd_p_i(sbb_scrd_i_p[index]),\
        .sbb_scrd_n_i(sbb_scrd_i_n[index]),\
        .sbb_scrd_local_p_i(sbb_scrd_local_p[index]),\
        .sbb_scrd_local_n_i(sbb_scrd_local_n[index]),\
        .sbb_tx_data_p_o(sbb_tx_data_o_p[index]),\
        .sbb_tx_data_n_o(sbb_tx_data_o_n[index]),\
        .sbb_tx_data_p_i(sbb_tx_data_i_p[index]),\
        .sbb_tx_data_n_i(sbb_tx_data_i_n[index]),\
        .sbb_tx_data_local_p_i(sbb_tx_data_local_p[index]),\
        .sbb_tx_data_local_n_i(sbb_tx_data_local_n[index]),\
        .cfg_i(sbb_cfg[index])\
    );

  // sensor tile module definition
  `define SENSOR_TILE(index, nr_cols, nr_rows, fifo_depth) \
    sensor_tile #(\
      .Top1Bottom0(index < 6),\
      .SensorTileIndex(index),\
      .NumberOfCols(nr_cols),\
      .NumberOfRows(nr_rows),\
      .FifoDepth(fifo_depth)\
    ) sensor_tile_inst_``index (\
      .sbb_addr_p_i(tile_addr_p[index]),\
      .sbb_addr_n_i(tile_addr_n[index]),\
      .sbb_clk_p_i(tile_clk_p[index]),\
      .sbb_clk_n_i(tile_clk_n[index]),\
      .sbb_rst_bar_p_i(tile_rst_bar_p[index]),\
      .sbb_rst_bar_n_i(tile_rst_bar_n[index]),\
      .sbb_sync_p_i(tile_sync_p[index]),\
      .sbb_sync_n_i(tile_sync_n[index]),\
      .sbb_scwr_p_i(tile_scwr_p[index]),\
      .sbb_scwr_n_i(tile_scwr_n[index]),\
      .sbb_scrd_p_o(tile_scrd_p[index]),\
      .sbb_scrd_n_o(tile_scrd_n[index]),\
      .sbb_tx_data_p_o(tile_tx_data_p[index]),\
      .sbb_tx_data_n_o(tile_tx_data_n[index]),\
      .pm_en_switch_i(tile_pm_en_switch[index]),\
      .ubias_mon_tile_sel_i(tile_ubias_mon_tile_sel[index]),\
      .ubias_mon_curr_sel_i(tile_ubias_mon_curr_sel[index]),\
      .ubias_mon_volt_sel_i(tile_ubias_mon_volt_sel[index]),\
      .ubias_mon_volt_mon_io(tile_ubias_mon_volt_mon_io[index]),\
      .ubias_mon_curr_mon_io(tile_ubias_mon_curr_mon_io[index])\
    );

  // power management secondary controller
  `define PM_SC(index, mem_width) \
    pm_sc #(\
      .MemWidth(mem_width)\
    ) pm_sc_inst_``index (\
      .rst_i                (pm_sc_rst_i[index]),\
      .rst_o                (pm_sc_rst_o[index]),\
      .clk_i                (pm_sc_clk_i[index]),\
      .clk_o                (pm_sc_clk_o[index]),\
      .ctr_i                (pm_sc_ctr_i[index]),\
      .ctr_o                (pm_sc_ctr_o[index]),\
      .data_from_lec_side_i (pm_sc_data_from_lec_side_i[index]),\
      .data_from_lec_side_o (pm_sc_data_from_lec_side_o[index]),\
      .data_from_rec_side_i (pm_sc_data_from_rec_side_i[index]),\
      .data_from_rec_side_o (pm_sc_data_from_rec_side_o[index]),\
      .mem_o                (pm_sc_mem[index][mem_width-1:0])\
    );

  `SENSOR_TILE(0, 156, 427, 160)
  `SENSOR_TILE(1, 156, 427, 160)
  `SENSOR_TILE(2, 156, 427, 160)
  `SENSOR_TILE(3, 156, 427, 160)
  `SENSOR_TILE(4, 156, 427, 160)
  `SENSOR_TILE(5, 156, 427, 160)
  `SENSOR_TILE(6, 156, 423, 160)
  `SENSOR_TILE(7, 156, 427, 160)
  `SENSOR_TILE(8, 156, 427, 160)
  `SENSOR_TILE(9, 156, 427, 160)
  `SENSOR_TILE(10, 156, 427, 160)
  `SENSOR_TILE(11, 156, 427, 160)

  `SBB_BUFFER_WRAPPER(0)
  `SBB_BUFFER_WRAPPER(1)
  `SBB_BUFFER_WRAPPER(2)
  `SBB_BUFFER_WRAPPER(3)

  `PM_SC( 0, (8+9+5+1+3)) // also drives sbb config
  `PM_SC( 1, (9+5+1+3))
  `PM_SC( 2, (9+5+1+3))
  `PM_SC( 3, (8+9+5+1+3)) // also drives sbb config
  `PM_SC( 4, (9+5+1+3))
  `PM_SC( 5, (9+5+1+3))
  `PM_SC( 6, (8+9+5+1+3)) // also drives sbb config
  `PM_SC( 7, (9+5+1+3))
  `PM_SC( 8, (9+5+1+3))
  `PM_SC( 9, (8+9+5+1+3)) // also drives sbb config
  `PM_SC(10, (9+5+1+3))
  `PM_SC(11, (9+5+1+3))


  // aux pads ; only power pads
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_psubdomain_inst_0();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_psubdomain_inst_1();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_psubdomain_inst_3();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_psubdomain_inst_4();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_psubdomain_inst_5();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_psubdomain_inst_6();

  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_ganadomain_inst_0();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_ganadomain_inst_1();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_ganadomain_inst_3();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_ganadomain_inst_4();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_ganadomain_inst_5();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_ganadomain_inst_6();

  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_gdigdomain_inst_0();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_gdigdomain_inst_1();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_gdigdomain_inst_3();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_gdigdomain_inst_4();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_gdigdomain_inst_5();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_gdigdomain_inst_6();

  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_gsrvdomain_inst_0();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_gsrvdomain_inst_1();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_gsrvdomain_inst_3();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_gsrvdomain_inst_4();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_gsrvdomain_inst_5();
  sensor_tile_aux_pads_gsrvdomain sensor_tile_aux_pads_gsrvdomain_inst_6();

  // wire assignments - sbb 0, inputs
  assign sbb_addr_i_p[0]        = t_sbb_addr_p_i;       // comes from block input
  assign sbb_addr_i_n[0]        = t_sbb_addr_n_i;       // comes from block input
  assign sbb_clk_i_p[0]         = t_sbb_clk_p_i;        // comes from block input
  assign sbb_clk_i_n[0]         = t_sbb_clk_n_i;        // comes from block input
  assign sbb_rst_bar_i_p[0]     = t_sbb_rst_bar_p_i;    // comes from block input
  assign sbb_rst_bar_i_n[0]     = t_sbb_rst_bar_n_i;    // comes from block input
  assign sbb_sync_i_p[0]        = t_sbb_sync_p_i;       // comes from block input
  assign sbb_sync_i_n[0]        = t_sbb_sync_n_i;       // comes from block input
  assign sbb_scwr_i_p[0]        = t_sbb_scwr_p_i;       // comes from block input
  assign sbb_scwr_i_n[0]        = t_sbb_scwr_n_i;       // comes from block input
  assign sbb_scrd_i_p[0]        = sbb_scrd_o_p[1];      // comes from sbb1
  assign sbb_scrd_i_n[0]        = sbb_scrd_o_n[1];      // comes from sbb1
  assign sbb_scrd_local_p[0]    = tile_scrd_p[2:0];     // comes from tiles 2-0
  assign sbb_scrd_local_n[0]    = tile_scrd_n[2:0];     // comes from tiles 2-0
  assign sbb_tx_data_i_p[0]     = sbb_tx_data_o_p[1];   // comes from sbb1
  assign sbb_tx_data_i_n[0]     = sbb_tx_data_o_n[1];   // comes from sbb1
  assign sbb_tx_data_local_p[0] = tile_tx_data_p[2:0];  // comes from tiles 2-0
  assign sbb_tx_data_local_n[0] = tile_tx_data_n[2:0];  // comes from tiles 2-0
  assign sbb_cfg[0]             = pm_sc_mem[0][25:18];   // comes from pm-sc_2

  // wire assignments - sbb 1, inputs
  assign sbb_addr_i_p[1]        = sbb_addr_o_p[0];      // comes from sbb0
  assign sbb_addr_i_n[1]        = sbb_addr_o_n[0];      // comes from sbb0
  assign sbb_clk_i_p[1]         = sbb_clk_o_p[0];       // comes from sbb0
  assign sbb_clk_i_n[1]         = sbb_clk_o_n[0];       // comes from sbb0
  assign sbb_rst_bar_i_p[1]     = sbb_rst_bar_o_p[0];   // comes from sbb0
  assign sbb_rst_bar_i_n[1]     = sbb_rst_bar_o_n[0];   // comes from sbb0
  assign sbb_sync_i_p[1]        = sbb_sync_o_p[0];      // comes from sbb0
  assign sbb_sync_i_n[1]        = sbb_sync_o_n[0];      // comes from sbb0
  assign sbb_scwr_i_p[1]        = sbb_scwr_o_p[0];      // comes from sbb0
  assign sbb_scwr_i_n[1]        = sbb_scwr_o_n[0];      // comes from sbb0
  assign sbb_scrd_i_p[1]        = t_sbb_scrd_p_i;       // comes from input
  assign sbb_scrd_i_n[1]        = t_sbb_scrd_n_i;       // comes from input
  assign sbb_scrd_local_p[1]    = tile_scrd_p[5:3];     // comes from tiles 5-3
  assign sbb_scrd_local_n[1]    = tile_scrd_n[5:3];     // comes from tiles 5-3
  assign sbb_tx_data_i_p[1]     = t_sbb_tx_data_p_i;    // comes from block input
  assign sbb_tx_data_i_n[1]     = t_sbb_tx_data_n_i;    // comes from block input
  assign sbb_tx_data_local_p[1] = tile_tx_data_p[5:3];  // comes from tiles 5-3
  assign sbb_tx_data_local_n[1] = tile_tx_data_n[5:3];  // comes from tiles 5-3
  assign sbb_cfg[1]             = pm_sc_mem[3][25:18];   // comes from pm-sc_5

  // wire assignments - sbb 2, inputs
  assign sbb_addr_i_p[2]        = b_sbb_addr_p_i;       // comes from block input
  assign sbb_addr_i_n[2]        = b_sbb_addr_n_i;       // comes from block input
  assign sbb_clk_i_p[2]         = b_sbb_clk_p_i;        // comes from block input
  assign sbb_clk_i_n[2]         = b_sbb_clk_n_i;        // comes from block input
  assign sbb_rst_bar_i_p[2]     = b_sbb_rst_bar_p_i;    // comes from block input
  assign sbb_rst_bar_i_n[2]     = b_sbb_rst_bar_n_i;    // comes from block input
  assign sbb_sync_i_p[2]        = b_sbb_sync_p_i;       // comes from block input
  assign sbb_sync_i_n[2]        = b_sbb_sync_n_i;       // comes from block input
  assign sbb_scwr_i_p[2]        = b_sbb_scwr_p_i;       // comes from block input
  assign sbb_scwr_i_n[2]        = b_sbb_scwr_n_i;       // comes from block input
  assign sbb_scrd_i_p[2]        = sbb_scrd_o_p[3];      // comes from sbb3
  assign sbb_scrd_i_n[2]        = sbb_scrd_o_n[3];      // comes from sbb3
  assign sbb_scrd_local_p[2]    = tile_scrd_p[8:6];     // comes from tiles 6-8
  assign sbb_scrd_local_n[2]    = tile_scrd_n[8:6];     // comes from tiles 6-8
  assign sbb_tx_data_i_p[2]     = sbb_tx_data_o_p[3];   // comes from sbb3
  assign sbb_tx_data_i_n[2]     = sbb_tx_data_o_n[3];   // comes from sbb3
  assign sbb_tx_data_local_p[2] = tile_tx_data_p[8:6];  // comes from tiles 6-8
  assign sbb_tx_data_local_n[2] = tile_tx_data_n[8:6];  // comes from tiles 6-8
  assign sbb_cfg[2]             = pm_sc_mem[6][25:18];   // comes from pm-sc_8

  // wire assignments - sbb 3, inputs
  assign sbb_addr_i_p[3]        = sbb_addr_o_p[2];      // comes from sbb2
  assign sbb_addr_i_n[3]        = sbb_addr_o_n[2];      // comes from sbb2
  assign sbb_clk_i_p[3]         = sbb_clk_o_p[2];       // comes from sbb2
  assign sbb_clk_i_n[3]         = sbb_clk_o_n[2];       // comes from sbb2
  assign sbb_rst_bar_i_p[3]     = sbb_rst_bar_o_p[2];   // comes from sbb2
  assign sbb_rst_bar_i_n[3]     = sbb_rst_bar_o_n[2];   // comes from sbb2
  assign sbb_sync_i_p[3]        = sbb_sync_o_p[2];      // comes from sbb2
  assign sbb_sync_i_n[3]        = sbb_sync_o_n[2];      // comes from sbb2
  assign sbb_scwr_i_p[3]        = sbb_scwr_o_p[2];      // comes from sbb2
  assign sbb_scwr_i_n[3]        = sbb_scwr_o_n[2];      // comes from sbb2
  assign sbb_scrd_i_p[3]        = b_sbb_scrd_p_i;       // comes from input
  assign sbb_scrd_i_n[3]        = b_sbb_scrd_n_i;       // comes from input
  assign sbb_scrd_local_p[3]    = tile_scrd_p[11:9];    // comes from tiles 11-9
  assign sbb_scrd_local_n[3]    = tile_scrd_n[11:9];    // comes from tiles 11-8
  assign sbb_tx_data_i_p[3]     = b_sbb_tx_data_p_i;    // comes from block input
  assign sbb_tx_data_i_n[3]     = b_sbb_tx_data_n_i;    // comes from block input
  assign sbb_tx_data_local_p[3] = tile_tx_data_p[11:9]; // comes from tiles 11-9
  assign sbb_tx_data_local_n[3] = tile_tx_data_n[11:9]; // comes from tiles 11-9
  assign sbb_cfg[3]             = pm_sc_mem[9][25:18];   // comes from pm-sc_11

  // wire assignments - tile 12-0, inputs

  // tile 0
  assign tile_addr_p[ 2: 0] = sbb_addr_local_p[0];
  assign tile_addr_n[ 2: 0] = sbb_addr_local_n[0];
  assign tile_addr_p[ 5: 3] = sbb_addr_local_p[1];
  assign tile_addr_n[ 5: 3] = sbb_addr_local_n[1];
  assign tile_addr_p[ 8: 6] = sbb_addr_local_p[2];
  assign tile_addr_n[ 8: 6] = sbb_addr_local_n[2];
  assign tile_addr_p[11: 9] = sbb_addr_local_p[3];
  assign tile_addr_n[11: 9] = sbb_addr_local_n[3];

  assign tile_clk_p[ 2: 0] = sbb_clk_local_p[0];
  assign tile_clk_n[ 2: 0] = sbb_clk_local_n[0];
  assign tile_clk_p[ 5: 3] = sbb_clk_local_p[1];
  assign tile_clk_n[ 5: 3] = sbb_clk_local_n[1];
  assign tile_clk_p[ 8: 6] = sbb_clk_local_p[2];
  assign tile_clk_n[ 8: 6] = sbb_clk_local_n[2];
  assign tile_clk_p[11: 9] = sbb_clk_local_p[3];
  assign tile_clk_n[11: 9] = sbb_clk_local_n[3];

  assign tile_rst_bar_p[ 2: 0] = sbb_rst_bar_local_p[0];
  assign tile_rst_bar_n[ 2: 0] = sbb_rst_bar_local_n[0];
  assign tile_rst_bar_p[ 5: 3] = sbb_rst_bar_local_p[1];
  assign tile_rst_bar_n[ 5: 3] = sbb_rst_bar_local_n[1];
  assign tile_rst_bar_p[ 8: 6] = sbb_rst_bar_local_p[2];
  assign tile_rst_bar_n[ 8: 6] = sbb_rst_bar_local_n[2];
  assign tile_rst_bar_p[11: 9] = sbb_rst_bar_local_p[3];
  assign tile_rst_bar_n[11: 9] = sbb_rst_bar_local_n[3];

  assign tile_sync_p[ 2: 0] = sbb_sync_local_p[0];
  assign tile_sync_n[ 2: 0] = sbb_sync_local_n[0];
  assign tile_sync_p[ 5: 3] = sbb_sync_local_p[1];
  assign tile_sync_n[ 5: 3] = sbb_sync_local_n[1];
  assign tile_sync_p[ 8: 6] = sbb_sync_local_p[2];
  assign tile_sync_n[ 8: 6] = sbb_sync_local_n[2];
  assign tile_sync_p[11: 9] = sbb_sync_local_p[3];
  assign tile_sync_n[11: 9] = sbb_sync_local_n[3];

  assign tile_scwr_p[ 2: 0] = sbb_scwr_local_p[0];
  assign tile_scwr_n[ 2: 0] = sbb_scwr_local_n[0];
  assign tile_scwr_p[ 5: 3] = sbb_scwr_local_p[1];
  assign tile_scwr_n[ 5: 3] = sbb_scwr_local_n[1];
  assign tile_scwr_p[ 8: 6] = sbb_scwr_local_p[2];
  assign tile_scwr_n[ 8: 6] = sbb_scwr_local_n[2];
  assign tile_scwr_p[11: 9] = sbb_scwr_local_p[3];
  assign tile_scwr_n[11: 9] = sbb_scwr_local_n[3];

  assign tile_pm_en_switch[ 0]     = pm_sc_mem[ 0][2:0];
  assign tile_pm_en_switch[ 1]     = pm_sc_mem[ 1][2:0];
  assign tile_pm_en_switch[ 2]     = pm_sc_mem[ 2][2:0];
  assign tile_pm_en_switch[ 3]     = pm_sc_mem[ 3][2:0];
  assign tile_pm_en_switch[ 4]     = pm_sc_mem[ 4][2:0];
  assign tile_pm_en_switch[ 5]     = pm_sc_mem[ 5][2:0];
  assign tile_pm_en_switch[ 6]     = pm_sc_mem[ 6][2:0];
  assign tile_pm_en_switch[ 7]     = pm_sc_mem[ 7][2:0];
  assign tile_pm_en_switch[ 8]     = pm_sc_mem[ 8][2:0];
  assign tile_pm_en_switch[ 9]     = pm_sc_mem[ 9][2:0];
  assign tile_pm_en_switch[10]     = pm_sc_mem[10][2:0];
  assign tile_pm_en_switch[11]     = pm_sc_mem[11][2:0];

  assign tile_ubias_mon_tile_sel[ 0]     = pm_sc_mem[ 0][3];
  assign tile_ubias_mon_tile_sel[ 1]     = pm_sc_mem[ 1][3];
  assign tile_ubias_mon_tile_sel[ 2]     = pm_sc_mem[ 2][3];
  assign tile_ubias_mon_tile_sel[ 3]     = pm_sc_mem[ 3][3];
  assign tile_ubias_mon_tile_sel[ 4]     = pm_sc_mem[ 4][3];
  assign tile_ubias_mon_tile_sel[ 5]     = pm_sc_mem[ 5][3];
  assign tile_ubias_mon_tile_sel[ 6]     = pm_sc_mem[ 6][3];
  assign tile_ubias_mon_tile_sel[ 7]     = pm_sc_mem[ 7][3];
  assign tile_ubias_mon_tile_sel[ 8]     = pm_sc_mem[ 8][3];
  assign tile_ubias_mon_tile_sel[ 9]     = pm_sc_mem[ 9][3];
  assign tile_ubias_mon_tile_sel[10]     = pm_sc_mem[10][3];
  assign tile_ubias_mon_tile_sel[11]     = pm_sc_mem[11][3];

  assign tile_ubias_mon_curr_sel[ 0]     = pm_sc_mem[ 0][8:4];
  assign tile_ubias_mon_curr_sel[ 1]     = pm_sc_mem[ 1][8:4];
  assign tile_ubias_mon_curr_sel[ 2]     = pm_sc_mem[ 2][8:4];
  assign tile_ubias_mon_curr_sel[ 3]     = pm_sc_mem[ 3][8:4];
  assign tile_ubias_mon_curr_sel[ 4]     = pm_sc_mem[ 4][8:4];
  assign tile_ubias_mon_curr_sel[ 5]     = pm_sc_mem[ 5][8:4];
  assign tile_ubias_mon_curr_sel[ 6]     = pm_sc_mem[ 6][8:4];
  assign tile_ubias_mon_curr_sel[ 7]     = pm_sc_mem[ 7][8:4];
  assign tile_ubias_mon_curr_sel[ 8]     = pm_sc_mem[ 8][8:4];
  assign tile_ubias_mon_curr_sel[ 9]     = pm_sc_mem[ 9][8:4];
  assign tile_ubias_mon_curr_sel[10]     = pm_sc_mem[10][8:4];
  assign tile_ubias_mon_curr_sel[11]     = pm_sc_mem[11][8:4];

  assign tile_ubias_mon_volt_sel[ 0]     = pm_sc_mem[ 0][17:9];
  assign tile_ubias_mon_volt_sel[ 1]     = pm_sc_mem[ 1][17:9];
  assign tile_ubias_mon_volt_sel[ 2]     = pm_sc_mem[ 2][17:9];
  assign tile_ubias_mon_volt_sel[ 3]     = pm_sc_mem[ 3][17:9];
  assign tile_ubias_mon_volt_sel[ 4]     = pm_sc_mem[ 4][17:9];
  assign tile_ubias_mon_volt_sel[ 5]     = pm_sc_mem[ 5][17:9];
  assign tile_ubias_mon_volt_sel[ 6]     = pm_sc_mem[ 6][17:9];
  assign tile_ubias_mon_volt_sel[ 7]     = pm_sc_mem[ 7][17:9];
  assign tile_ubias_mon_volt_sel[ 8]     = pm_sc_mem[ 8][17:9];
  assign tile_ubias_mon_volt_sel[ 9]     = pm_sc_mem[ 9][17:9];
  assign tile_ubias_mon_volt_sel[10]     = pm_sc_mem[10][17:9];
  assign tile_ubias_mon_volt_sel[11]     = pm_sc_mem[11][17:9];

  // wire assignments, pm-sc, inputs
  assign pm_sc_rst_i[0]                 = t_pm_sc_rst_i;
  assign pm_sc_clk_i[0]                 = t_pm_sc_clk_i;
  assign pm_sc_ctr_i[0]                 = t_pm_sc_ctr_i;
  assign pm_sc_data_from_lec_side_i[0]  = t_pm_sc_data_from_lec_side_i;
  assign pm_sc_data_from_rec_side_i[0]  = pm_sc_data_from_rec_side_o[1];

  assign pm_sc_rst_i[1]                 = pm_sc_rst_o[0];
  assign pm_sc_clk_i[1]                 = pm_sc_clk_o[0];
  assign pm_sc_ctr_i[1]                 = pm_sc_ctr_o[0];
  assign pm_sc_data_from_lec_side_i[1]  = pm_sc_data_from_lec_side_o[0];
  assign pm_sc_data_from_rec_side_i[1]  = pm_sc_data_from_rec_side_o[2];

  assign pm_sc_rst_i[2]                 = pm_sc_rst_o[1];
  assign pm_sc_clk_i[2]                 = pm_sc_clk_o[1];
  assign pm_sc_ctr_i[2]                 = pm_sc_ctr_o[1];
  assign pm_sc_data_from_lec_side_i[2]  = pm_sc_data_from_lec_side_o[1];
  assign pm_sc_data_from_rec_side_i[2]  = pm_sc_data_from_rec_side_o[3];

  assign pm_sc_rst_i[3]                 = pm_sc_rst_o[2];
  assign pm_sc_clk_i[3]                 = pm_sc_clk_o[2];
  assign pm_sc_ctr_i[3]                 = pm_sc_ctr_o[2];
  assign pm_sc_data_from_lec_side_i[3]  = pm_sc_data_from_lec_side_o[2];
  assign pm_sc_data_from_rec_side_i[3]  = pm_sc_data_from_rec_side_o[4];

  assign pm_sc_rst_i[4]                 = pm_sc_rst_o[3];
  assign pm_sc_clk_i[4]                 = pm_sc_clk_o[3];
  assign pm_sc_ctr_i[4]                 = pm_sc_ctr_o[3];
  assign pm_sc_data_from_lec_side_i[4]  = pm_sc_data_from_lec_side_o[3];
  assign pm_sc_data_from_rec_side_i[4]  = pm_sc_data_from_rec_side_o[5];

  assign pm_sc_rst_i[5]                 = pm_sc_rst_o[4];
  assign pm_sc_clk_i[5]                 = pm_sc_clk_o[4];
  assign pm_sc_ctr_i[5]                 = pm_sc_ctr_o[4];
  assign pm_sc_data_from_lec_side_i[5]  = pm_sc_data_from_lec_side_o[4];
  assign pm_sc_data_from_rec_side_i[5]  = t_pm_sc_data_from_rec_side_i;

  assign pm_sc_rst_i[6]                 = b_pm_sc_rst_i;
  assign pm_sc_clk_i[6]                 = b_pm_sc_clk_i;
  assign pm_sc_ctr_i[6]                 = b_pm_sc_ctr_i;
  assign pm_sc_data_from_lec_side_i[6]  = b_pm_sc_data_from_lec_side_i;
  assign pm_sc_data_from_rec_side_i[6]  = pm_sc_data_from_rec_side_o[7];

  assign pm_sc_rst_i[7]                 = pm_sc_rst_o[6];
  assign pm_sc_clk_i[7]                 = pm_sc_clk_o[6];
  assign pm_sc_ctr_i[7]                 = pm_sc_ctr_o[6];
  assign pm_sc_data_from_lec_side_i[7]  = pm_sc_data_from_lec_side_o[6];
  assign pm_sc_data_from_rec_side_i[7]  = pm_sc_data_from_rec_side_o[8];

  assign pm_sc_rst_i[8]                 = pm_sc_rst_o[7];
  assign pm_sc_clk_i[8]                 = pm_sc_clk_o[7];
  assign pm_sc_ctr_i[8]                 = pm_sc_ctr_o[7];
  assign pm_sc_data_from_lec_side_i[8]  = pm_sc_data_from_lec_side_o[7];
  assign pm_sc_data_from_rec_side_i[8]  = pm_sc_data_from_rec_side_o[9];

  assign pm_sc_rst_i[9]                 = pm_sc_rst_o[8];
  assign pm_sc_clk_i[9]                 = pm_sc_clk_o[8];
  assign pm_sc_ctr_i[9]                 = pm_sc_ctr_o[8];
  assign pm_sc_data_from_lec_side_i[9]  = pm_sc_data_from_lec_side_o[8];
  assign pm_sc_data_from_rec_side_i[9]  = pm_sc_data_from_rec_side_o[10];

  assign pm_sc_rst_i[10]                = pm_sc_rst_o[9];
  assign pm_sc_clk_i[10]                = pm_sc_clk_o[9];
  assign pm_sc_ctr_i[10]                = pm_sc_ctr_o[9];
  assign pm_sc_data_from_lec_side_i[10] = pm_sc_data_from_lec_side_o[9];
  assign pm_sc_data_from_rec_side_i[10] = pm_sc_data_from_rec_side_o[11];

  assign pm_sc_rst_i[11]                = pm_sc_rst_o[10];
  assign pm_sc_clk_i[11]                = pm_sc_clk_o[10];
  assign pm_sc_ctr_i[11]                = pm_sc_ctr_o[10];
  assign pm_sc_data_from_lec_side_i[11] = pm_sc_data_from_lec_side_o[10];
  assign pm_sc_data_from_rec_side_i[11] = b_pm_sc_data_from_rec_side_i;

  // wire assignments, rsu outputs

  assign t_sbb_addr_p_o     = sbb_addr_o_p[1];  // from sbb 1
  assign t_sbb_addr_n_o     = sbb_addr_o_p[1];  // from sbb 1
  assign t_sbb_clk_p_o      = sbb_clk_o_p[1];  // from sbb 1
  assign t_sbb_clk_n_o      = sbb_clk_o_n[1];  // from sbb 1
  assign t_sbb_rst_bar_p_o  = sbb_rst_bar_o_p[1];  // from sbb 1
  assign t_sbb_rst_bar_n_o  = sbb_rst_bar_o_n[1];  // from sbb 1
  assign t_sbb_sync_p_o     = sbb_sync_o_p[1];  // from sbb 1
  assign t_sbb_sync_n_o     = sbb_sync_o_n[1];  // from sbb 1
  assign t_sbb_scwr_p_o     = sbb_scwr_o_p[1];  // from sbb 1
  assign t_sbb_scwr_n_o     = sbb_scwr_o_n[1];  // from sbb 1
  assign t_sbb_scrd_p_o     = sbb_scrd_o_p[0];  // from sbb 0
  assign t_sbb_scrd_n_o     = sbb_scrd_o_n[0];  // from sbb 0
  assign t_sbb_tx_data_p_o  = sbb_tx_data_o_p[0];  // from sbb 0
  assign t_sbb_tx_data_n_o  = sbb_tx_data_o_n[0];  // from sbb 0
  assign t_pm_sc_rst_o  = pm_sc_rst_o[5];
  assign t_pm_sc_clk_o  = pm_sc_clk_o[5];
  assign t_pm_sc_ctr_o  = pm_sc_ctr_o[5];
  assign t_pm_sc_data_from_lec_side_o = pm_sc_data_from_lec_side_o[0];
  assign t_pm_sc_data_from_rec_side_o = pm_sc_data_from_rec_side_o[5];


  assign b_sbb_addr_p_o     = sbb_addr_o_p[3];  // from sbb 3
  assign b_sbb_addr_n_o     = sbb_addr_o_p[3];  // from sbb 3
  assign b_sbb_clk_p_o      = sbb_clk_o_p[3];  // from sbb 3
  assign b_sbb_clk_n_o      = sbb_clk_o_n[3];  // from sbb 3
  assign b_sbb_rst_bar_p_o  = sbb_rst_bar_o_p[3];  // from sbb 3
  assign b_sbb_rst_bar_n_o  = sbb_rst_bar_o_n[3];  // from sbb 3
  assign b_sbb_sync_p_o     = sbb_sync_o_p[3];  // from sbb 3
  assign b_sbb_sync_n_o     = sbb_sync_o_n[3];  // from sbb 3
  assign b_sbb_scwr_p_o     = sbb_scwr_o_p[3];  // from sbb 3
  assign b_sbb_scwr_n_o     = sbb_scwr_o_n[3];  // from sbb 3
  assign b_sbb_scrd_p_o     = sbb_scrd_o_p[2];  // from sbb 2
  assign b_sbb_scrd_n_o     = sbb_scrd_o_n[2];  // from sbb 2
  assign b_sbb_tx_data_p_o  = sbb_tx_data_o_p[2];  // from sbb 2
  assign b_sbb_tx_data_n_o  = sbb_tx_data_o_n[2];  // from sbb 2
  assign b_pm_sc_rst_o  = pm_sc_rst_o[11];
  assign b_pm_sc_clk_o  = pm_sc_clk_o[11];
  assign b_pm_sc_ctr_o  = pm_sc_ctr_o[11];
  assign b_pm_sc_data_from_lec_side_o = pm_sc_data_from_lec_side_o[6];
  assign b_pm_sc_data_from_rec_side_o = pm_sc_data_from_rec_side_o[11];

`endif

endmodule
