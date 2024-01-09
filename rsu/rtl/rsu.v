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
    input wire t_sbb_clk_p_i,               // 160 MHz clock, from the sbb on the left
    input wire t_sbb_clk_n_i,               // 160 MHz clock, from the sbb on the left
    output wire t_sbb_clk_p_o,              // 160 MHz clock, to the sbb on the right
    output wire t_sbb_clk_n_o,              // 160 MHz clock, to the sbb on the right
    output wire [72-1:0] t_sbb_tx_data_p_o, // 72x 160Mbps link, to the sbb on the left
    output wire [72-1:0] t_sbb_tx_data_n_o, // 72x 160Mbps link, to the sbb on the left
    input wire [72-1:0] t_sbb_tx_data_p_i,  // 72x -3 160Mbps link, from the sbb on the right
    input wire [72-1:0] t_sbb_tx_data_n_i,  // 72x -3 160Mbps link, from the sbb on the right
    input wire [4:0] t_sbb_addr_i,          // static addr,     from the sbb on the left
    output wire [4:0] t_sbb_addr_o,         // static addr + 1, to the sbb on the right
    input wire t_sc_rst_i,                  // quasi-static, reset bar, from the sbb on the left
    output wire t_sc_rst_o,                 // quasi-static, reset bar, to the sbb on the right
    input wire t_sc_sync_i,                 // very slow clock (>1us), async, from the sbb on the left
    output wire t_sc_sync_o,                // very slow clock (>1us), async, to the sbb on the right
    input wire t_sc_wr_i,                   // slow control write, 2.5 Mbps, from the sbb on the left
    output wire t_sc_wr_o,                  // slow control write, 2.5 Mbps, to the sbb on the right
    output wire t_sc_rd_o,                  // slow control write, to the sbb on the left
    input wire t_sc_rd_i,                   // slow control write, from the sbb on the right
    input wire  t_srv_sr_rst_i,             // services controller shift register
    output wire t_srv_sr_rst_o,             // services controller shift register
    input wire  t_srv_sr_clk_i,             // services controller shift register
    output wire t_srv_sr_clk_o,             // services controller shift register
    input  wire t_srv_sr_sel_i,             // services controller shift register
    output wire t_srv_sr_sel_o,             // services controller shift register
    input wire  [1:0] t_srv_sr_ctr_i,       // services controller shift register
    output wire [1:0] t_srv_sr_ctr_o,       // services controller shift register
    input wire  t_srv_sr_data_from_lec_i,   // services controller shift register
    output wire t_srv_sr_data_from_lec_o,   // services controller shift register
    input wire  t_srv_sr_data_from_rec_i,   // services controller shift register
    output wire t_srv_sr_data_from_rec_o,   // services controller shift register
    inout wire t_ubias_mon_volt_mon_io,     // global monitoring for ubias
    inout wire t_ubias_mon_curr_mon_io,     // global monitoring for ubias

    input wire b_sbb_clk_p_i,               // 160 MHz clock, from the sbb on the left
    input wire b_sbb_clk_n_i,               // 160 MHz clock, from the sbb on the left
    output wire b_sbb_clk_p_o,              // 160 MHz clock, to the sbb on the right
    output wire b_sbb_clk_n_o,              // 160 MHz clock, to the sbb on the right
    output wire [72-1:0] b_sbb_tx_data_p_o, // 72x 160Mbps link, to the sbb on the left
    output wire [72-1:0] b_sbb_tx_data_n_o, // 72x 160Mbps link, to the sbb on the left
    input wire [72-1:0] b_sbb_tx_data_p_i,  // 72x -3 160Mbps link, from the sbb on the right
    input wire [72-1:0] b_sbb_tx_data_n_i,  // 72x -3 160Mbps link, from the sbb on the right
    input wire [4:0] b_sbb_addr_i,          // static addr,     from the sbb on the left
    output wire [4:0] b_sbb_addr_o,         // static addr + 1, to the sbb on the right
    input wire b_sc_rst_i,                  // quasi-static, reset bar, from the sbb on the left
    output wire b_sc_rst_o,                 // quasi-static, reset bar, to the sbb on the right
    input wire b_sc_sync_i,                 // very slow clock (>1us), async, from the sbb on the left
    output wire b_sc_sync_o,                // very slow clock (>1us), async, to the sbb on the right
    input wire b_sc_wr_i,                   // slow control write, 2.5 Mbps, from the sbb on the left
    output wire b_sc_wr_o,                  // slow control write, 2.5 Mbps, to the sbb on the right
    output wire b_sc_rd_o,                  // slow control write, to the sbb on the left
    input wire b_sc_rd_i,                   // slow control write, from the sbb on the right
    input wire  b_srv_sr_rst_i,             // services controller shift register
    output wire b_srv_sr_rst_o,             // services controller shift register
    input wire  b_srv_sr_clk_i,             // services controller shift register
    output wire b_srv_sr_clk_o,             // services controller shift register
    input wire  [1:0] b_srv_sr_ctr_i,       // services controller shift register
    output wire [1:0] b_srv_sr_ctr_o,       // services controller shift register
    input wire b_srv_sr_sel_i,             // services controller shift register
    output wire b_srv_sr_sel_o,             // services controller shift register
    input wire  b_srv_sr_data_from_lec_i,   // services controller shift register
    output wire b_srv_sr_data_from_lec_o,   // services controller shift register
    input wire  b_srv_sr_data_from_rec_i,   // services controller shift register
    output wire b_srv_sr_data_from_rec_o,   // services controller shift register
    inout wire b_ubias_mon_volt_mon_io,     // global monitoring for ubias
    inout wire b_ubias_mon_curr_mon_io      // global monitoring for ubias

);

