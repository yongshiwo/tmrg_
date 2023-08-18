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
 *  file: ePortRxReg.v
 *
 *  ePortRxReg
 *
 *  History:
 *  2011/10/18 Sandro Bonacini : Created
 *  2015/06/25 Szymon Kulis    : Untriplicated
 *  2015/10/07 Szymon Kulis    : Redesigned, name changed
 *  2020/02/02 Szymon Kulis    : TMR fixed, code cleanup
 *  2023/06/20 Piotr Dorosz    : Adapted for MOSAIX
 *
 **/

module ePortRxReg #(
    parameter WIDTH = 8
) (
    input              rst,           // synchronous reset
    input              clk,           // clock
    input  [WIDTH-1:0] in,            // data input
    input              load,          // load register
    output [WIDTH-1:0] out,           // memory value
    input  [WIDTH-1:0] default_value  // memory default value after reset
);
  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default triplicate
  // tmrg tmr_error false
  // -------------------------------------------------------------------------- //
  reg [WIDTH-1:0] mem;

  wire mem_tmr_error = 1'b0;
  wire [WIDTH-1:0] mem_voted = mem;

  wire load_combined = load | rst | mem_tmr_error;
  wire load_combined_voted = load_combined;

  wire clk_gated;
  reg enable_flop;

  always @(negedge clk) begin
    enable_flop <= load_combined_voted;
  end

  assign clk_gated = clk & enable_flop;

  reg  [WIDTH-1:0] mem_next;
  wire [WIDTH-1:0] mem_next_voted = mem_next;

  always @* begin
    if (rst) mem_next = default_value;
    else if (load) mem_next = in;
    else mem_next = mem_voted;
  end

  always @(posedge clk_gated) mem <= #1 mem_next_voted;

  assign out = mem_voted;
endmodule
