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
 *  2023/08/03 Pedro Leitao    : Created                                       *
 *  2023/08/04 Pedro Leitao    : Using defines for module instantiation will   *
                                  will allow to easily replace tiles if they   *
                                  ever become macrocells                       *
 *                                                                             *
 ******************************************************************************/

`timescale 1ps / 1ps
module rsu (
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
    input wire [72-1-3:0] t_sbb_tx_data_p_i,  // 72x -3 160Mbps link, from the sbb on the right
    input wire [72-1-3:0] t_sbb_tx_data_n_i,  // 72x -3 160Mbps link, from the sbb on the right
    input wire t_sbb_pmclk_p_i,  // 2.5 MHz power mngt clk, from the sbb on the left
    input wire t_sbb_pmclk_n_i,  // 2.5 MHz power mngt clk, from the sbb on the left
    output wire t_sbb_pmclk_p_o,  // 2.5 MHz power mngt clk, to the sbb on the right
    output wire t_sbb_pmclk_n_o,  // 2.5 MHz power mngt clk, to the sbb on the right
    input wire t_sbb_pmrstb_p_i,  // power mngt, quasi-static, reset bar, from the sbb on the left
    input wire t_sbb_pmrstb_n_i,  // power mngt, quasi-static, reset bar, from the sbb on the left
    output wire t_sbb_pmrstb_p_o,  // power mngt, quasi-static, reset bar, to the sbb on the right
    output wire t_sbb_pmrstb_n_o,  // power mngt, quasi-static, reset bar, to the sbb on the right
    input wire t_sbb_pmwr_p_i,  // 2.5 Mbps power mngt write data, from the sbb on the left
    input wire t_sbb_pmwr_n_i,  // 2.5 Mbps power mngt write data, from the sbb on the left
    output wire t_sbb_pmwr_p_o,  // 2.5 Mbps power mngt write data, to the sbb on the right
    output wire t_sbb_pmwr_n_o,  // 2.5 Mbps power mngt write data, to the sbb on the right
    output wire t_sbb_pmrd_p_o,  // 2.5 Mbps power mngt read data, to the sbb on the left
    output wire t_sbb_pmrd_n_o,  // 2.5 Mbps power mngt read data, to the sbb on the left
    input wire t_sbb_pmrd_p_i,  // 2.5 Mbps power mngt read data, from the sbb on the right
    input wire t_sbb_pmrd_n_i,  // 2.5 Mbps power mngt read data, from the sbb on the right
    input  wire [4:0] t_sbb_pmaddr_p_i,       // static addr,     from the sbb on the left; necessary due to physical placement
    input  wire [4:0] t_sbb_pmaddr_n_i,       // static addr,     from the sbb on the left; necessary due to physical placement
    output wire [4:0] t_sbb_pmaddr_p_o,       // static addr + 1, to the sbb on the right; necessary due to physical placement
    output wire [4:0] t_sbb_pmaddr_n_o,       // static addr + 1, to the sbb on the right; necessary due to physical placement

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
    input wire [70-3-1:0] b_sbb_tx_data_p_i,  // 72x -3 160Mbps link, from the sbb on the right
    input wire [70-3-1:0] b_sbb_tx_data_n_i,  // 72x -3 160Mbps link, from the sbb on the right
    input wire b_sbb_pmclk_p_i,  // 2.5 MHz power mngt clk, from the sbb on the left
    input wire b_sbb_pmclk_n_i,  // 2.5 MHz power mngt clk, from the sbb on the left
    output wire b_sbb_pmclk_p_o,  // 2.5 MHz power mngt clk, to the sbb on the right
    output wire b_sbb_pmclk_n_o,  // 2.5 MHz power mngt clk, to the sbb on the right
    input wire b_sbb_pmrstb_p_i,  // power mngt, quasi-static, reset bar, from the sbb on the left
    input wire b_sbb_pmrstb_n_i,  // power mngt, quasi-static, reset bar, from the sbb on the left
    output wire b_sbb_pmrstb_p_o,  // power mngt, quasi-static, reset bar, to the sbb on the right
    output wire b_sbb_pmrstb_n_o,  // power mngt, quasi-static, reset bar, to the sbb on the right
    input wire b_sbb_pmwr_p_i,  // 2.5 Mbps power mngt write data, from the sbb on the left
    input wire b_sbb_pmwr_n_i,  // 2.5 Mbps power mngt write data, from the sbb on the left
    output wire b_sbb_pmwr_p_o,  // 2.5 Mbps power mngt write data, to the sbb on the right
    output wire b_sbb_pmwr_n_o,  // 2.5 Mbps power mngt write data, to the sbb on the right
    output wire b_sbb_pmrd_p_o,  // 2.5 Mbps power mngt read data, to the sbb on the left
    output wire b_sbb_pmrd_n_o,  // 2.5 Mbps power mngt read data, to the sbb on the left
    input wire b_sbb_pmrd_p_i,  // 2.5 Mbps power mngt read data, from the sbb on the right
    input wire b_sbb_pmrd_n_i,  // 2.5 Mbps power mngt read data, from the sbb on the right
    input  wire [4:0] b_sbb_pmaddr_p_i,       // static addr,     from the sbb on the left; necessary due to physical placement
    input  wire [4:0] b_sbb_pmaddr_n_i,       // static addr,     from the sbb on the left; necessary due to physical placement
    output wire [4:0] b_sbb_pmaddr_p_o,       // static addr + 1, to the sbb on the right; necessary due to physical placement
    output wire [4:0] b_sbb_pmaddr_n_o        // static addr + 1, to the sbb on the right; necessary due to physical placement
);

  // stitched backbone wire definitions
  wire [4*5-1:0] sbb_addr_i_p;
  wire [4*5-1:0] sbb_addr_i_n;
  wire [4*5-1:0] sbb_addr_o_p;
  wire [4*5-1:0] sbb_addr_o_n;
  wire [4*3*5-1:0] sbb_addr_local_p;
  wire [4*3*5-1:0] sbb_addr_local_n;
  wire [4-1:0] sbb_clk_i_p;
  wire [4-1:0] sbb_clk_i_n;
  wire [4-1:0] sbb_clk_o_p;
  wire [4-1:0] sbb_clk_o_n;
  wire [4*3-1:0] sbb_clk_local_p;
  wire [4*3-1:0] sbb_clk_local_n;
  wire [4-1:0] sbb_rst_bar_i_p;
  wire [4-1:0] sbb_rst_bar_i_n;
  wire [4-1:0] sbb_rst_bar_o_p;
  wire [4-1:0] sbb_rst_bar_o_n;
  wire [4*3-1:0] sbb_rst_bar_local_p;
  wire [4*3-1:0] sbb_rst_bar_local_n;
  wire [4-1:0] sbb_sync_i_p;
  wire [4-1:0] sbb_sync_i_n;
  wire [4-1:0] sbb_sync_o_p;
  wire [4-1:0] sbb_sync_o_n;
  wire [4*3-1:0] sbb_sync_local_p;
  wire [4*3-1:0] sbb_sync_local_n;

  wire [4-1:0] sbb_scclk_i_p;
  wire [4-1:0] sbb_scclk_i_n;
  wire [4-1:0] sbb_scclk_o_p;
  wire [4-1:0] sbb_scclk_o_n;
  wire [4*3-1:0] sbb_scclk_local_p;
  wire [4*3-1:0] sbb_scclk_local_n;

  wire [4-1:0] sbb_scwr_i_p;
  wire [4-1:0] sbb_scwr_i_n;
  wire [4-1:0] sbb_scwr_o_p;
  wire [4-1:0] sbb_scwr_o_n;
  wire [4*3-1:0] sbb_scwr_local_p;
  wire [4*3-1:0] sbb_scwr_local_n;
  wire [4-1:0] sbb_scrd_o_p;
  wire [4-1:0] sbb_scrd_o_n;
  wire [4-1:0] sbb_scrd_i_p;
  wire [4-1:0] sbb_scrd_i_n;
  wire [4*3-1:0] sbb_scrd_local_p;
  wire [4*3-1:0] sbb_scrd_local_n;
  wire [4*72-1:0] sbb_tx_data_o_p;
  wire [4*72-1:0] sbb_tx_data_o_n;
  wire [4*72-1-3:0] sbb_tx_data_i_p;
  wire [4*72-1-3:0] sbb_tx_data_i_n;
  wire [12-1:0] sbb_tx_data_local_p;
  wire [12-1:0] sbb_tx_data_local_n;
  wire [4-1:0] sbb_pmclk_i_p;
  wire [4-1:0] sbb_pmclk_i_n;
  wire [4-1:0] sbb_pmclk_o_p;
  wire [4-1:0] sbb_pmclk_o_n;
  wire [4*3-1:0] sbb_pmclk_local_p;
  wire [4*3-1:0] sbb_pmclk_local_n;
  wire [4-1:0] sbb_pmrstb_i_p;
  wire [4-1:0] sbb_pmrstb_i_n;
  wire [4-1:0] sbb_pmrstb_o_p;
  wire [4-1:0] sbb_pmrstb_o_n;
  wire [4*3-1:0] sbb_pmrstb_local_p;
  wire [4*3-1:0] sbb_pmrstb_local_n;
  wire [4-1:0] sbb_pmwr_i_p;
  wire [4-1:0] sbb_pmwr_i_n;
  wire [4-1:0] sbb_pmwr_o_p;
  wire [4-1:0] sbb_pmwr_o_n;
  wire [4*3-1:0] sbb_pmwr_local_p;
  wire [4*3-1:0] sbb_pmwr_local_n;
  wire [4-1:0] sbb_pmrd_o_p;
  wire [4-1:0] sbb_pmrd_o_n;
  wire [4-1:0] sbb_pmrd_i_p;
  wire [4-1:0] sbb_pmrd_i_n;
  wire [4*3-1:0] sbb_pmrd_local_p;
  wire [4*3-1:0] sbb_pmrd_local_n;
  wire [4*5-1:0] sbb_pmaddr_i_p;
  wire [4*5-1:0] sbb_pmaddr_i_n;
  wire [4*5-1:0] sbb_pmaddr_o_p;
  wire [4*5-1:0] sbb_pmaddr_o_n;
  wire [4*3*5-1:0] sbb_pmaddr_local_p;
  wire [4*3*5-1:0] sbb_pmaddr_local_n;

  // sensor tile wire definitions
  wire [12*5-1:0] addr_local_p;
  wire [12*5-1:0] addr_local_n;
  wire [12-1:0] clk_local_p;
  wire [12-1:0] clk_local_n;
  wire [12-1:0] rst_bar_local_p;
  wire [12-1:0] rst_bar_local_n;
  wire [12-1:0] sync_local_p;
  wire [12-1:0] sync_local_n;
  wire [12-1:0] scclk_local_p;
  wire [12-1:0] scclk_local_n;
  wire [12-1:0] scwr_local_p;
  wire [12-1:0] scwr_local_n;
  wire [12-1:0] scrd_local_p;
  wire [12-1:0] scrd_local_n;
  wire [12-1:0] tx_data_local_p;
  wire [12-1:0] tx_data_local_n;
  wire [12*5-1:0] pmaddr_local_p;
  wire [12*5-1:0] pmaddr_local_n;
  wire [12-1:0] pmclk_local_p;
  wire [12-1:0] pmclk_local_n;
  wire [12-1:0] pmrstb_local_p;
  wire [12-1:0] pmrstb_local_n;
  wire [12-1:0] pmwr_local_p;
  wire [12-1:0] pmwr_local_n;
  wire [12-1:0] pmrd_local_p;
  wire [12-1:0] pmrd_local_n;

  // stitched backbone wrapper module definition
  `define SBB_BUFFER_WRAPPER(mname, index) \
    mname #(\
        .Top1Bottom0(index == 0 | index == 1)\
    ) sbb_buffer_wrapper_inst_``index (\
        .sbb_addr_p_i(sbb_addr_i_p[5*index+4:5*index]),\
        .sbb_addr_n_i(sbb_addr_i_n[5*index+4:5*index]),\
        .sbb_addr_p_o(sbb_addr_o_p[5*index+4:5*index]),\
        .sbb_addr_n_o(sbb_addr_o_n[5*index+4:5*index]),\
        .sbb_addr_local_p_o(sbb_addr_local_p[12*index+11:12*index]),\
        .sbb_addr_local_n_o(sbb_addr_local_n[12*index+11:12*index]),\
        .sbb_clk_p_i(sbb_clk_i_p[index]),\
        .sbb_clk_n_i(sbb_clk_i_n[index]),\
        .sbb_clk_p_o(sbb_clk_o_p[index]),\
        .sbb_clk_n_o(sbb_clk_o_n[index]),\
        .sbb_clk_local_p_o(sbb_clk_local_p[3*index+2:3*index]),\
        .sbb_clk_local_n_o(sbb_clk_local_n[3*index+2:3*index]),\
        .sbb_rst_bar_p_i(sbb_rst_bar_i_p[index]),\
        .sbb_rst_bar_n_i(sbb_rst_bar_i_n[index]),\
        .sbb_rst_bar_p_o(sbb_rst_bar_o_p[index]),\
        .sbb_rst_bar_n_o(sbb_rst_bar_o_n[index]),\
        .sbb_rst_bar_local_p_o(sbb_rst_bar_local_p[3*index+2:3*index]),\
        .sbb_rst_bar_local_n_o(sbb_rst_bar_local_n[3*index+2:3*index]),\
        .sbb_sync_p_i(sbb_sync_i_p[index]),\
        .sbb_sync_n_i(sbb_sync_i_n[index]),\
        .sbb_sync_p_o(sbb_sync_o_p[index]),\
        .sbb_sync_n_o(sbb_sync_o_n[index]),\
        .sbb_sync_local_p_o(sbb_sync_local_p[3*index+2:3*index]),\
        .sbb_sync_local_n_o(sbb_sync_local_n[3*index+2:3*index]),\
        .sbb_scclk_p_i(sbb_scclk_i_p[index]),\
        .sbb_scclk_n_i(sbb_scclk_i_n[index]),\
        .sbb_scclk_p_o(sbb_scclk_o_p[index]),\
        .sbb_scclk_n_o(sbb_scclk_o_n[index]),\
        .sbb_scclk_local_p_o(sbb_scclk_local_p[3*index+2:3*index]),\
        .sbb_scclk_local_n_o(sbb_scclk_local_n[3*index+2:3*index]),\
        .sbb_scwr_p_i(sbb_scwr_i_p[index]),\
        .sbb_scwr_n_i(sbb_scwr_i_n[index]),\
        .sbb_scwr_p_o(sbb_scwr_o_p[index]),\
        .sbb_scwr_n_o(sbb_scwr_o_n[index]),\
        .sbb_scwr_local_p_o(sbb_scwr_local_p[3*index+2:3*index]),\
        .sbb_scwr_local_n_o(sbb_scwr_local_n[3*index+2:3*index]),\
        .sbb_scrd_p_o(sbb_scrd_o_p[index]),\
        .sbb_scrd_n_o(sbb_scrd_o_n[index]),\
        .sbb_scrd_p_i(sbb_scrd_i_p[index]),\
        .sbb_scrd_n_i(sbb_scrd_i_n[index]),\
        .sbb_scrd_local_p_i(sbb_scrd_local_p[3*index+2:3*index]),\
        .sbb_scrd_local_n_i(sbb_scrd_local_n[3*index+2:3*index]),\
        .sbb_tx_data_p_o(sbb_tx_data_o_p[index]),\
        .sbb_tx_data_n_o(sbb_tx_data_o_n[index]),\
        .sbb_tx_data_p_i(sbb_tx_data_i_p[index]),\
        .sbb_tx_data_n_i(sbb_tx_data_i_n[index]),\
        .sbb_tx_data_local_p_i(sbb_tx_data_local_p[3*index+2:3*index]),\
        .sbb_tx_data_local_n_i(sbb_tx_data_local_n[3*index+2:3*index]),\
        .sbb_pmclk_p_i(sbb_pmclk_i_p[index]),\
        .sbb_pmclk_n_i(sbb_pmclk_i_n[index]),\
        .sbb_pmclk_p_o(sbb_pmclk_o_p[index]),\
        .sbb_pmclk_n_o(sbb_pmclk_o_n[index]),\
        .sbb_pmclk_local_p_o(sbb_pmclk_local_p[3*index+2:3*index]),\
        .sbb_pmclk_local_n_o(sbb_pmclk_local_n[3*index+2:3*index]),\
        .sbb_pmrstb_p_i(sbb_pmrstb_i_p[index]),\
        .sbb_pmrstb_n_i(sbb_pmrstb_i_n[index]),\
        .sbb_pmrstb_p_o(sbb_pmrstb_o_p[index]),\
        .sbb_pmrstb_n_o(sbb_pmrstb_o_n[index]),\
        .sbb_pmrstb_local_p_o(sbb_pmrstb_local_p[3*index+2:3*index]),\
        .sbb_pmrstb_local_n_o(sbb_pmrstb_local_n[3*index+2:3*index]),\
        .sbb_pmwr_p_i(sbb_pmwr_i_p[index]),\
        .sbb_pmwr_n_i(sbb_pmwr_i_n[index]),\
        .sbb_pmwr_p_o(sbb_pmwr_o_p[index]),\
        .sbb_pmwr_n_o(sbb_pmwr_o_n[index]),\
        .sbb_pmwr_local_p_o(sbb_pmwr_local_p[3*index+2:3*index]),\
        .sbb_pmwr_local_n_o(sbb_pmwr_local_n[3*index+2:3*index]),\
        .sbb_pmrd_p_o(sbb_pmrd_o_p[index]),\
        .sbb_pmrd_n_o(sbb_pmrd_o_n[index]),\
        .sbb_pmrd_p_i(sbb_pmrd_i_p[index]),\
        .sbb_pmrd_n_i(sbb_pmrd_i_n[index]),\
        .sbb_pmrd_local_p_i(sbb_pmrd_local_p[3*index+2:3*index]),\
        .sbb_pmrd_local_n_i(sbb_pmrd_local_n[3*index+2:3*index]),\
        .sbb_pmaddr_p_i(sbb_pmaddr_i_p[index]),\
        .sbb_pmaddr_n_i(sbb_pmaddr_i_n[index]),\
        .sbb_pmaddr_p_o(sbb_pmaddr_o_p[index]),\
        .sbb_pmaddr_n_o(sbb_pmaddr_o_n[index]),\
        .sbb_pmaddr_local_p_o(sbb_pmaddr_local_p[3*index+2:3*index]),\
        .sbb_pmaddr_local_n_o(sbb_pmaddr_local_n[3*index+2:3*index])\
    );

  // sensor tile module definition
  `define SENSOR_TILE(mname, index, nr_double_columns, nr_rows, fifo_depth) \
    mname #(\
      .SensorTileIndex(index),\
      .NumbersOfDoubleColumns(nr_double_columns),\
      .NumbersOfRows(nr_rows),\
      .FifoDepth(fifo_depth)\
    ) sensor_tile_inst_``index (\
      .sbb_addr_p_i(addr_local_p[5*index+4:5*index]),\
      .sbb_addr_n_i(addr_local_n[5*index+4:5*index]),\
      .sbb_clk_p_i(clk_local_p[index]),\
      .sbb_clk_n_i(clk_local_n[index]),\
      .sbb_rst_bar_p_i(rst_bar_local_p[index]),\
      .sbb_rst_bar_n_i(rst_bar_local_n[index]),\
      .sbb_sync_p_i(sync_local_p[index]),\
      .sbb_sync_n_i(sync_local_n[index]),\
      .sbb_scclk_p_i(scclk_local_p[index]),\
      .sbb_scclk_n_i(scclk_local_n[index]),\
      .sbb_scwr_p_i(scwr_local_p[index]),\
      .sbb_scwr_n_i(scwr_local_n[index]),\
      .sbb_scrd_p_o(scrd_local_p[index]),\
      .sbb_scrd_n_o(scrd_local_n[index]),\
      .sbb_tx_data_p_o(tx_data_local_p[index]),\
      .sbb_tx_data_n_o(tx_data_local_n[index]),\
      .sbb_pmclk_p_i(pmclk_local_p[index]),\
      .sbb_pmclk_n_i(pmclk_local_n[index]),\
      .sbb_pmrstb_p_i(pmrstb_local_p[index]),\
      .sbb_pmrstb_n_i(pmrstb_local_n[index]),\
      .sbb_pmwr_p_i(pmwr_local_p[index]),\
      .sbb_pmwr_n_i(pmwr_local_n[index]),\
      .sbb_pmrd_p_o(pmrd_local_p[index]),\
      .sbb_pmrd_n_o(pmrd_local_n[index]),\
      .sbb_pmaddr_p_i(pmaddr_local_p[5*index+4:5*index]),\
      .sbb_pmaddr_n_i(pmaddr_local_n[5*index+4:5*index])\
    );

  `SENSOR_TILE(sensor_tile, 0, 32, 512, 100)
  `SENSOR_TILE(sensor_tile, 1, 32, 512, 100)
  `SENSOR_TILE(sensor_tile, 2, 32, 512, 100)
  `SENSOR_TILE(sensor_tile, 3, 32, 512, 100)
  `SENSOR_TILE(sensor_tile, 4, 32, 512, 100)
  `SENSOR_TILE(sensor_tile, 5, 32, 512, 100)
  `SENSOR_TILE(sensor_tile, 6, 32, 512, 100)
  `SENSOR_TILE(sensor_tile, 7, 32, 512, 100)
  `SENSOR_TILE(sensor_tile, 8, 32, 512, 100)
  `SENSOR_TILE(sensor_tile, 9, 32, 512, 100)
  `SENSOR_TILE(sensor_tile, 10, 32, 512, 100)
  `SENSOR_TILE(sensor_tile, 11, 32, 512, 100)

  `SBB_BUFFER_WRAPPER(sbb_buffer_wrapper, 0)
  `SBB_BUFFER_WRAPPER(sbb_buffer_wrapper, 1)
  `SBB_BUFFER_WRAPPER(sbb_buffer_wrapper, 2)
  `SBB_BUFFER_WRAPPER(sbb_buffer_wrapper, 3)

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
  assign sbb_tx_data_i_p[1*(72-3)-1:0*(72-3)] = sbb_tx_data_o_p[2*(72-3)-1:1*(72-3)];  // comes from sbb1
  assign sbb_tx_data_i_n[1*(72-3)-1:0*(72-3)] = sbb_tx_data_o_n[2*(72-3)-1:1*(72-3)];  // comes from sbb1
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
  assign sbb_pmrd_local_p[2:0] = pmaddr_local_p[2:0];  // comes from tiles 2-0
  assign sbb_pmrd_local_n[2:0] = pmaddr_local_n[2:0];  // comes from tiles 2-0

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
  assign sbb_tx_data_i_p[2*(72-3)-1:1*(72-3)] = t_sbb_tx_data_p_i;  // comes from block input
  assign sbb_tx_data_i_n[2*(72-3)-1:1*(72-3)] = t_sbb_tx_data_n_i;  // comes from block input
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
  assign sbb_pmrd_local_p[5:3] = pmaddr_local_p[5:3];  // comes from tiles 5-3
  assign sbb_pmrd_local_n[5:3] = pmaddr_local_n[5:3];  // comes from tiles 5-3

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
  assign sbb_tx_data_i_p[3*(72-3)-1:2*(72-3)] = sbb_tx_data_o_p[4*(72-3)-1:3*(72-3)];  // comes from sbb3
  assign sbb_tx_data_i_n[3*(72-3)-1:2*(72-3)] = sbb_tx_data_o_n[4*(72-3)-1:3*(72-3)];  // comes from sbb3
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
  assign sbb_pmrd_local_p[8:6] = pmaddr_local_p[8:6];  // comes from tiles 8-6
  assign sbb_pmrd_local_n[8:6] = pmaddr_local_n[8:6];  // comes from tiles 8-6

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
  assign sbb_tx_data_i_p[4*(72-3)-1:3*(72-3)] = b_sbb_tx_data_p_i;  // comes from block input
  assign sbb_tx_data_i_n[4*(72-3)-1:3*(72-3)] = b_sbb_tx_data_n_i;  // comes from block input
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
  assign sbb_pmrd_local_p[11:9] = pmaddr_local_p[11:9];  // comes from tiles 1-9
  assign sbb_pmrd_local_n[11:9] = pmaddr_local_n[11:9];  // comes from tiles 1-9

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
  assign pmaddr_local_p = sbb_pmaddr_local_p;
  assign pmaddr_local_n = sbb_pmaddr_local_n;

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
  assign t_sbb_tx_data_p_o = sbb_tx_data_o_p[0];  // from sbb 0
  assign t_sbb_tx_data_n_o = sbb_tx_data_o_n[0];  // from sbb 0
  assign t_sbb_pmaddr_p_o = sbb_pmaddr_o_p[1];  // from sbb 1
  assign t_sbb_pmaddr_n_o = sbb_pmaddr_o_n[1];  // from sbb 1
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
  assign b_sbb_tx_data_p_o = sbb_tx_data_o_p[2];  // from sbb 2
  assign b_sbb_tx_data_n_o = sbb_tx_data_o_n[2];  // from sbb 2
  assign b_sbb_pmaddr_p_o = sbb_pmaddr_o_p[3];  // from sbb 3
  assign b_sbb_pmaddr_n_o = sbb_pmaddr_o_n[3];  // from sbb 3
  assign b_sbb_pmclk_p_o = sbb_pmclk_o_p[3];  // from sbb 3
  assign b_sbb_pmclk_n_o = sbb_pmclk_o_n[3];  // from sbb 3
  assign b_sbb_pmrstb_p_o = sbb_pmrstb_o_p[3];  // from sbb 3
  assign b_sbb_pmrstb_n_o = sbb_pmrstb_o_n[3];  // from sbb 3
  assign b_sbb_pmwr_p_o = sbb_pmwr_o_p[3];  // from sbb 3
  assign b_sbb_pmwr_n_o = sbb_pmwr_o_n[3];  // from sbb 3
  assign b_sbb_pmrd_p_o = sbb_pmrd_o_p[2];  // from sbb 2
  assign b_sbb_pmrd_n_o = sbb_pmrd_o_n[2];  // from sbb 2

endmodule