`ifndef RSU_CREATE_BLACKBOX

  // stitched backbone wiring
  localparam NrSbb=4;
  wire [NrSbb-1:0] sbb_clk_i_p;
  wire [NrSbb-1:0] sbb_clk_i_n;
  wire [NrSbb-1:0] sbb_clk_o_p;
  wire [NrSbb-1:0] sbb_clk_o_n;
  wire [NrSbb-1:0][2:0] sbb_clk_local_p;
  wire [NrSbb-1:0][2:0] sbb_clk_local_n;
  wire [NrSbb-1:0][71:0] sbb_tx_data_o_p;
  wire [NrSbb-1:0][71:0] sbb_tx_data_o_n;
  wire [NrSbb-1:0][71:0] sbb_tx_data_i_p;
  wire [NrSbb-1:0][71:0] sbb_tx_data_i_n;
  wire [NrSbb-1:0][2:0] sbb_tx_data_local_p;
  wire [NrSbb-1:0][2:0] sbb_tx_data_local_n;
  wire [NrSbb-1:0][7:0] sbb_cfg;

  // sensor tile wiring
  localparam NrTiles=12;
  wire [NrTiles-1:0][4:0] tile_addr_i;
  wire [NrTiles-1:0] tile_clk_p_i;
  wire [NrTiles-1:0] tile_clk_n_i;
  wire [NrTiles-1:0] tile_sc_rst_i;
  wire [NrTiles-1:0] tile_sc_sync_i;
  wire [NrTiles-1:0] tile_sc_wr_i;
  wire [NrTiles-1:0] tile_sc_rd_o;
  wire [NrTiles-1:0] tile_tx_data_p_o;
  wire [NrTiles-1:0] tile_tx_data_n_o;
  wire [NrTiles-1:0] tile_sw_avdd_en_i;
  wire [NrTiles-1:0] tile_sw_dvdd_en_i;
  wire [NrTiles-1:0] tile_sw_psub_en_i;
  wire [NrTiles-1:0] tile_ubias_mon_tile_sel_i;
  wire tile_ubias_mon_volt_mon_io_t;
  wire tile_ubias_mon_curr_mon_io_t;
  wire tile_ubias_mon_volt_mon_io_b;
  wire tile_ubias_mon_curr_mon_io_b;

  // service controller wiring
  localparam NrSrvCtrl=4;
  wire [NrSrvCtrl-1:0][4:0] sbb_addr_i;
  wire [NrSrvCtrl-1:0] sc_rst_i;
  wire [NrSrvCtrl-1:0] sc_sync_i;
  wire [NrSrvCtrl-1:0] sc_wr_i;
  wire [NrSrvCtrl-1:0][3:0] sc_rd_i;
  wire [NrSrvCtrl-1:0] sr_rst_i;
  wire [NrSrvCtrl-1:0] sr_clk_i;
  wire [NrSrvCtrl-1:0] sr_sel_i;
  wire [NrSrvCtrl-1:0][1:0] sr_ctr_i;
  wire [NrSrvCtrl-1:0] sr_dat_from_lec_i;
  wire [NrSrvCtrl-1:0] sr_dat_from_rec_i;
  wire [NrSrvCtrl-1:0][4:0] sbb_addr_o;
  wire [NrSrvCtrl-1:0] sc_rst_o;
  wire [NrSrvCtrl-1:0] sc_sync_o;
  wire [NrSrvCtrl-1:0] sc_wr_o;
  wire [NrSrvCtrl-1:0] sc_rd_o;
  wire [NrSrvCtrl-1:0] sr_rst_o;
  wire [NrSrvCtrl-1:0] sr_clk_o;
  wire [NrSrvCtrl-1:0] sr_sel_o;
  wire [NrSrvCtrl-1:0][1:0] sr_ctr_o;
  wire [NrSrvCtrl-1:0] sr_dat_from_lec_o;
  wire [NrSrvCtrl-1:0] sr_dat_from_rec_o;
  wire [NrSrvCtrl-1:0][2:0] sw_avdd_en_o;
  wire [NrSrvCtrl-1:0][2:0] sw_dvdd_en_o;
  wire [NrSrvCtrl-1:0][2:0] sw_psub_en_o;
  wire [NrSrvCtrl-1:0][2:0] tilemon_en_o;
  wire [NrSrvCtrl-1:0][7:0] sbb_cfg_o;

  // stitched backbone wrapper module definition
  `define SBB_BUFFER_WRAPPER(index) \
    sbb_buffer_wrapper sbb_buffer_wrapper_inst_``index (\
        .sbb_clk_p_i(sbb_clk_i_p[index]),\
        .sbb_clk_n_i(sbb_clk_i_n[index]),\
        .sbb_clk_p_o(sbb_clk_o_p[index]),\
        .sbb_clk_n_o(sbb_clk_o_n[index]),\
        .sbb_clk_local_p_o(sbb_clk_local_p[index]),\
        .sbb_clk_local_n_o(sbb_clk_local_n[index]),\
        .sbb_tx_data_p_o(sbb_tx_data_o_p[index]),\
        .sbb_tx_data_n_o(sbb_tx_data_o_n[index]),\
        .sbb_tx_data_p_i(sbb_tx_data_i_p[index]),\
        .sbb_tx_data_n_i(sbb_tx_data_i_n[index]),\
        .sbb_tx_data_local_p_i(sbb_tx_data_local_p[index]),\
        .sbb_tx_data_local_n_i(sbb_tx_data_local_n[index]),\
        .cfg_i(sbb_cfg[index])\
    );

  // sensor tile module definition
  `define SENSOR_TILE(index, nr_cols, nr_rows, fifo_depth, tb) \
    sensor_tile #(\
      .Top1Bottom0(index < 6),\
      .SensorTileIndex(index),\
      .NumberOfCols(nr_cols),\
      .NumberOfRows(nr_rows),\
      .FifoDepth(fifo_depth)\
    ) sensor_tile_inst_``index (\
      .sbb_addr_i(tile_addr_i[index]),\
      .sbb_clk_p_i(tile_clk_p_i[index]),\
      .sbb_clk_n_i(tile_clk_n_i[index]),\
      .sc_rst_i(tile_sc_rst_i[index]),\
      .sc_sync_i(tile_sc_sync_i[index]),\
      .sc_wr_i(tile_sc_wr_i[index]),\
      .sc_rd_o(tile_sc_rd_o[index]),\
      .sbb_tx_data_p_o(tile_tx_data_p_o[index]),\
      .sbb_tx_data_n_o(tile_tx_data_n_o[index]),\
      .sw_avdd_en_i(tile_sw_avdd_en_i[index]),\
      .sw_dvdd_en_i(tile_sw_dvdd_en_i[index]),\
      .sw_psub_en_i(tile_sw_psub_en_i[index]),\
      .ubias_mon_tile_sel_i(tile_ubias_mon_tile_sel_i[index]),\
      .ubias_mon_volt_mon_io(tile_ubias_mon_volt_mon_io_``tb),\
      .ubias_mon_curr_mon_io(tile_ubias_mon_curr_mon_io_``tb)\
    );

  // services controller node
  `define SRV_NODE(index) \
    services_node services_node_inst_``index (\
      .sbb_addr_i         (sbb_addr_i[index]),\
      .sc_rst_i           (sc_rst_i[index]),\
      .sc_sync_i          (sc_sync_i[index]),\
      .sc_wr_i            (sc_wr_i[index]),\
      .sc_rd_i            (sc_rd_i[index]),\
      .sr_rst_i           (sr_rst_i[index]),\
      .sr_clk_i           (sr_clk_i[index]),\
      .sr_sel_i           (sr_sel_i[index]),\
      .sr_ctr_i           (sr_ctr_i[index]),\
      .sr_dat_from_lec_i  (sr_dat_from_lec_i[index]),\
      .sr_dat_from_rec_i  (sr_dat_from_rec_i[index]),\
      .sbb_addr_o         (sbb_addr_o[index]),\
      .sc_rst_o           (sc_rst_o[index]),\
      .sc_sync_o          (sc_sync_o[index]),\
      .sc_wr_o            (sc_wr_o[index]),\
      .sc_rd_o            (sc_rd_o[index]),\
      .sr_rst_o           (sr_rst_o[index]),\
      .sr_clk_o           (sr_clk_o[index]),\
      .sr_sel_o           (sr_sel_o[index]),\
      .sr_ctr_o           (sr_ctr_o[index]),\
      .sr_dat_from_lec_o  (sr_dat_from_lec_o[index]),\
      .sr_dat_from_rec_o  (sr_dat_from_rec_o[index]),\
      .sw_avdd_en_o       (sw_avdd_en_o[index]),\
      .sw_dvdd_en_o       (sw_dvdd_en_o[index]),\
      .sw_psub_en_o       (sw_psub_en_o[index]),\
      .tilemon_en_o       (tilemon_en_o[index]),\
      .sbb_cfg_o          (sbb_cfg_o[index])\
    );

  `SENSOR_TILE(0, 156, 427, 160, t)
  `SENSOR_TILE(1, 156, 427, 160, t)
  `SENSOR_TILE(2, 156, 427, 160, t)
  `SENSOR_TILE(3, 156, 427, 160, t)
  `SENSOR_TILE(4, 156, 427, 160, t)
  `SENSOR_TILE(5, 156, 427, 160, t)
  `SENSOR_TILE(6, 156, 423, 160, b)
  `SENSOR_TILE(7, 156, 427, 160, b)
  `SENSOR_TILE(8, 156, 427, 160, b)
  `SENSOR_TILE(9, 156, 427, 160, b)
  `SENSOR_TILE(10, 156, 427, 160, b)
  `SENSOR_TILE(11, 156, 427, 160, b)

  `SBB_BUFFER_WRAPPER(0)
  `SBB_BUFFER_WRAPPER(1)
  `SBB_BUFFER_WRAPPER(2)
  `SBB_BUFFER_WRAPPER(3)

  `SRV_NODE(0)
  `SRV_NODE(1)
  `SRV_NODE(2)
  `SRV_NODE(3)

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
  assign sbb_clk_i_p[0]         = t_sbb_clk_p_i;          // comes from block input
  assign sbb_clk_i_n[0]         = t_sbb_clk_n_i;          // comes from block input
  assign sbb_tx_data_i_p[0]     = sbb_tx_data_o_p[1];     // comes from sbb1
  assign sbb_tx_data_i_n[0]     = sbb_tx_data_o_n[1];     // comes from sbb1
  assign sbb_tx_data_local_p[0] = tile_tx_data_p_o[2:0];  // comes from tiles 2-0
  assign sbb_tx_data_local_n[0] = tile_tx_data_n_o[2:0];  // comes from tiles 2-0
  assign sbb_cfg[0]             = sbb_cfg_o[0];           // comes from srv controller 0

  // wire assignments - sbb 1, inputs
  assign sbb_clk_i_p[1]         = sbb_clk_o_p[0];         // comes from sbb0
  assign sbb_clk_i_n[1]         = sbb_clk_o_n[0];         // comes from sbb0
  assign sbb_tx_data_i_p[1]     = t_sbb_tx_data_p_i;      // comes from block input
  assign sbb_tx_data_i_n[1]     = t_sbb_tx_data_n_i;      // comes from block input
  assign sbb_tx_data_local_p[1] = tile_tx_data_p_o[5:3];  // comes from tiles 5-3
  assign sbb_tx_data_local_n[1] = tile_tx_data_n_o[5:3];  // comes from tiles 5-3
  assign sbb_cfg[1]             = sbb_cfg_o[1];           // comes from srv controller 1

  // wire assignments - sbb 2, inputs
  assign sbb_clk_i_p[2]         = b_sbb_clk_p_i;          // comes from block input
  assign sbb_clk_i_n[2]         = b_sbb_clk_n_i;          // comes from block input
  assign sbb_tx_data_i_p[2]     = sbb_tx_data_o_p[3];     // comes from sbb3
  assign sbb_tx_data_i_n[2]     = sbb_tx_data_o_n[3];     // comes from sbb3
  assign sbb_tx_data_local_p[2] = tile_tx_data_p_o[8:6];  // comes from tiles 6-8
  assign sbb_tx_data_local_n[2] = tile_tx_data_n_o[8:6];  // comes from tiles 6-8
  assign sbb_cfg[2]             = sbb_cfg_o[2];           // comes from srv controller 2

  // wire assignments - sbb 3, inputs
  assign sbb_clk_i_p[3]         = sbb_clk_o_p[2];         // comes from sbb2
  assign sbb_clk_i_n[3]         = sbb_clk_o_n[2];         // comes from sbb2
  assign sbb_tx_data_i_p[3]     = b_sbb_tx_data_p_i;      // comes from block input
  assign sbb_tx_data_i_n[3]     = b_sbb_tx_data_n_i;      // comes from block input
  assign sbb_tx_data_local_p[3] = tile_tx_data_p_o[11:9]; // comes from tiles 11-9
  assign sbb_tx_data_local_n[3] = tile_tx_data_n_o[11:9]; // comes from tiles 11-9
  assign sbb_cfg[3]             = sbb_cfg_o[3];           // comes from srv controller 3

  // wire assignments - tile 12-0, inputs

  // tile 0
  assign tile_addr_i[ 2: 0] = sbb_addr_o[0];        // comes from srv controller
  assign tile_addr_i[ 5: 3] = sbb_addr_o[1];        // comes from srv controller
  assign tile_addr_i[ 8: 6] = sbb_addr_o[2];        // comes from srv controller
  assign tile_addr_i[11: 9] = sbb_addr_o[3];        // comes from srv controller

  assign tile_clk_p_i[ 2: 0] = sbb_clk_local_p[0];  // comes from sbb
  assign tile_clk_n_i[ 2: 0] = sbb_clk_local_n[0];  // comes from sbb
  assign tile_clk_p_i[ 5: 3] = sbb_clk_local_p[1];  // comes from sbb
  assign tile_clk_n_i[ 5: 3] = sbb_clk_local_n[1];  // comes from sbb
  assign tile_clk_p_i[ 8: 6] = sbb_clk_local_p[2];  // comes from sbb
  assign tile_clk_n_i[ 8: 6] = sbb_clk_local_n[2];  // comes from sbb
  assign tile_clk_p_i[11: 9] = sbb_clk_local_p[3];  // comes from sbb
  assign tile_clk_n_i[11: 9] = sbb_clk_local_n[3];  // comes from sbb

  assign tile_sc_rst_i[ 2: 0] = sc_rst_o[0];        // comes from srv controller
  assign tile_sc_rst_i[ 5: 3] = sc_rst_o[1];        // comes from srv controller
  assign tile_sc_rst_i[ 8: 6] = sc_rst_o[2];        // comes from srv controller
  assign tile_sc_rst_i[11: 9] = sc_rst_o[3];        // comes from srv controller

  assign tile_sc_sync_i[ 2: 0] = sc_sync_o[0];      // comes from srv controller
  assign tile_sc_sync_i[ 5: 3] = sc_sync_o[1];      // comes from srv controller
  assign tile_sc_sync_i[ 8: 6] = sc_sync_o[2];      // comes from srv controller
  assign tile_sc_sync_i[11: 9] = sc_sync_o[3];      // comes from srv controller

  assign tile_sc_wr_i[ 2: 0] = sc_wr_o[0];          // comes from srv controller
  assign tile_sc_wr_i[ 5: 3] = sc_wr_o[1];          // comes from srv controller
  assign tile_sc_wr_i[ 8: 6] = sc_wr_o[2];          // comes from srv controller
  assign tile_sc_wr_i[11: 9] = sc_wr_o[3];          // comes from srv controller

  assign tile_sw_avdd_en_i[ 0]     = sw_avdd_en_o[0][0];
  assign tile_sw_avdd_en_i[ 1]     = sw_avdd_en_o[0][1];
  assign tile_sw_avdd_en_i[ 2]     = sw_avdd_en_o[0][2];
  assign tile_sw_avdd_en_i[ 3]     = sw_avdd_en_o[1][0];
  assign tile_sw_avdd_en_i[ 4]     = sw_avdd_en_o[1][1];
  assign tile_sw_avdd_en_i[ 5]     = sw_avdd_en_o[1][2];
  assign tile_sw_avdd_en_i[ 6]     = sw_avdd_en_o[2][0];
  assign tile_sw_avdd_en_i[ 7]     = sw_avdd_en_o[2][1];
  assign tile_sw_avdd_en_i[ 8]     = sw_avdd_en_o[2][2];
  assign tile_sw_avdd_en_i[ 9]     = sw_avdd_en_o[3][0];
  assign tile_sw_avdd_en_i[10]     = sw_avdd_en_o[3][1];
  assign tile_sw_avdd_en_i[11]     = sw_avdd_en_o[3][2];

  assign tile_sw_dvdd_en_i[ 0]     = sw_dvdd_en_o[0][0];
  assign tile_sw_dvdd_en_i[ 1]     = sw_dvdd_en_o[0][1];
  assign tile_sw_dvdd_en_i[ 2]     = sw_dvdd_en_o[0][2];
  assign tile_sw_dvdd_en_i[ 3]     = sw_dvdd_en_o[1][0];
  assign tile_sw_dvdd_en_i[ 4]     = sw_dvdd_en_o[1][1];
  assign tile_sw_dvdd_en_i[ 5]     = sw_dvdd_en_o[1][2];
  assign tile_sw_dvdd_en_i[ 6]     = sw_dvdd_en_o[2][0];
  assign tile_sw_dvdd_en_i[ 7]     = sw_dvdd_en_o[2][1];
  assign tile_sw_dvdd_en_i[ 8]     = sw_dvdd_en_o[2][2];
  assign tile_sw_dvdd_en_i[ 9]     = sw_dvdd_en_o[3][0];
  assign tile_sw_dvdd_en_i[10]     = sw_dvdd_en_o[3][1];
  assign tile_sw_dvdd_en_i[11]     = sw_dvdd_en_o[3][2];

  assign tile_sw_psub_en_i[ 0]     = sw_psub_en_o[0][0];
  assign tile_sw_psub_en_i[ 1]     = sw_psub_en_o[0][1];
  assign tile_sw_psub_en_i[ 2]     = sw_psub_en_o[0][2];
  assign tile_sw_psub_en_i[ 3]     = sw_psub_en_o[1][0];
  assign tile_sw_psub_en_i[ 4]     = sw_psub_en_o[1][1];
  assign tile_sw_psub_en_i[ 5]     = sw_psub_en_o[1][2];
  assign tile_sw_psub_en_i[ 6]     = sw_psub_en_o[2][0];
  assign tile_sw_psub_en_i[ 7]     = sw_psub_en_o[2][1];
  assign tile_sw_psub_en_i[ 8]     = sw_psub_en_o[2][2];
  assign tile_sw_psub_en_i[ 9]     = sw_psub_en_o[3][0];
  assign tile_sw_psub_en_i[10]     = sw_psub_en_o[3][1];
  assign tile_sw_psub_en_i[11]     = sw_psub_en_o[3][2];

  assign tile_ubias_mon_tile_sel_i[ 0]     = tilemon_en_o[0][0];
  assign tile_ubias_mon_tile_sel_i[ 1]     = tilemon_en_o[0][1];
  assign tile_ubias_mon_tile_sel_i[ 2]     = tilemon_en_o[0][2];
  assign tile_ubias_mon_tile_sel_i[ 3]     = tilemon_en_o[1][0];
  assign tile_ubias_mon_tile_sel_i[ 4]     = tilemon_en_o[1][1];
  assign tile_ubias_mon_tile_sel_i[ 5]     = tilemon_en_o[1][2];
  assign tile_ubias_mon_tile_sel_i[ 6]     = tilemon_en_o[2][0];
  assign tile_ubias_mon_tile_sel_i[ 7]     = tilemon_en_o[2][1];
  assign tile_ubias_mon_tile_sel_i[ 8]     = tilemon_en_o[2][2];
  assign tile_ubias_mon_tile_sel_i[ 9]     = tilemon_en_o[3][0];
  assign tile_ubias_mon_tile_sel_i[10]     = tilemon_en_o[3][1];
  assign tile_ubias_mon_tile_sel_i[11]     = tilemon_en_o[3][2];

  // wire assignments, srv controller, inputs
  assign sbb_addr_i[0]        = t_sbb_addr_i;
  assign sc_rst_i[0]          = t_sc_rst_i;
  assign sc_sync_i[0]         = t_sc_sync_i;
  assign sc_wr_i[0]           = t_sc_wr_i;
  assign sc_rd_i[0]           = {tile_sc_rd_o[2],tile_sc_rd_o[1],tile_sc_rd_o[0],sc_rd_o[1]};
  assign sr_rst_i[0]          = t_srv_sr_rst_i;
  assign sr_clk_i[0]          = t_srv_sr_clk_i;
  assign sr_sel_i[0]          = t_srv_sr_sel_i;
  assign sr_ctr_i[0]          = t_srv_sr_ctr_i;
  assign sr_dat_from_lec_i[0] = t_srv_sr_data_from_lec_i;
  assign sr_dat_from_rec_i[0] = sr_dat_from_rec_o[1];

  assign sbb_addr_i[1]        = sbb_addr_o[0];
  assign sc_rst_i[1]          = sc_rst_o[0];
  assign sc_sync_i[1]         = sc_sync_o[0];
  assign sc_wr_i[1]           = sc_wr_o[0];
  assign sc_rd_i[1]           = {tile_sc_rd_o[5],tile_sc_rd_o[4],tile_sc_rd_o[3],t_sc_rd_i};
  assign sr_rst_i[1]          = sr_rst_o[0];
  assign sr_clk_i[1]          = sr_clk_o[0];
  assign sr_sel_i[1]          = sr_sel_o[0];
  assign sr_ctr_i[1]          = sr_ctr_o[0];
  assign sr_dat_from_lec_i[1] = sr_dat_from_lec_o[0];
  assign sr_dat_from_rec_i[1] = t_srv_sr_data_from_rec_i;

  assign sbb_addr_i[2]        = b_sbb_addr_i;
  assign sc_rst_i[2]          = b_sc_rst_i;
  assign sc_sync_i[2]         = b_sc_sync_i;
  assign sc_wr_i[2]           = b_sc_wr_i;
  assign sc_rd_i[2]           = {tile_sc_rd_o[8],tile_sc_rd_o[7],tile_sc_rd_o[6],sc_rd_o[3]};
  assign sr_rst_i[2]          = b_srv_sr_rst_i;
  assign sr_clk_i[2]          = b_srv_sr_clk_i;
  assign sr_sel_i[2]          = b_srv_sr_sel_i;
  assign sr_ctr_i[2]          = b_srv_sr_ctr_i;
  assign sr_dat_from_lec_i[2] = b_srv_sr_data_from_lec_i;
  assign sr_dat_from_rec_i[2] = sr_dat_from_rec_o[3];

  assign sbb_addr_i[3]        = sbb_addr_o[2];
  assign sc_rst_i[3]          = sc_rst_o[2];
  assign sc_sync_i[3]         = sc_sync_o[2];
  assign sc_wr_i[3]           = sc_wr_o[2];
  assign sc_rd_i[3]           = {tile_sc_rd_o[11],tile_sc_rd_o[10],tile_sc_rd_o[9],b_sc_rd_i};
  assign sr_rst_i[3]          = sr_rst_o[2];
  assign sr_clk_i[3]          = sr_clk_o[2];
  assign sr_sel_i[3]          = sr_sel_o[2];
  assign sr_ctr_i[3]          = sr_ctr_o[2];
  assign sr_dat_from_lec_i[3] = sr_dat_from_lec_o[2];
  assign sr_dat_from_rec_i[3] = b_srv_sr_data_from_rec_i;


  // wire assignments, rsu outputs
  assign t_sbb_clk_p_o            = sbb_clk_o_p[1];       // from sbb 1
  assign t_sbb_clk_n_o            = sbb_clk_o_n[1];       // from sbb 1
  assign t_sbb_tx_data_p_o        = sbb_tx_data_o_p[0];   // from sbb 0
  assign t_sbb_tx_data_n_o        = sbb_tx_data_o_n[0];   // from sbb 0
  assign t_sbb_addr_o             = sbb_addr_o[1];        // from srv controller 1
  assign t_sc_rst_o               = sc_rst_o[1];          // from srv controller 1
  assign t_sc_sync_o              = sc_sync_o[1];         // from srv controller 1
  assign t_sc_wr_o                = sc_wr_o[1];           // from srv controller 1
  assign t_sc_rd_o                = sc_rd_o[1];           // from srv controller 1
  assign t_srv_sr_rst_o           = sr_rst_o[1];          // from srv controller 1
  assign t_srv_sr_clk_o           = sr_clk_o[1];          // from srv controller 1
  assign t_srv_sr_sel_o           = sr_sel_o[1];          // from srv controller 1
  assign t_srv_sr_ctr_o           = sr_ctr_o[1];          // from srv controller 1
  assign t_srv_sr_data_from_lec_o = sr_dat_from_lec_o[1]; // from srv controller 1
  assign t_srv_sr_data_from_rec_o = sr_dat_from_rec_o[1]; // from srv controller 1
  assign t_ubias_mon_volt_mon_io  = tile_ubias_mon_volt_mon_io_t;
  assign t_ubias_mon_curr_mon_io  = tile_ubias_mon_curr_mon_io_t;

  assign b_sbb_clk_p_o            = sbb_clk_o_p[3];       // from sbb 3
  assign b_sbb_clk_n_o            = sbb_clk_o_n[3];       // from sbb 3
  assign b_sbb_tx_data_p_o        = sbb_tx_data_o_p[2];   // from sbb 2
  assign b_sbb_tx_data_n_o        = sbb_tx_data_o_n[2];   // from sbb 2
  assign b_sbb_addr_o             = sbb_addr_o[3];        // from srv controller 3
  assign b_sc_rst_o               = sc_rst_o[3];          // from srv controller 3
  assign b_sc_sync_o              = sc_sync_o[3];         // from srv controller 3
  assign b_sc_wr_o                = sc_wr_o[3];           // from srv controller 3
  assign b_sc_rd_o                = sc_rd_o[3];           // from srv controller 3
  assign b_srv_sr_rst_o           = sr_rst_o[3];          // from srv controller 3
  assign b_srv_sr_clk_o           = sr_clk_o[3];          // from srv controller 3
  assign b_srv_sr_sel_o           = sr_sel_o[3];          // from srv controller 3
  assign b_srv_sr_ctr_o           = sr_ctr_o[3];          // from srv controller 3
  assign b_srv_sr_data_from_lec_o = sr_dat_from_lec_o[3]; // from srv controller 3
  assign b_srv_sr_data_from_rec_o = sr_dat_from_rec_o[3]; // from srv controller 3
  assign b_ubias_mon_volt_mon_io  = tile_ubias_mon_volt_mon_io_b;
  assign b_ubias_mon_curr_mon_io  = tile_ubias_mon_curr_mon_io_b;

`endif

endmodule
