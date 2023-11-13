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


`ifdef RSUFP
  `define RSU_MOD_NAME rsufp
  `define RSU_CREATE_BLACKBOX
`elsif RSU
  `define RSU_MOD_NAME rsu
`else
`endif

// verilog_lint: waive-start module-filename

module `RSU_MOD_NAME
 (
    input wire [3:0] t_sbb_addr_p_i,  // static addr,     from the sbb on the left
    input wire [3:0] t_sbb_addr_n_i,  // static addr,     from the sbb on the left
    output wire [3:0] t_sbb_addr_p_o,  // static addr + 1, to the sbb on the right
    output wire [3:0] t_sbb_addr_n_o,  // static addr + 1, to the sbb on the right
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
    input wire t_sbb_scclk_p_i,  // 2.5 MHz slow control clk, from the sbb on the left
    input wire t_sbb_scclk_n_i,  // 2.5 MHz slow control clk, from the sbb on the left
    output wire t_sbb_scclk_p_o,  // 2.5 MHz slow control clk, to the sbb on the right
    output wire t_sbb_scclk_n_o,  // 2.5 MHz slow control clk, to the sbb on the right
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
    input wire t_sbb_pm_sc_rst_i,  // power management slow control
    output wire t_sbb_pm_sc_rst_o,  // power management slow control
    input wire t_sbb_pm_sc_clk_i,  // power management slow control
    output wire t_sbb_pm_sc_clk_o,  // power management slow control
    input wire t_sbb_pm_sc_wdata_i,  // power management slow control
    output wire t_sbb_pm_sc_wdata_o,  // power management slow control
    input wire t_sbb_pm_sc_shift_i,  // power management slow control
    output wire t_sbb_pm_sc_shift_o,  // power management slow control
    input wire t_sbb_pm_sc_load_i, // power management slow control
    output wire t_sbb_pm_sc_load_o, // power management slow control
    input wire t_sbb_pm_sc_rdata_o,  // power management slow control
    output wire t_sbb_pm_sc_rdata_i,  // power management slow control

    input wire [3:0] b_sbb_addr_p_i,  // static addr,     from the sbb on the left
    input wire [3:0] b_sbb_addr_n_i,  // static addr,     from the sbb on the left
    output wire [3:0] b_sbb_addr_p_o,  // static addr + 1, to the sbb on the right
    output wire [3:0] b_sbb_addr_n_o,  // static addr + 1, to the sbb on the right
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
    input wire b_sbb_scclk_p_i,  // 2.5 MHz slow control clk, from the sbb on the left
    input wire b_sbb_scclk_n_i,  // 2.5 MHz slow control clk, from the sbb on the left
    output wire b_sbb_scclk_p_o,  // 2.5 MHz slow control clk, to the sbb on the right
    output wire b_sbb_scclk_n_o,  // 2.5 MHz slow control clk, to the sbb on the right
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
    input wire b_sbb_pm_sc_rst_i,  // power management slow control
    output wire b_sbb_pm_sc_rst_o,  // power management slow control
    input wire b_sbb_pm_sc_clk_i,  // power management slow control
    output wire b_sbb_pm_sc_clk_o,  // power management slow control
    input wire b_sbb_pm_sc_wdata_i,  // power management slow control
    output wire b_sbb_pm_sc_wdata_o,  // power management slow control
    input wire b_sbb_pm_sc_shift_i,  // power management slow control
    output wire b_sbb_pm_sc_shift_o,  // power management slow control
    input wire b_sbb_pm_sc_load_i, // power management slow control
    output wire b_sbb_pm_sc_load_o, // power management slow control
    input wire b_sbb_pm_sc_rdata_o,  // power management slow control
    output wire b_sbb_pm_sc_rdata_i  // power management slow control
);

