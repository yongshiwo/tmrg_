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
 *
 *  original name: ePortRxGroup
 *
 *  History:
 *  2011/10/03 Paulo Moreira   : Created
 *  2011/10/25 Sandro Bonacini : Modified
 *  2015/06/26 Szymon Kulis    : Untriplicated
 *  2015/08/14 Szymon Kulis    : Modified for lpGBT
 *  2023/06/20 Piotr Dorosz    : Adapted for MOSAIX
 *  2023/09/28 Piotr Dorosz    : Moved phase generator outside line_receiver
 *  2024/01/11 Piotr Dorosz    : Removed phase aligner
 **/

module line_receiver (
    input         clk_40_i,
    input         clk_80_i,
    input         clk_160_i,
    input  [ 3:0] data_i,
    output [15:0] data_o,

    input        prbs_rst_i,
    input  [3:0] prbs_cnt_i,
    input  [3:0] prbs_on_i,
    output [3:0] prbs_error_o,
    output [3:0] prbs_valid_o
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default triplicate
  // tmrg do_not_triplicate data_i data_o
  // tmrg do_not_triplicate VDD VSS
  // tmrg do_not_triplicate clk_80_i clk_160_i clk_40_i
  // -------------------------------------------------------------------------- //

  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  // De-Serializer ------------------------------------------------------------------------------------------------------------------------------------------ //
  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  ePortRxDeSerializer de_serializer (
      .clk_40_i(clk_40_i),
      .clk_80_i(clk_80_i),
      .clk_160_i(clk_160_i),
      .data_i(data_i),
      .data_o(data_o)
  );

  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  // PRBS Checker ------------------------------------------------------------------------------------------------------------------------------------------- //
  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  genvar i;
  generate
    for (i = 0; i < 4; i = i + 1) begin : gen_prbs_check
      prbs_check prbs_check (
          .clk_i(clk_160_i),
          .rst_i(prbs_rst_i),
          .data_i(data_i[i]),
          .prbs_cnt_i(prbs_cnt_i),
          .prbs_on_i(prbs_on_i[i]),
          .prbs_valid_o(prbs_valid_o[i]),
          .prbs_error_o(prbs_error_o[i])
      );
    end
  endgenerate

endmodule
