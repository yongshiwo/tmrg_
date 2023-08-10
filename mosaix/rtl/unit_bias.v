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
  `include "sc_tile_bias_endpoint_inst.svh"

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
