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

  clk_gate_cell gate40_preserve (
      .clk_i (clk_40_i),
      .en_i  (clk_40gate),
      .clkg_o(clk_40gated)
  );
  clk_gate_cell gate80_preserve (
      .clk_i (clk_80_i),
      .en_i  (clk_80gate),
      .clkg_o(clk_80gated)
  );
  clk_gate_cell gate160_preserve (
      .clk_i (clk_160_i),
      .en_i  (clk_160gate),
      .clkg_o(clk_160gated)
  );

  wire clk_40buf;
  wire clk_80buf;
  wire clk_160buf;

  buf_cell clkb40_preserve (
      .a_i(clk_40gated),
      .y_o(clk_40buf)
  );
  buf_cell clkb80_preserve (
      .a_i(clk_80gated),
      .y_o(clk_80buf)
  );
  buf_cell clkb160_preserve (
      .a_i(clk_160gated),
      .y_o(clk_160buf)
  );

  wire sampling_clock;

  buf_cell clksamplingbuf_preserve (
      .a_i(clk_160buf),
      .y_o(sampling_clock)
  );

  genvar chn;
  generate
    for (chn = 0; chn < 4; chn = chn + 1) begin : g_clkbuf
      clk_gate_cell samplingchn_preserve (
          .clk_i (sampling_clock),
          .en_i  (enable_channel[chn]),
          .clkg_o(sampling_clocks[chn])
      );
      clk_gate_cell resamplingchn_preserve (
          .clk_i (sampling_clock),
          .en_i  (enable_channel[chn]),
          .clkg_o(resampling_clocks[chn])
      );
    end
  endgenerate

  // -------------------------------------------------------------------------------------------------------------------------------------------------- //
  // Clock distribution for right hand side  ---------------------------------------------------------------------------------------------------------- //
  // -------------------------------------------------------------------------------------------------------------------------------------------------- //

  wire clk_40del, clk_80del, clk_160del;

  buf_cell clk_40del0_preserve (
      .a_i(clk_40buf),
      .y_o(clk_40del)
  );
  buf_cell clk_80del1_preserve (
      .a_i(clk_80buf),
      .y_o(clk_80del)
  );
  buf_cell clk_160del1_preserve (
      .a_i(clk_160buf),
      .y_o(clk_160del)
  );

  generate
    for (chn = 0; chn < 4; chn = chn + 1) begin : g_edgebuf
      clk_gate_cell edge_clk_chn_preserve (
          .clk_i (clk_40del),
          .en_i  (enable_edge_clock[chn]),
          .clkg_o(edge_clock[chn])
      );
    end
  endgenerate

  assign clk_40_des_o  = clk_40fsm_i;
  assign clk_80_des_o  = clk_80del;
  assign clk_160_des_o = clk_160del;

endmodule

module clk_gate_cell (
    input  wire clk_i,
    input  wire en_i,
    output wire clkg_o
);

  reg enable_flop;

  always @(negedge clk_i) begin
    enable_flop <= #1 en_i;
  end
  assign clkg_o = clk_i & enable_flop;

endmodule

module buf_cell (
    input  wire a_i,
    output wire y_o
);

  reg y_tmp;

  always @(*) begin
    y_tmp <= #100 a_i;
  end
  assign y_o = y_tmp;

endmodule
