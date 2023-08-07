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

  // unit bias macrocell
  unit_bias_analog_wrapper unit_bias_analog_wrapper_inst (
      .imon_io(imon_io),
      .vmon_io(vmon_io),
      .vref_io(vref_io)
  );

  // unit bias slow control
  wire [8:0] sc_unit_bias_endpoint_address;
  assign sc_unit_bias_endpoint_address = {tile_addr_i, 1'b0};

  /* Waiting for Adi and Ioannis
  sc_unit_bias_endpoint sc_unit_bias_endpoint_inst (
    .slow_control_address(sc_unit_bias_endpoint_address), //{rsu(5b), top_bottom(1b), tile(2b), endpoint_id(1b)}
    .slow_control_bcast_address(),
    .slow_control_bcast_enable(1'b1),  //If 0 then endpoint doesn't participate in broadcast
    .slow_control_clk(scclk_i),
    .slow_control_rst(scrst_i),
    .slow_control_wr(scwr_i),
    .slow_control_rd(scrd_o)
  );
  */
  assign scrd_o = 0;

endmodule
