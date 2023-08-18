
/** ****************************************************************************
 *  lpGBTX                                                                     *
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
 *  file: upLinkFECEncoder.v
 *
 *  upLinkFECEncoder
 *
 *  Control flags :

 *  drMode:
 *    0 - 5.12  Gbps
 *    1 - 10.24 Gbps
 *
 *  History:
 *  2016/05/30 Szymon Kulis    : Created
 *  2016/10/19 Jose Fonseca    : Updated
 *  2023/04/27 Pedro Leitao    : Modified for ER2 stitched chip
 *  2023/05/26 Pedro Leitao    : Removed tx_data_rate, forced to 5GFEC12
 *  2023/07/04 Piotr Dorosz    : Tailored dataFec12 size to 5GFEC12
 *
 **/

module upLinkFECEncoder (
    // input data:
    input [101:0] dataFec12,

    // output FEC codes:
    output [23:0] fec12
);
  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg do_not_touch
  // -------------------------------------------------------------------------- //

  // -----------------------------------------------------------------------------
  // ---------------------  FEC 12 Encoders --------------------------------------
  // -----------------------------------------------------------------------------

  wire [51:0] FEC12virtFrame_C0;
  wire [51:0] FEC12virtFrame_C1;
  wire [51:0] FEC12virtFrame_C2;

  assign FEC12virtFrame_C0 = {16'd0, dataFec12[67:66], dataFec12[33:0]};
  assign FEC12virtFrame_C1 = {18'd0, dataFec12[101:100], dataFec12[65:34]};
  assign FEC12virtFrame_C2 = {20'd0, dataFec12[99:68]};

  rs_encoder_N15K13 FEC12_C0 (
      .msg(FEC12virtFrame_C0),
      .parity(fec12[7:0])
  );

  rs_encoder_N15K13 FEC12_C1 (
      .msg(FEC12virtFrame_C1),
      .parity(fec12[15:8])
  );

  rs_encoder_N15K13 FEC12_C2 (
      .msg(FEC12virtFrame_C2),
      .parity(fec12[23:16])
  );

endmodule
