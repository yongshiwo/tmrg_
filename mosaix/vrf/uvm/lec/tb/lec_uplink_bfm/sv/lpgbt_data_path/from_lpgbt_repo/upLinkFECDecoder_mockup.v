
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
 *  file: upLinkFECDecoder.v
 *
 *  upLinkFECDecoder
 *
 *  Control flags :

 *  drMode:
 *    '0' - 5.12  Gbps
 *    '1' - 10.24 Gbps
 *
 *  History:
 *  2016/10/27 Jose Fonseca : Created
 *
 **/

module upLinkFECDecoder_mockup(
  // input data:
  input [233:0]  dataFec5,
  input [205:0]  dataFec12,
  input [19:0]  fec5,
  input [47:0]  fec12,

  // Control flag
  input drMode,

  // output decoded message
  output [233:0] DECODED_dataFec5,
  output [205:0] DECODED_dataFec12
);

// -----------------------------------------------------------------------------
// ---------------------  FEC 5 Encoders  --------------------------------------
// -----------------------------------------------------------------------------

  // wire [144:0] FEC5virtFrame_C0 = {29'b0, dataFec5[115:0]};
  // wire [144:0] FEC5virtFrame_C1 = {29'b0, dataFec5[115:0]};

  wire [144:0] FEC5virtFrame_C0;
  wire [144:0] FEC5virtFrame_C1;
  wire [144:0] FEC5decFrame_C0;
  wire [144:0] FEC5decFrame_C1;

  assign FEC5virtFrame_C0 = (drMode) ? {26'd0, dataFec5[233:232], dataFec5[116:0]} : {29'd0, dataFec5[115:0]};
  assign FEC5virtFrame_C1 = {29'd0, dataFec5[231:117]};


  rs_decoder_N31K29_mockup FEC5_C0 ({fec5[9:0], FEC5virtFrame_C0}, ,FEC5decFrame_C0);
  rs_decoder_N31K29_mockup FEC5_C1 ({fec5[19:10], FEC5virtFrame_C1}, ,FEC5decFrame_C1);

  assign DECODED_dataFec5 = (drMode) ? {FEC5decFrame_C0[118:117], FEC5decFrame_C1[114:0], FEC5decFrame_C0[116:0]} : {118'd0, FEC5decFrame_C0[115:0]};

// -----------------------------------------------------------------------------
// ---------------------  FEC 12 Encoders --------------------------------------
// -----------------------------------------------------------------------------

  wire [51:0] FEC12virtFrame_C0;
  wire [51:0] FEC12virtFrame_C1;
  wire [51:0] FEC12virtFrame_C2;
  wire [51:0] FEC12virtFrame_C3;
  wire [51:0] FEC12virtFrame_C4;
  wire [51:0] FEC12virtFrame_C5;
  wire [51:0] FEC12decFrame_C0;
  wire [51:0] FEC12decFrame_C1;
  wire [51:0] FEC12decFrame_C2;
  wire [51:0] FEC12decFrame_C3;
  wire [51:0] FEC12decFrame_C4;
  wire [51:0] FEC12decFrame_C5;

  assign FEC12virtFrame_C0 = (drMode) ? {16'd0, dataFec12[135:134], dataFec12[33:0]}   : {16'd0, dataFec12[67:66], dataFec12[33:0]};
  assign FEC12virtFrame_C1 = (drMode) ? {16'd0, dataFec12[169:168], dataFec12[67:34]}  : {18'd0, dataFec12[101:100], dataFec12[65:34]};
  assign FEC12virtFrame_C2 = (drMode) ? {16'd0, dataFec12[203:202], dataFec12[101:68]} : {20'd0, dataFec12[99:68]};
  assign FEC12virtFrame_C3 = {18'd0, dataFec12[205:204], dataFec12[133:102]};
  assign FEC12virtFrame_C4 = {20'd0, dataFec12[167:136]};
  assign FEC12virtFrame_C5 = {20'd0, dataFec12[201:170]};

  rs_decoder_N15K13_mockup FEC12_C0 ({fec12[7:0],   FEC12virtFrame_C0}, , FEC12decFrame_C0);
  rs_decoder_N15K13_mockup FEC12_C1 ({fec12[15:8],  FEC12virtFrame_C1}, , FEC12decFrame_C1);
  rs_decoder_N15K13_mockup FEC12_C2 ({fec12[23:16], FEC12virtFrame_C2}, , FEC12decFrame_C2);
  rs_decoder_N15K13_mockup FEC12_C3 ({fec12[31:24], FEC12virtFrame_C3}, , FEC12decFrame_C3);
  rs_decoder_N15K13_mockup FEC12_C4 ({fec12[39:32], FEC12virtFrame_C4}, , FEC12decFrame_C4);
  rs_decoder_N15K13_mockup FEC12_C5 ({fec12[47:40], FEC12virtFrame_C5}, , FEC12decFrame_C5);

  assign DECODED_dataFec12 = (drMode) ? {FEC12decFrame_C3[33:32], FEC12decFrame_C2[35:34], FEC12decFrame_C5[31:0], FEC12decFrame_C1[35:34], FEC12decFrame_C4[31:0], FEC12decFrame_C0[35:34], FEC12decFrame_C3[31:0], FEC12decFrame_C2[33:0], FEC12decFrame_C1[33:0], FEC12decFrame_C0[33:0]}: {FEC12decFrame_C1[33:32], FEC12decFrame_C2[31:0], FEC12decFrame_C0[35:34], FEC12decFrame_C1[31:0], FEC12decFrame_C0[33:0]};

endmodule

