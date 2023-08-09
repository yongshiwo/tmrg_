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
**  2023/08/03 Pedro Leitao    : Created power mngt unit                       *
**                                                                             *
********************************************************************************/

`timescale 1ps / 1ps
module pm_unit #(
    parameter SensorTileIndex = 0,
    parameter Top1Bottom0     = 1

) (
    input  wire [4:0] sbb_addr_p_i,  // static addr; this is quarter rsu address
    input  wire [4:0] sbb_addr_n_i,  // static addr; this is quarter rsu address
    output wire [7:0] tile_addr_o,

    input wire sbb_pmclk_p_i,  // power mngt
    input wire sbb_pmclk_n_i,  // power mngt
    input wire sbb_pmrstb_p_i,  // power mngt
    input wire sbb_pmrstb_n_i,  // power mngt
    input wire sbb_pmwr_p_i,  // power mngt
    input wire sbb_pmwr_n_i,  // power mngt
    output wire sbb_pmrd_p_o,  // power mngt
    output wire sbb_pmrd_n_o  // power mngt
);

  // wire definitions
  wire [4:0] sbb_addr;
  wire sbb_pmclk;
  wire sbb_pmrstb;
  wire sbb_pmwr;
  wire sbb_pmrd;

  // ////////////////////////////////////////////////////////////////
  // sbb-rx-interface
  // unsure if this will be macro, std-cell compatible, .., etc
  sbb_pm_interfaces sbb_pm_interfaces_inst (
      .sbb_addr_p_i(sbb_addr_p_i),
      .sbb_addr_n_i(sbb_addr_n_i),
      .sbb_addr_o(sbb_addr),
      .sbb_pmclk_p_i(sbb_pmclk_p_i),
      .sbb_pmclk_n_i(sbb_pmclk_n_i),
      .sbb_pmclk_o(sbb_pmclk),
      .sbb_pmrstb_p_i(sbb_pmrstb_p_i),
      .sbb_pmrstb_n_i(sbb_pmrstb_n_i),
      .sbb_pmrstb_o(sbb_pmrstb),
      .sbb_pmwr_p_i(sbb_pmwr_p_i),
      .sbb_pmwr_n_i(sbb_pmwr_n_i),
      .sbb_pmwr_o(sbb_pmwr),
      .sbb_pmrd_i(sbb_pmrd),
      .sbb_pmrd_p_o(sbb_pmrd_p_o),
      .sbb_pmrd_n_o(sbb_pmrd_n_o)
  );

  // ////////////////////////////////////////////////////////////////
  // unit tile address decoder
  // unsure if it will stay here, or it will move, so that this can become a macrocell
  sensor_tile_addr_decoder #(
      .Top1Bottom0(Top1Bottom0),
      .SensorTileIndex(SensorTileIndex)
  ) sensor_tile_addr_decoder_inst (
      .qrsu_addr_i(sbb_addr),
      .tile_addr_o(tile_addr_o)  // {rsu(5b), top_bottom(1b), tile(2b)}
  );

  // ////////////////////////////////////////////////////////////////
  // reset synchronizer
  // accepts async reset-low, generates sync-release reset high
  wire rst;
  reset_sync reset_sync_clk (
      .clk_i(sbb_pmclk),
      .async_reset_b_i(sbb_pmrstb),
      .sync_reset_o(rst)
  );

  // ////////////////////////////////////////////////////////////////
  // slow control - carbon copy from mosaix_rtl/slow_control/rtl/gen/pm_tile_endpoint_inst.svh
  `include "pm_tile_endpoint_inst.svh"

  assign pm_tile_address       = {tile_addr_o, 1'b0};
  assign pm_tile_bcast_address = {tile_addr_o, 1'b0};
  assign pm_tile_bcast_enable  = 1'b1;
  assign pm_tile_clk           = sbb_pmclk;
  assign pm_tile_rst           = rst;
  assign pm_tile_wr            = sbb_pmwr;
  assign sbb_pmrd              = pm_tile_rd;

  // power switches macrocell
  pm_power_switches_wrapper pm_power_switches_wrapper_inst ();

endmodule
