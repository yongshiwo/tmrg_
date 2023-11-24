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
 *                                                                             *
 ******************************************************************************/



module sbb_buffer_wrapper (
    input wire [4:0] sbb_addr_p_i,  // static addr,     from the sbb on the left
    input wire [4:0] sbb_addr_n_i,  // static addr,     from the sbb on the left
    output wire [4:0] sbb_addr_p_o,  // static addr + 1, to the sbb on the right
    output wire [4:0] sbb_addr_n_o,  // static addr + 1, to the sbb on the right
    output wire [4:0][2:0] sbb_addr_local_p_o,  // static addr + 1
    output wire [4:0][2:0] sbb_addr_local_n_o,  // static addr + 1

    input  wire       sbb_clk_p_i,        // 160 MHz clock, from the sbb on the left
    input  wire       sbb_clk_n_i,        // 160 MHz clock, from the sbb on the left
    output wire       sbb_clk_p_o,        // 160 MHz clock, to the sbb on the right
    output wire       sbb_clk_n_o,        // 160 MHz clock, to the sbb on the right
    output wire [2:0] sbb_clk_local_p_o,  // 160 MHz clock, to each tile
    output wire [2:0] sbb_clk_local_n_o,  // 160 MHz clock, to each tile

    input  wire       sbb_rst_bar_p_i,        // quasi-static, reset bar, from the sbb on the left
    input  wire       sbb_rst_bar_n_i,        // quasi-static, reset bar, from the sbb on the left
    output wire       sbb_rst_bar_p_o,        // quasi-static, reset bar, to the sbb on the right
    output wire       sbb_rst_bar_n_o,        // quasi-static, reset bar, to the sbb on the right
    output wire [2:0] sbb_rst_bar_local_p_o,  // quasi-static, reset bar, to each tile
    output wire [2:0] sbb_rst_bar_local_n_o,  // quasi-static, reset bar, to each tile

    input wire sbb_sync_p_i,  // very slow clock (>1us), async, from the sbb on the left
    input wire sbb_sync_n_i,  // very slow clock (>1us), async, from the sbb on the left
    output wire sbb_sync_p_o,  // very slow clock (>1us), async, to the sbb on the right
    output wire sbb_sync_n_o,  // very slow clock (>1us), async, to the sbb on the right
    output wire [2:0] sbb_sync_local_p_o,  // very slow clock (>1us), async, to each tile
    output wire [2:0] sbb_sync_local_n_o,  // very slow clock (>1us), async, to each tile

    input wire sbb_scwr_p_i,  // slow control write, 2.5 Mbps, from the sbb on the left
    input wire sbb_scwr_n_i,  // slow control write, 2.5 Mbps, from the sbb on the left
    output wire sbb_scwr_p_o,  // slow control write, 2.5 Mbps, to the sbb on the right
    output wire sbb_scwr_n_o,  // slow control write, 2.5 Mbps, to the sbb on the right
    output wire [2:0] sbb_scwr_local_p_o,  // slow control write, 2.5 Mbps, to each tile
    output wire [2:0] sbb_scwr_local_n_o,  // slow control write, 2.5 Mbps, to each tile

    output wire       sbb_scrd_p_o,        // slow control write, to the sbb on the left
    output wire       sbb_scrd_n_o,        // slow control write, to the sbb on the left
    input  wire       sbb_scrd_p_i,        // slow control write, from the sbb on the right
    input  wire       sbb_scrd_n_i,        // slow control write, from the sbb on the right
    input  wire [2:0] sbb_scrd_local_p_i,  // slow control read, from each tile
    input  wire [2:0] sbb_scrd_local_n_i,  // slow control read, from each tile

    output wire [71:0] sbb_tx_data_p_o,        // 72x 160Mbps link, to the sbb on the left
    output wire [71:0] sbb_tx_data_n_o,        // 72x 160Mbps link, to the sbb on the left
    input  wire [71:0] sbb_tx_data_p_i,        // 72x160Mbps link, from the sbb on the right
    input  wire [71:0] sbb_tx_data_n_i,        // 72x160Mbps link, from the sbb on the right
    input  wire [ 2:0] sbb_tx_data_local_p_i,  // 160Mbps link, from each tile
    input  wire [ 2:0] sbb_tx_data_local_n_i,  // 160Mbps link, from each tile

    input wire [7:0] cfg_i  // configuration bits from pm-sc
);

  // start of model
  // forwarding of signals
  assign sbb_clk_p_o = sbb_clk_p_i;
  assign sbb_clk_n_o = sbb_clk_n_i;
  assign sbb_clk_local_p_o = {3{sbb_clk_p_i}};
  assign sbb_clk_local_n_o = {3{sbb_clk_n_i}};

  assign sbb_rst_bar_p_o = sbb_rst_bar_p_i;
  assign sbb_rst_bar_n_o = sbb_rst_bar_n_i;
  assign sbb_rst_bar_local_p_o = {3{sbb_rst_bar_p_i}};
  assign sbb_rst_bar_local_n_o = {3{sbb_rst_bar_n_i}};

  assign sbb_sync_p_o = sbb_sync_p_i;
  assign sbb_sync_n_o = sbb_sync_n_i;
  assign sbb_sync_local_p_o = {3{sbb_sync_p_i}};
  assign sbb_sync_local_n_o = {3{sbb_sync_n_i}};

  assign sbb_scwr_p_o = sbb_scwr_p_i;
  assign sbb_scwr_n_o = sbb_scwr_n_i;
  assign sbb_scwr_local_p_o = {3{sbb_scwr_p_i}};
  assign sbb_scwr_local_n_o = {3{sbb_scwr_n_i}};

  assign sbb_scrd_p_o = sbb_scrd_p_i | (|sbb_scrd_local_p_i);
  assign sbb_scrd_n_o = sbb_scrd_n_i | (|sbb_scrd_local_n_i);

  // enable drivers depending on the addr
  // as the address changes, we will require less drivers
  wire [ 4:0] sbb_addr;
  reg  [71:0] tx_data_enable;
  wire [71:0] tx_data;

  always @* begin
    tx_data_enable = ~0;

    /*
        if(sbb_addr >= 1) tx_data_enable[71:69] = 3'd0;
        if(sbb_addr >= 2) tx_data_enable[68:66] = 3'd0;
        if(sbb_addr >= 3) tx_data_enable[65:63] = 3'd0;
        */

    for (integer addr = 24; addr >= 0; addr = addr - 1) begin
      if (sbb_addr > addr) tx_data_enable[72-3*sbb_addr-:3] = 3'd0;
    end

  end

  assign tx_data = sbb_tx_data_p_i[72-3-1:0] & tx_data_enable;
  assign sbb_tx_data_p_o = {sbb_tx_data_p_i, sbb_tx_data_local_p_i};
  assign sbb_tx_data_n_o = {~sbb_tx_data_p_i, sbb_tx_data_local_n_i};

  // address incrementer; should it be its own block?
  assign sbb_addr = sbb_addr_p_i + 1;
  assign sbb_addr_p_o = sbb_addr;
  assign sbb_addr_n_o = ~sbb_addr;
  assign sbb_addr_local_p_o = {3{sbb_addr}};
  assign sbb_addr_local_n_o = {3{~sbb_addr}};

  // end of model
endmodule
