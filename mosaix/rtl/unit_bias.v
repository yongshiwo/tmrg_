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

`timescale 1ps / 1ps
module unit_bias (
    input wire [7:0] tile_addr_i,
    input wire scclk_i,
    input wire scrst_i,
    input wire scwr_i,
    output wire scrd_o,
    inout wire imon_io,
    inout wire vmon_io,
    inout wire vref_io
);

  // slow control, carbon copy from mosaix_rtl/slow_control/rtl/gen/sc_tile_bias_endpoint_inst.svh
  wire [8:0] sc_tile_bias_address;
  wire [8:0] sc_tile_bias_bcast_address;
  wire sc_tile_bias_bcast_enable;
  wire sc_tile_bias_clk;
  wire sc_tile_bias_rst;
  wire sc_tile_bias_wr;
  wire sc_tile_bias_rd;
  wire cfg_rw_rw_1__f;
  wire cfg_rw_rw_2__f;
  wire cfg_rw_rw_3__f;
  wire cfg_rw_rw_4__f;
  wire cfg_rw_rw_5__f;
  wire cfg_rw_rw_6__f;
  wire cfg_rw_rw_7__f;
  wire cfg_rw_rw_8__f;
  wire [15:0] cfg_ro_ro_1__f;
  wire [15:0] cfg_ro_ro_2__f;
  wire [15:0] cfg_ro_ro_3__f;
  wire [15:0] cfg_ro_ro_4__f;
  wire [15:0] cfg_ro_ro_5__f;
  wire [15:0] cfg_ro_ro_6__f;
  wire [15:0] cfg_ro_ro_7__f;
  wire [15:0] cfg_ro_ro_8__f;

  sc_tile_bias_endpoint sc_tile_bias_endpoint (
      .cfg_rw_rw_1__f            (cfg_rw_rw_1__f),
      .cfg_rw_rw_2__f            (cfg_rw_rw_2__f),
      .cfg_rw_rw_3__f            (cfg_rw_rw_3__f),
      .cfg_rw_rw_4__f            (cfg_rw_rw_4__f),
      .cfg_rw_rw_5__f            (cfg_rw_rw_5__f),
      .cfg_rw_rw_6__f            (cfg_rw_rw_6__f),
      .cfg_rw_rw_7__f            (cfg_rw_rw_7__f),
      .cfg_rw_rw_8__f            (cfg_rw_rw_8__f),
      .cfg_ro_ro_1__f            (cfg_ro_ro_1__f),
      .cfg_ro_ro_2__f            (cfg_ro_ro_2__f),
      .cfg_ro_ro_3__f            (cfg_ro_ro_3__f),
      .cfg_ro_ro_4__f            (cfg_ro_ro_4__f),
      .cfg_ro_ro_5__f            (cfg_ro_ro_5__f),
      .cfg_ro_ro_6__f            (cfg_ro_ro_6__f),
      .cfg_ro_ro_7__f            (cfg_ro_ro_7__f),
      .cfg_ro_ro_8__f            (cfg_ro_ro_8__f),
      .slow_control_address      (sc_tile_bias_address),
      .slow_control_bcast_address(sc_tile_bias_bcast_address),
      .slow_control_bcast_enable (sc_tile_bias_bcast_enable),
      .slow_control_clk          (sc_tile_bias_clk),
      .slow_control_rst          (sc_tile_bias_rst),
      .slow_control_wr           (sc_tile_bias_wr),
      .slow_control_rd           (sc_tile_bias_rd)
  );

  assign sc_tile_bias_address       = {tile_addr_i, 1'b0};
  assign sc_tile_bias_bcast_address = {tile_addr_i, 1'b0};
  assign sc_tile_bias_bcast_enable  = 1'b1;
  assign sc_tile_bias_clk           = scclk_i;
  assign sc_tile_bias_rst           = scrst_i;
  assign sc_tile_bias_wr            = scwr_i;
  assign scrd_o                     = sc_tile_bias_rd;

  // unit bias macrocell
  unit_bias_analog_wrapper unit_bias_analog_wrapper_inst (
      .imon_io(imon_io),
      .vmon_io(vmon_io),
      .vref_io(vref_io)
  );

endmodule