`ifndef RSU_CREATE_BLACKBOX

  // stitched backbone wiring
  wire [3:0] sbb_addr_i_p[4];
  wire [3:0] sbb_addr_i_n[4];
  wire [3:0] sbb_addr_o_p[4];
  wire [3:0] sbb_addr_o_n[4];
  wire [3:0] sbb_addr_local_p[4];
  wire [3:0] sbb_addr_local_n[4];
  wire sbb_clk_i_p[4];
  wire sbb_clk_i_n[4];
  wire sbb_clk_o_p[4];
  wire sbb_clk_o_n[4];
  wire [2:0] sbb_clk_local_p[4];
  wire [2:0] sbb_clk_local_n[4];
  wire sbb_rst_bar_i_p[4];
  wire sbb_rst_bar_i_n[4];
  wire sbb_rst_bar_o_p[4];
  wire sbb_rst_bar_o_n[4];
  wire [2:0] sbb_rst_bar_local_p[4];
  wire [2:0] sbb_rst_bar_local_n[4];
  wire sbb_sync_i_p[4];
  wire sbb_sync_i_n[4];
  wire sbb_sync_o_p[4];
  wire sbb_sync_o_n[4];
  wire [2:0] sbb_sync_local_p[4];
  wire [2:0] sbb_sync_local_n[4];
  wire sbb_scclk_i_p[4];
  wire sbb_scclk_i_n[4];
  wire sbb_scclk_o_p[4];
  wire sbb_scclk_o_n[4];
  wire [2:0] sbb_scclk_local_p[4];
  wire [2:0] sbb_scclk_local_n[4];
  wire sbb_scwr_i_p[4];
  wire sbb_scwr_i_n[4];
  wire sbb_scwr_o_p[4];
  wire sbb_scwr_o_n[4];
  wire [2:0] sbb_scwr_local_p[4];
  wire [2:0] sbb_scwr_local_n[4];
  wire sbb_scrd_o_p[4];
  wire sbb_scrd_o_n[4];
  wire sbb_scrd_i_p[4];
  wire sbb_scrd_i_n[4];
  wire [2:0] sbb_scrd_local_p[4];
  wire [2:0] sbb_scrd_local_n[4];
  wire [71:0] sbb_tx_data_o_p[4];
  wire [71:0] sbb_tx_data_o_n[4];
  wire [71:0] sbb_tx_data_i_p[4];
  wire [71:0] sbb_tx_data_i_n[4];
  wire [2:0] sbb_tx_data_local_p[4];
  wire [2:0] sbb_tx_data_local_n[4];
  wire [7:0] sbb_cfg[4];

  // power management wiring
  wire pm_sc_rst_i[12];
  wire pm_sc_rst_o[12];
  wire pm_sc_clk_i[12];
  wire pm_sc_clk_o[12];
  wire pm_sc_wdata_i[12];
  wire pm_sc_wdata_o[12];
  wire pm_sc_shift_i[12];
  wire pm_sc_shift_o[12];
  wire pm_sc_load_i[12];
  wire pm_sc_load_o[12];
  wire pm_sc_rdata_o[12];
  wire pm_sc_rdata_i[12];
  wire [(3+8)-1:0] pm_sc_mem[12];

  // sensor tile wiring
  wire [3:0] tile_addr_p[12];
  wire [3:0] tile_addr_n[12];
  wire tile_clk_p[12];
  wire tile_clk_n[12];
  wire tile_rst_bar_p[12];
  wire tile_rst_bar_n[12];
  wire tile_sync_p[12];
  wire tile_sync_n[12];
  wire tile_scclk_p[12];
  wire tile_scclk_n[12];
  wire tile_scwr_p[12];
  wire tile_scwr_n[12];
  wire tile_scrd_p[12];
  wire tile_scrd_n[12];
  wire tile_tx_data_p[12];
  wire tile_tx_data_n[12];
  wire tile_pm_en_psub[12];
  wire tile_pm_en_avdd[12];
  wire tile_pm_en_dvdd[12];

  // stitched backbone wrapper module definition
  `define SBB_BUFFER_WRAPPER(index) \
    sbb_buffer_wrapper #(\
        .Top1Bottom0(index == 0 | index == 1)\
    ) sbb_buffer_wrapper_inst_``index (\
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
        .sbb_scclk_p_i(sbb_scclk_i_p[index]),\
        .sbb_scclk_n_i(sbb_scclk_i_n[index]),\
        .sbb_scclk_p_o(sbb_scclk_o_p[index]),\
        .sbb_scclk_n_o(sbb_scclk_o_n[index]),\
        .sbb_scclk_local_p_o(sbb_scclk_local_p[index]),\
        .sbb_scclk_local_n_o(sbb_scclk_local_n[index]),\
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
        .sbb_tx_data_local_n_i(sbb_tx_data_local_n[index])\
        .cfg_i(sbb_cfg[index])
    );

  // sensor tile module definition
  `define SENSOR_TILE(index, nr_cols, nr_rows, fifo_depth) \
    sensor_tile #(\
      .SensorTileIndex(index),\
      .Top1Bottom0(index < 6),\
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
      .sbb_scclk_p_i(tile_scclk_p[index]),\
      .sbb_scclk_n_i(tile_scclk_n[index]),\
      .sbb_scwr_p_i(tile_scwr_p[index]),\
      .sbb_scwr_n_i(tile_scwr_n[index]),\
      .sbb_scrd_p_o(tile_scrd_p[index]),\
      .sbb_scrd_n_o(tile_scrd_n[index]),\
      .sbb_tx_data_p_o(tile_tx_data_p[index]),\
      .sbb_tx_data_n_o(tile_tx_data_n[index]),\
      .pm_en_psub_i(tile_pm_en_psub[index]),\
      .pm_en_avdd_i(tile_pm_en_avdd[index]),\
      .pm_en_dvdd_i(tile_pm_en_dvdd[index])\
    );

  // power management secondary controller
  `define PM_SC(index, mem_width) \
    pm_sc #(\
      .MemWidth(mem_width)\
    ) pm_sc_inst_``index (\
      .rst_i(pm_sc_rst_i[index]),\
      .rst_o(pm_sc_rst_o[index]),\
      .clk_i(pm_sc_clk_i[index]),\
      .clk_o(pm_sc_clk_o[index]),\
      .wdata_i(pm_sc_wdata_i[index]),\
      .wdata_o(pm_sc_wdata_o[index]),\
      .shift_i(pm_sc_shift_i[index]),\
      .shift_o(pm_sc_shift_o[index]),\
      .load_i(pm_sc_load_i[index]),\
      .load_o(pm_sc_load_o[index]),\
      .rdata_o(pm_sc_rdata_i[index]),\
      .rdata_i(pm_sc_rdata_o[index]),\
      .mem_o(pm_sc_mem[index])
    );

  `SENSOR_TILE(0, 64, 512, 100)
  `SENSOR_TILE(1, 64, 512, 100)
  `SENSOR_TILE(2, 64, 512, 100)
  `SENSOR_TILE(3, 64, 512, 100)
  `SENSOR_TILE(4, 64, 512, 100)
  `SENSOR_TILE(5, 64, 512, 100)
  `SENSOR_TILE(6, 64, 512, 100)
  `SENSOR_TILE(7, 64, 512, 100)
  `SENSOR_TILE(8, 64, 512, 100)
  `SENSOR_TILE(9, 64, 512, 100)
  `SENSOR_TILE(10, 64, 512, 100)
  `SENSOR_TILE(11, 64, 512, 100)

  `SBB_BUFFER_WRAPPER(0)
  `SBB_BUFFER_WRAPPER(1)
  `SBB_BUFFER_WRAPPER(2)
  `SBB_BUFFER_WRAPPER(3)

  `PM_SC( 0, 3)
  `PM_SC( 1, 3)
  `PM_SC( 2, 3+8) // also drives sbb config
  `PM_SC( 3, 3)
  `PM_SC( 4, 3)
  `PM_SC( 5, 3+8) // also drives sbb config

  `PM_SC( 6, 3)
  `PM_SC( 7, 3)
  `PM_SC( 8, 3+8) // also drives sbb config
  `PM_SC( 9, 3)
  `PM_SC(10, 3)
  `PM_SC(11, 3+8) // also drives sbb config

  // wire assignments - sbb 0, inputs
  assign sbb_addr_i_p[4:0] = t_sbb_addr_p_i;  // comes from block input
  assign sbb_addr_i_n[4:0] = t_sbb_addr_n_i;  // comes from block input
  assign sbb_clk_i_p[0] = t_sbb_clk_p_i;  // comes from block input
  assign sbb_clk_i_n[0] = t_sbb_clk_n_i;  // comes from block input
  assign sbb_rst_bar_i_p[0] = t_sbb_rst_bar_p_i;  // comes from block input
  assign sbb_rst_bar_i_n[0] = t_sbb_rst_bar_n_i;  // comes from block input
  assign sbb_sync_i_p[0] = t_sbb_sync_p_i;  // comes from block input
  assign sbb_sync_i_n[0] = t_sbb_sync_n_i;  // comes from block input
  assign sbb_scclk_i_p[0] = t_sbb_scclk_p_i;  // comes from block input
  assign sbb_scclk_i_n[0] = t_sbb_scclk_n_i;  // comes from block input
  assign sbb_scwr_i_p[0] = t_sbb_scwr_p_i;  // comes from block input
  assign sbb_scwr_i_n[0] = t_sbb_scwr_n_i;  // comes from block input
  assign sbb_scrd_i_p[0] = sbb_scrd_o_p[1];  // comes from sbb1
  assign sbb_scrd_i_n[0] = sbb_scrd_o_n[1];  // comes from sbb1
  assign sbb_scrd_local_p[2:0] = scrd_local_p[2:0];  // comes from tiles 2-0
  assign sbb_scrd_local_n[2:0] = scrd_local_n[2:0];  // comes from tiles 2-0
  assign sbb_tx_data_i_p[72*0+71:72*0] = sbb_tx_data_o_p[72*1+71:72*1];  // comes from sbb1
  assign sbb_tx_data_i_n[72*0+71:72*0] = sbb_tx_data_o_n[72*1+71:72*1];  // comes from sbb1
  assign sbb_tx_data_local_p[2:0] = tx_data_local_p[2:0];  // comes from tiles 2-0
  assign sbb_tx_data_local_n[2:0] = tx_data_local_n[2:0];  // comes from tiles 2-0
  assign sbb_pmclk_i_p[0] = t_sbb_pmclk_p_i;  // comes from block input
  assign sbb_pmclk_i_n[0] = t_sbb_pmclk_n_i;  // comes from block input
  assign sbb_pmrstb_i_p[0] = t_sbb_pmrstb_p_i;  // comes from block input
  assign sbb_pmrstb_i_n[0] = t_sbb_pmrstb_n_i;  // comes from block input
  assign sbb_pmwr_i_p[0] = t_sbb_pmwr_p_i;  // comes from block input
  assign sbb_pmwr_i_n[0] = t_sbb_pmwr_n_i;  // comes from block input
  assign sbb_pmrd_i_p[0] = sbb_pmrd_o_p[1];  // comes from sbb1
  assign sbb_pmrd_i_n[0] = sbb_pmrd_o_n[1];  // comes from sbb1

  // wire assignments - sbb 1, inputs
  assign sbb_addr_i_p[9:5] = sbb_addr_o_p[4:0];  // comes from sbb0
  assign sbb_addr_i_n[9:5] = sbb_addr_o_n[4:0];  // comes from sbb0
  assign sbb_clk_i_p[1] = sbb_clk_o_p[0];  // comes from sbb0
  assign sbb_clk_i_n[1] = sbb_clk_o_n[0];  // comes from sbb0
  assign sbb_rst_bar_i_p[1] = sbb_rst_bar_o_p[0];  // comes from sbb0
  assign sbb_rst_bar_i_n[1] = sbb_rst_bar_o_n[0];  // comes from sbb0
  assign sbb_sync_i_p[1] = sbb_sync_o_p[0];  // comes from sbb0
  assign sbb_sync_i_n[1] = sbb_sync_o_n[0];  // comes from sbb0
  assign sbb_scclk_i_p[1] = sbb_scclk_o_p[0];  // comes from sbb0
  assign sbb_scclk_i_n[1] = sbb_scclk_o_n[0];  // comes from sbb0
  assign sbb_scwr_i_p[1] = sbb_scwr_o_p[0];  // comes from sbb0
  assign sbb_scwr_i_n[1] = sbb_scwr_o_n[0];  // comes from sbb0
  assign sbb_scrd_i_p[1] = t_sbb_scrd_p_i;  // comes from input
  assign sbb_scrd_i_n[1] = t_sbb_scrd_n_i;  // comes from input
  assign sbb_scrd_local_p[5:3] = scrd_local_p[5:3];  // comes from tiles 5-3
  assign sbb_scrd_local_n[5:3] = scrd_local_n[5:3];  // comes from tiles 5-3
  assign sbb_tx_data_i_p[72*1+71:72*1] = t_sbb_tx_data_p_i;  // comes from block input
  assign sbb_tx_data_i_n[72*1+71:72*1] = t_sbb_tx_data_n_i;  // comes from block input
  assign sbb_tx_data_local_p[5:3] = tx_data_local_p[5:3];  // comes from tiles 5-3
  assign sbb_tx_data_local_n[5:3] = tx_data_local_n[5:3];  // comes from tiles 5-3
  assign sbb_pmclk_i_p[1] = sbb_pmclk_o_p[0];  // comes from sbb0
  assign sbb_pmclk_i_n[1] = sbb_pmclk_o_n[0];  // comes from sbb0
  assign sbb_pmrstb_i_p[1] = sbb_pmrstb_o_p[0];  // comes from sbb0
  assign sbb_pmrstb_i_n[1] = sbb_pmrstb_o_n[0];  // comes from sbb0
  assign sbb_pmwr_i_p[1] = sbb_pmwr_o_p[0];  // comes from sbb0
  assign sbb_pmwr_i_n[1] = sbb_pmwr_o_n[0];  // comes from sbb0
  assign sbb_pmrd_i_p[0] = t_sbb_pmrd_p_i;  // comes from block input
  assign sbb_pmrd_i_n[0] = t_sbb_pmrd_n_i;  // comes from block input

  // wire assignments - sbb 2, inputs
  assign sbb_addr_i_p[14:10] = b_sbb_addr_p_i;  // comes from block input
  assign sbb_addr_i_n[14:10] = b_sbb_addr_n_i;  // comes from block input
  assign sbb_clk_i_p[2] = b_sbb_clk_p_i;  // comes from block input
  assign sbb_clk_i_n[2] = b_sbb_clk_n_i;  // comes from block input
  assign sbb_rst_bar_i_p[2] = b_sbb_rst_bar_p_i;  // comes from block input
  assign sbb_rst_bar_i_n[2] = b_sbb_rst_bar_n_i;  // comes from block input
  assign sbb_sync_i_p[2] = b_sbb_sync_p_i;  // comes from block input
  assign sbb_sync_i_n[2] = b_sbb_sync_n_i;  // comes from block input
  assign sbb_scclk_i_p[2] = b_sbb_scclk_p_i;  // comes from block input
  assign sbb_scclk_i_n[2] = b_sbb_scclk_n_i;  // comes from block input
  assign sbb_scwr_i_p[2] = b_sbb_scwr_p_i;  // comes from block input
  assign sbb_scwr_i_n[2] = b_sbb_scwr_n_i;  // comes from block input
  assign sbb_scrd_i_p[2] = sbb_scrd_o_p[3];  // comes from sbb3
  assign sbb_scrd_i_n[2] = sbb_scrd_o_n[3];  // comes from sbb3
  assign sbb_scrd_local_p[8:6] = scrd_local_p[8:6];  // comes from tiles 8-6
  assign sbb_scrd_local_n[8:6] = scrd_local_n[8:6];  // comes from tiles 8-6
  assign sbb_tx_data_i_p[72*2+71:72*2] = sbb_tx_data_o_p[72*3+71:72*3];  // comes from sbb3
  assign sbb_tx_data_i_n[72*2+71:72*2] = sbb_tx_data_o_n[72*3+71:72*3];  // comes from sbb3
  assign sbb_tx_data_local_p[8:6] = tx_data_local_p[8:6];  // comes from tiles 8-6
  assign sbb_tx_data_local_n[8:6] = tx_data_local_n[8:6];  // comes from tiles 8-6
  assign sbb_pmclk_i_p[3] = b_sbb_pmclk_p_i;  // comes from block input
  assign sbb_pmclk_i_n[3] = b_sbb_pmclk_n_i;  // comes from block input
  assign sbb_pmrstb_i_p[3] = b_sbb_pmrstb_p_i;  // comes from block input
  assign sbb_pmrstb_i_n[3] = b_sbb_pmrstb_n_i;  // comes from block input
  assign sbb_pmwr_i_p[3] = b_sbb_pmwr_p_i;  // comes from block input
  assign sbb_pmwr_i_n[3] = b_sbb_pmwr_n_i;  // comes from block input
  assign sbb_pmrd_i_p[2] = sbb_pmrd_o_p[3];  // comes from sbb3
  assign sbb_pmrd_i_n[2] = sbb_pmrd_o_n[3];  // comes from sbb3

  // wire assignments - sbb 3, inputs
  assign sbb_addr_i_p[19:15] = sbb_addr_o_p[14:10];  // comes from sbb2
  assign sbb_addr_i_n[19:15] = sbb_addr_o_n[14:10];  // comes from sbb2
  assign sbb_clk_i_p[3] = sbb_clk_o_p[2];  // comes from sbb2
  assign sbb_clk_i_n[3] = sbb_clk_o_n[2];  // comes from sbb2
  assign sbb_rst_bar_i_p[3] = sbb_rst_bar_o_p[2];  // comes from sbb2
  assign sbb_rst_bar_i_n[3] = sbb_rst_bar_o_n[2];  // comes from sbb2
  assign sbb_sync_i_p[3] = sbb_sync_o_p[2];  // comes from sbb2
  assign sbb_sync_i_n[3] = sbb_sync_o_n[2];  // comes from sbb2
  assign sbb_scclk_i_p[3] = sbb_scclk_o_p[2];  // comes from sbb2
  assign sbb_scclk_i_n[3] = sbb_scclk_o_n[2];  // comes from sbb2
  assign sbb_scwr_i_p[3] = sbb_scwr_o_p[2];  // comes from sbb2
  assign sbb_scwr_i_n[3] = sbb_scwr_o_n[2];  // comes from sbb2
  assign sbb_scrd_i_p[3] = b_sbb_scrd_p_i;  // comes from input
  assign sbb_scrd_i_n[3] = b_sbb_scrd_n_i;  // comes from input
  assign sbb_scrd_local_p[11:9] = scrd_local_p[11:9];  // comes from tiles 11-9
  assign sbb_scrd_local_n[11:9] = scrd_local_n[11:9];  // comes from tiles 11-9
  assign sbb_tx_data_i_p[72*3+71:72*3] = b_sbb_tx_data_p_i;  // comes from block input
  assign sbb_tx_data_i_n[72*3+71:72*3] = b_sbb_tx_data_n_i;  // comes from block input
  assign sbb_tx_data_local_p[11:9] = tx_data_local_p[11:9];  // comes from tiles 11-9
  assign sbb_tx_data_local_n[11:9] = tx_data_local_n[11:9];  // comes from tiles 11-9
  assign sbb_pmclk_i_p[3] = sbb_pmclk_o_p[2];  // comes from sbb2
  assign sbb_pmclk_i_n[3] = sbb_pmclk_o_n[2];  // comes from sbb2
  assign sbb_pmrstb_i_p[3] = sbb_pmrstb_o_p[2];  // comes from sbb2
  assign sbb_pmrstb_i_n[3] = sbb_pmrstb_o_n[2];  // comes from sbb2
  assign sbb_pmwr_i_p[3] = sbb_pmwr_o_p[2];  // comes from sbb2
  assign sbb_pmwr_i_n[3] = sbb_pmwr_o_n[2];  // comes from sbb2
  assign sbb_pmrd_i_p[3] = b_sbb_pmrd_p_i;  // comes from block input
  assign sbb_pmrd_i_n[3] = b_sbb_pmrd_n_i;  // comes from block input

  // wire assignments - tile 12-0, inputs
  assign clk_local_p = sbb_clk_local_p;
  assign clk_local_n = sbb_clk_local_n;
  assign rst_bar_local_p = sbb_rst_bar_local_p;
  assign rst_bar_local_n = sbb_rst_bar_local_n;
  assign sync_local_p = sbb_sync_local_p;
  assign sync_local_n = sbb_sync_local_n;
  assign scclk_local_p = sbb_scclk_local_p;
  assign scclk_local_n = sbb_scclk_local_n;
  assign scwr_local_p = sbb_scwr_local_p;
  assign scwr_local_n = sbb_scwr_local_n;
  assign addr_local_p = sbb_addr_local_p;
  assign addr_local_n = sbb_addr_local_n;
  assign pmclk_local_p = sbb_pmclk_local_p;
  assign pmclk_local_n = sbb_pmclk_local_n;
  assign pmrstb_local_p = sbb_pmrstb_local_p;
  assign pmrstb_local_n = sbb_pmrstb_local_n;
  assign pmwr_local_p = sbb_pmwr_local_p;
  assign pmwr_local_n = sbb_pmwr_local_n;

  // wire assignments, block outputs
  assign t_sbb_addr_p_o = sbb_addr_o_p[9:5];  // from sbb 1
  assign t_sbb_addr_n_o = sbb_addr_o_p[9:5];  // from sbb 1
  assign t_sbb_clk_p_o = sbb_clk_o_p[1];  // from sbb 1
  assign t_sbb_clk_n_o = sbb_clk_o_n[1];  // from sbb 1
  assign t_sbb_rst_bar_p_o = sbb_rst_bar_o_p[1];  // from sbb 1
  assign t_sbb_rst_bar_n_o = sbb_rst_bar_o_n[1];  // from sbb 1
  assign t_sbb_sync_p_o = sbb_sync_o_p[1];  // from sbb 1
  assign t_sbb_sync_n_o = sbb_sync_o_n[1];  // from sbb 1
  assign t_sbb_scclk_p_o = sbb_scclk_o_p[1];  // from sbb 1
  assign t_sbb_scclk_n_o = sbb_scclk_o_n[1];  // from sbb 1
  assign t_sbb_scwr_p_o = sbb_scwr_o_p[1];  // from sbb 1
  assign t_sbb_scwr_n_o = sbb_scwr_o_n[1];  // from sbb 1
  assign t_sbb_scrd_p_o = sbb_scrd_o_p[0];  // from sbb 0
  assign t_sbb_scrd_n_o = sbb_scrd_o_n[0];  // from sbb 0
  assign t_sbb_tx_data_p_o = sbb_tx_data_o_p[72*0+71:72*0];  // from sbb 0
  assign t_sbb_tx_data_n_o = sbb_tx_data_o_n[72*0+71:72*0];  // from sbb 0
  assign t_sbb_pmclk_p_o = sbb_pmclk_o_p[1];  // from sbb 1
  assign t_sbb_pmclk_n_o = sbb_pmclk_o_n[1];  // from sbb 1
  assign t_sbb_pmrstb_p_o = sbb_pmrstb_o_p[1];  // from sbb 1
  assign t_sbb_pmrstb_n_o = sbb_pmrstb_o_n[1];  // from sbb 1
  assign t_sbb_pmwr_p_o = sbb_pmwr_o_p[1];  // from sbb 1
  assign t_sbb_pmwr_n_o = sbb_pmwr_o_n[1];  // from sbb 1
  assign t_sbb_pmrd_p_o = sbb_pmrd_o_p[0];  // from sbb 0
  assign t_sbb_pmrd_n_o = sbb_pmrd_o_n[0];  // from sbb 0

  assign b_sbb_addr_p_o = sbb_addr_o_p[19:15];  // from sbb 3
  assign b_sbb_addr_n_o = sbb_addr_o_p[19:15];  // from sbb 3
  assign b_sbb_clk_p_o = sbb_clk_o_p[3];  // from sbb 3
  assign b_sbb_clk_n_o = sbb_clk_o_n[3];  // from sbb 3
  assign b_sbb_rst_bar_p_o = sbb_rst_bar_o_p[3];  // from sbb 3
  assign b_sbb_rst_bar_n_o = sbb_rst_bar_o_n[3];  // from sbb 3
  assign b_sbb_sync_p_o = sbb_sync_o_p[3];  // from sbb 3
  assign b_sbb_sync_n_o = sbb_sync_o_n[3];  // from sbb 3
  assign b_sbb_scclk_p_o = sbb_scclk_o_p[3];  // from sbb 3
  assign b_sbb_scclk_n_o = sbb_scclk_o_n[3];  // from sbb 3
  assign b_sbb_scwr_p_o = sbb_scwr_o_p[3];  // from sbb 3
  assign b_sbb_scwr_n_o = sbb_scwr_o_n[3];  // from sbb 3
  assign b_sbb_scrd_p_o = sbb_scrd_o_p[2];  // from sbb 2
  assign b_sbb_scrd_n_o = sbb_scrd_o_n[2];  // from sbb 2
  assign b_sbb_tx_data_p_o = sbb_tx_data_o_p[72*2+71:72*2];  // from sbb 2
  assign b_sbb_tx_data_n_o = sbb_tx_data_o_n[72*2+71:72*2];  // from sbb 2
  assign b_sbb_pmclk_p_o = sbb_pmclk_o_p[3];  // from sbb 3
  assign b_sbb_pmclk_n_o = sbb_pmclk_o_n[3];  // from sbb 3
  assign b_sbb_pmrstb_p_o = sbb_pmrstb_o_p[3];  // from sbb 3
  assign b_sbb_pmrstb_n_o = sbb_pmrstb_o_n[3];  // from sbb 3
  assign b_sbb_pmwr_p_o = sbb_pmwr_o_p[3];  // from sbb 3
  assign b_sbb_pmwr_n_o = sbb_pmwr_o_n[3];  // from sbb 3
  assign b_sbb_pmrd_p_o = sbb_pmrd_o_p[2];  // from sbb 2
  assign b_sbb_pmrd_n_o = sbb_pmrd_o_n[2];  // from sbb 2
*/
`endif

endmodule
