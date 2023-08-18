/** ****************************************************************************
 *  lpGBTX ePortRx                                                             *
 *  Copyright (C) 2011-2016 GBTX Team, CERN                                    *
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
 *******************************************************************************
 *
 *  file: ePortRxClockSelectionLogic.v
 *
 *  ePortRxClockSelectionLogic
 *
 *  History:
 *  2011/09/28 Paulo Moreira   : Created
 *  2015/06/26 Szymon Kulis    : Untriplicated
 *  2015/08/14 Szymon Kulis    : Modified for lpGBT
 *  2020/02/02 Szymon Kulis    : Completly rewritten for lpGBTv1
 *  2023/06/20 Piotr Dorosz    : Adapted for MOSAIX
 *
 **/

module ePortRxClockSelectionLogic (
    // Clock inputs
    input clk_40_i,
    input clk_40fsm_i,
    input clk_80_i,
    input clk_160_i,

    // Control inputs
    input       enable_group,
    input [3:0] enable_channel,
    input [3:0] enable_edge_clock,

    // Clock outputs
    output [3:0] sampling_clocks,
    output [3:0] resampling_clocks,
    output [3:0] edge_clock,

    // clocks to deserializer
    output clk_40_des_o,
    output clk_80_des_o,
    output clk_160_des_o
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // -------------------------------------------------------------------------- //
  // tmrg triplicate enable_group
  // tmrg triplicate enable_channel
  // tmrg triplicate clk_40_des_o
  // tmrg triplicate clk_40fsm_i
  // tmrg triplicate enable_edge_clock
  // -------------------------------------------------------------------------------------------------------------------------------------------------- //
  // Global clock gating ------------------------------------------------------------------------------------------------------------------------------ //
  // -------------------------------------------------------------------------------------------------------------------------------------------------- //

  // tmrg triplicate clk_160gate clk_40gate
  wire clk_40gated;
  wire clk_80gated;
  wire clk_160gated;

  wire clk_40gate = enable_group;
  wire clk_80gate = enable_group;
  wire clk_160gate = enable_group;

  S2CGCLRD1 gate40_preserve (
      .CK (clk_40_i),
      .E  (clk_40gate),
      .GCK(clk_40gated)
  );
  S2CGCLRD1 gate80_preserve (
      .CK (clk_80_i),
      .E  (clk_80gate),
      .GCK(clk_80gated)
  );
  S2CGCLRD1 gate160_preserve (
      .CK (clk_160_i),
      .E  (clk_160gate),
      .GCK(clk_160gated)
  );

  wire clk_40buf;
  wire clk_80buf;
  wire clk_160buf;

  S2CCLKBUFD16 clkb40_preserve (
      .A(clk_40gated),
      .Y(clk_40buf)
  );
  S2CCLKBUFD16 clkb80_preserve (
      .A(clk_80gated),
      .Y(clk_80buf)
  );
  S2CCLKBUFD16 clkb160_preserve (
      .A(clk_160gated),
      .Y(clk_160buf)
  );

  wire sampling_clock;

  S2CCLKBUFD16 clksamplingbuf_preserve (
      .A(clk_160buf),
      .Y(sampling_clock)
  );


  genvar chn;
  generate
    for (chn = 0; chn < 4; chn = chn + 1) begin : g_clkbuf
      S2CGCLRD4 samplingchn_preserve (
          .CK (sampling_clock),
          .E  (enable_channel[chn]),
          .GCK(sampling_clocks[chn])
      );
      S2CGCLRD4 resamplingchn_preserve (
          .CK (sampling_clock),
          .E  (enable_channel[chn]),
          .GCK(resampling_clocks[chn])
      );
    end
  endgenerate

  // -------------------------------------------------------------------------------------------------------------------------------------------------- //
  // Clock distribution for right hand side  ---------------------------------------------------------------------------------------------------------- //
  // -------------------------------------------------------------------------------------------------------------------------------------------------- //

  wire clk_40del, clk_80del, clk_160del;

  S2CCLKBUFD16 clk_40del0_preserve (
      .A(clk_40buf),
      .Y(clk_40del)
  );
  S2CCLKBUFD4 clk_80del1_preserve (
      .A(clk_80buf),
      .Y(clk_80del)
  );
  S2CCLKBUFD4 clk_160del1_preserve (
      .A(clk_160buf),
      .Y(clk_160del)
  );

  generate
    for (chn = 0; chn < 4; chn = chn + 1) begin : g_edgebuf
      S2CGCLRD4 edge_clk_chn_preserve (
          .CK (clk_40del),
          .E  (enable_edge_clock[chn]),
          .GCK(edge_clock[chn])
      );
    end
  endgenerate

  assign clk_40_des_o  = clk_40fsm_i;
  assign clk_80_des_o  = clk_80del;
  assign clk_160_des_o = clk_160del;

endmodule
