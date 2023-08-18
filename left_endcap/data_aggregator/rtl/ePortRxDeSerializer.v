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
 *  file: ePortRxDeSerializer.v
 *
 *  ePortRxDeSerializer
 *
 *  History:
 *  2011/09/28 Paulo Moreira   : Created
 *  2015/06/26 Szymon Kulis    : Untriplicated
 *  2015/06/26 Szymon Kulis    : Renamed ePortDeSerializer -> ePortRxDeSerializer
 *                               Modified for lpGBTX
 *  2015/06/20 Szymon Kulis    : Architecture changed. Clock gating added.
 *  2023/06/20 Piotr Dorosz    : Adapted for MOSAIX
 *
 **/

`timescale 1 ps / 1 ps

module ePortRxDeSerializer (
    // Input clocks:
    input clk_40_i,
    input clk_80_i,
    input clk_160_i,

    // Serial data inputs:
    input [3:0] phase_aligner_channels_i,

    // Parallel data output;
    output reg [15:0] data_o
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // tmrg triplicate data_o
  // tmrg triplicate clk_40_i
  // -------------------------------------------------------------------------- //

  // -------------------------------------------------------------------------------------------------------------------------------------------------- //
  // -------------------------------------------------------------------------------------------------------------------------------------------------- //
  // -------------------------------------------------------------------------------------------------------------------------------------------------- //
  wire [3:0] data_in = phase_aligner_channels_i;

  ///////////////////////////////////////////////////////////////////////////////
  reg  [3:0] des_160_next;

  always @* begin
    des_160_next = data_in[3:0];
  end

  reg [3:0] des_160_stage0;
  reg [3:0] des_160_stage1;
  reg [3:0] des_160_stage2;

  always @(posedge clk_160_i) des_160_stage0 <= #(2) des_160_next;
  always @* if (!clk_160_i) des_160_stage1 <= #(2) des_160_stage0;
  always @(negedge clk_160_i) des_160_stage2 <= #(2) des_160_stage1;

  ///////////////////////////////////////////////////////////////////////////////
  wire [7:0] des_80_next = {des_160_stage2, des_160_stage1};

  reg  [7:0] des_80_stage0;
  reg  [7:0] des_80_stage1;
  reg  [7:0] des_80_stage2;

  always @(posedge clk_80_i) des_80_stage0 <= #(2) des_80_next;
  always @* if (!clk_80_i) des_80_stage1 <= #(2) des_80_stage0;
  always @(negedge clk_80_i) des_80_stage2 <= #(2) des_80_stage1;

  ///////////////////////////////////////////////////////////////////////////////
  reg [15:0] des_40_next;  // = {des_80_ls_stage2,des_80_ls_stage1};

  always @* begin
    des_40_next[15:12] = {des_80_stage2[7], des_80_stage2[3], des_80_stage1[7], des_80_stage1[3]};
    des_40_next[11:8]  = {des_80_stage2[6], des_80_stage2[2], des_80_stage1[6], des_80_stage1[2]};
    des_40_next[7:4]   = {des_80_stage2[5], des_80_stage2[1], des_80_stage1[5], des_80_stage1[1]};
    des_40_next[3:0]   = {des_80_stage2[4], des_80_stage2[0], des_80_stage1[4], des_80_stage1[0]};
  end

  always @(posedge clk_40_i) data_o <= #(2) des_40_next;

  // synopsys translate_off
  // This initialization is required to avoid X'es in the very first
  // cycles after enabling the ePortRxGroup
  initial begin
    des_160_stage0 = $urandom;
    des_160_stage1 = $urandom;
    des_160_stage2 = $urandom;

    des_80_stage0  = $urandom;
    des_80_stage1  = $urandom;
    des_80_stage2  = $urandom;
  end
  // synopsys translate_on

endmodule
