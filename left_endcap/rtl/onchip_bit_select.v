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
**  2023/11/20 Piotr Dorosz    : Created                                       *
**                                                                             *
********************************************************************************/

module onchip_bit_select (

    input [95:0] data_raw0_i,
    input [95:0] data_raw1_i,
    input [95:0] data_raw2_i,
    input [95:0] data_raw3_i,
    input [95:0] data_raw4_i,
    input [95:0] data_raw5_i,

    input mux_80Mbs_2bit_i,
    input [1:0] mux_40Mbs_1bit_i,
    input onchip_speed_mode_i,

    output [95:0] data_grouped_part1_o,
    output [95:0] data_grouped_part2_o,
    output [95:0] data_grouped_part3_o
);


  wire [47:0] data_80Mbs_raw0;
  wire [47:0] data_80Mbs_raw1;
  wire [47:0] data_80Mbs_raw2;
  wire [47:0] data_80Mbs_raw3;
  wire [47:0] data_80Mbs_raw4;
  wire [47:0] data_80Mbs_raw5;
  wire [23:0] data_40Mbs_raw0;
  wire [23:0] data_40Mbs_raw1;
  wire [23:0] data_40Mbs_raw2;
  wire [23:0] data_40Mbs_raw3;
  wire [23:0] data_40Mbs_raw4;
  wire [23:0] data_40Mbs_raw5;

  /******** 80Mb/s on-chip speed mode ********/
  assign data_80Mbs_raw0 =
mux_80Mbs_2bit_i ?
{ data_raw0_i[95:94], data_raw0_i[91:90], data_raw0_i[87:86], data_raw0_i[83:82],
    data_raw0_i[79:78], data_raw0_i[75:74], data_raw0_i[71:70], data_raw0_i[67:66],
    data_raw0_i[63:62], data_raw0_i[59:58], data_raw0_i[55:54], data_raw0_i[51:50],
    data_raw0_i[47:46], data_raw0_i[43:42], data_raw0_i[39:38], data_raw0_i[35:34],
    data_raw0_i[31:30], data_raw0_i[27:26], data_raw0_i[23:22], data_raw0_i[19:18],
    data_raw0_i[15:14], data_raw0_i[11:10], data_raw0_i[7:6], data_raw0_i[3:2] } :
{ data_raw0_i[93:92], data_raw0_i[89:88], data_raw0_i[85:84], data_raw0_i[81:80],
    data_raw0_i[77:76], data_raw0_i[73:72], data_raw0_i[69:68], data_raw0_i[65:64],
    data_raw0_i[61:60], data_raw0_i[57:56], data_raw0_i[53:52], data_raw0_i[49:48],
    data_raw0_i[45:44], data_raw0_i[41:40], data_raw0_i[37:36], data_raw0_i[33:32],
    data_raw0_i[29:28], data_raw0_i[25:24], data_raw0_i[21:20], data_raw0_i[17:16],
    data_raw0_i[13:12], data_raw0_i[9:8], data_raw0_i[5:4], data_raw0_i[1:0] };

  assign data_80Mbs_raw1 =
mux_80Mbs_2bit_i ?
{ data_raw1_i[95:94], data_raw1_i[91:90], data_raw1_i[87:86], data_raw1_i[83:82],
    data_raw1_i[79:78], data_raw1_i[75:74], data_raw1_i[71:70], data_raw1_i[67:66],
    data_raw1_i[63:62], data_raw1_i[59:58], data_raw1_i[55:54], data_raw1_i[51:50],
    data_raw1_i[47:46], data_raw1_i[43:42], data_raw1_i[39:38], data_raw1_i[35:34],
    data_raw1_i[31:30], data_raw1_i[27:26], data_raw1_i[23:22], data_raw1_i[19:18],
    data_raw1_i[15:14], data_raw1_i[11:10], data_raw1_i[7:6], data_raw1_i[3:2] } :
{ data_raw1_i[93:92], data_raw1_i[89:88], data_raw1_i[85:84], data_raw1_i[81:80],
    data_raw1_i[77:76], data_raw1_i[73:72], data_raw1_i[69:68], data_raw1_i[65:64],
    data_raw1_i[61:60], data_raw1_i[57:56], data_raw1_i[53:52], data_raw1_i[49:48],
    data_raw1_i[45:44], data_raw1_i[41:40], data_raw1_i[37:36], data_raw1_i[33:32],
    data_raw1_i[29:28], data_raw1_i[25:24], data_raw1_i[21:20], data_raw1_i[17:16],
    data_raw1_i[13:12], data_raw1_i[9:8], data_raw1_i[5:4], data_raw1_i[1:0] };

  assign data_80Mbs_raw2 =
mux_80Mbs_2bit_i ?
{ data_raw2_i[95:94], data_raw2_i[91:90], data_raw2_i[87:86], data_raw2_i[83:82],
    data_raw2_i[79:78], data_raw2_i[75:74], data_raw2_i[71:70], data_raw2_i[67:66],
    data_raw2_i[63:62], data_raw2_i[59:58], data_raw2_i[55:54], data_raw2_i[51:50],
    data_raw2_i[47:46], data_raw2_i[43:42], data_raw2_i[39:38], data_raw2_i[35:34],
    data_raw2_i[31:30], data_raw2_i[27:26], data_raw2_i[23:22], data_raw2_i[19:18],
    data_raw2_i[15:14], data_raw2_i[11:10], data_raw2_i[7:6], data_raw2_i[3:2] } :
{ data_raw2_i[93:92], data_raw2_i[89:88], data_raw2_i[85:84], data_raw2_i[81:80],
    data_raw2_i[77:76], data_raw2_i[73:72], data_raw2_i[69:68], data_raw2_i[65:64],
    data_raw2_i[61:60], data_raw2_i[57:56], data_raw2_i[53:52], data_raw2_i[49:48],
    data_raw2_i[45:44], data_raw2_i[41:40], data_raw2_i[37:36], data_raw2_i[33:32],
    data_raw2_i[29:28], data_raw2_i[25:24], data_raw2_i[21:20], data_raw2_i[17:16],
    data_raw2_i[13:12], data_raw2_i[9:8], data_raw2_i[5:4], data_raw2_i[1:0] };

  assign data_80Mbs_raw3 =
mux_80Mbs_2bit_i ?
{ data_raw3_i[95:94], data_raw3_i[91:90], data_raw3_i[87:86], data_raw3_i[83:82],
    data_raw3_i[79:78], data_raw3_i[75:74], data_raw3_i[71:70], data_raw3_i[67:66],
    data_raw3_i[63:62], data_raw3_i[59:58], data_raw3_i[55:54], data_raw3_i[51:50],
    data_raw3_i[47:46], data_raw3_i[43:42], data_raw3_i[39:38], data_raw3_i[35:34],
    data_raw3_i[31:30], data_raw3_i[27:26], data_raw3_i[23:22], data_raw3_i[19:18],
    data_raw3_i[15:14], data_raw3_i[11:10], data_raw3_i[7:6], data_raw3_i[3:2] } :
{ data_raw3_i[93:92], data_raw3_i[89:88], data_raw3_i[85:84], data_raw3_i[81:80],
    data_raw3_i[77:76], data_raw3_i[73:72], data_raw3_i[69:68], data_raw3_i[65:64],
    data_raw3_i[61:60], data_raw3_i[57:56], data_raw3_i[53:52], data_raw3_i[49:48],
    data_raw3_i[45:44], data_raw3_i[41:40], data_raw3_i[37:36], data_raw3_i[33:32],
    data_raw3_i[29:28], data_raw3_i[25:24], data_raw3_i[21:20], data_raw3_i[17:16],
    data_raw3_i[13:12], data_raw3_i[9:8], data_raw3_i[5:4], data_raw3_i[1:0] };

  assign data_80Mbs_raw4 =
mux_80Mbs_2bit_i ?
{ data_raw4_i[95:94], data_raw4_i[91:90], data_raw4_i[87:86], data_raw4_i[83:82],
    data_raw4_i[79:78], data_raw4_i[75:74], data_raw4_i[71:70], data_raw4_i[67:66],
    data_raw4_i[63:62], data_raw4_i[59:58], data_raw4_i[55:54], data_raw4_i[51:50],
    data_raw4_i[47:46], data_raw4_i[43:42], data_raw4_i[39:38], data_raw4_i[35:34],
    data_raw4_i[31:30], data_raw4_i[27:26], data_raw4_i[23:22], data_raw4_i[19:18],
    data_raw4_i[15:14], data_raw4_i[11:10], data_raw4_i[7:6], data_raw4_i[3:2] } :
{ data_raw4_i[93:92], data_raw4_i[89:88], data_raw4_i[85:84], data_raw4_i[81:80],
    data_raw4_i[77:76], data_raw4_i[73:72], data_raw4_i[69:68], data_raw4_i[65:64],
    data_raw4_i[61:60], data_raw4_i[57:56], data_raw4_i[53:52], data_raw4_i[49:48],
    data_raw4_i[45:44], data_raw4_i[41:40], data_raw4_i[37:36], data_raw4_i[33:32],
    data_raw4_i[29:28], data_raw4_i[25:24], data_raw4_i[21:20], data_raw4_i[17:16],
    data_raw4_i[13:12], data_raw4_i[9:8], data_raw4_i[5:4], data_raw4_i[1:0] };

  assign data_80Mbs_raw5 =
mux_80Mbs_2bit_i ?
{ data_raw5_i[95:94], data_raw5_i[91:90], data_raw5_i[87:86], data_raw5_i[83:82],
    data_raw5_i[79:78], data_raw5_i[75:74], data_raw5_i[71:70], data_raw5_i[67:66],
    data_raw5_i[63:62], data_raw5_i[59:58], data_raw5_i[55:54], data_raw5_i[51:50],
    data_raw5_i[47:46], data_raw5_i[43:42], data_raw5_i[39:38], data_raw5_i[35:34],
    data_raw5_i[31:30], data_raw5_i[27:26], data_raw5_i[23:22], data_raw5_i[19:18],
    data_raw5_i[15:14], data_raw5_i[11:10], data_raw5_i[7:6], data_raw5_i[3:2] } :
{ data_raw5_i[93:92], data_raw5_i[89:88], data_raw5_i[85:84], data_raw5_i[81:80],
    data_raw5_i[77:76], data_raw5_i[73:72], data_raw5_i[69:68], data_raw5_i[65:64],
    data_raw5_i[61:60], data_raw5_i[57:56], data_raw5_i[53:52], data_raw5_i[49:48],
    data_raw5_i[45:44], data_raw5_i[41:40], data_raw5_i[37:36], data_raw5_i[33:32],
    data_raw5_i[29:28], data_raw5_i[25:24], data_raw5_i[21:20], data_raw5_i[17:16],
    data_raw5_i[13:12], data_raw5_i[9:8], data_raw5_i[5:4], data_raw5_i[1:0] };

  /******** 40Mb/s on-chip speed mode ********/
  assign data_40Mbs_raw0 =
    mux_40Mbs_1bit_i == 3 ?
    { data_raw0_i[95], data_raw0_i[91], data_raw0_i[87], data_raw0_i[83],
      data_raw0_i[79], data_raw0_i[75], data_raw0_i[71], data_raw0_i[67],
      data_raw0_i[63], data_raw0_i[59], data_raw0_i[55], data_raw0_i[51],
      data_raw0_i[47], data_raw0_i[43], data_raw0_i[39], data_raw0_i[35],
      data_raw0_i[31], data_raw0_i[27], data_raw0_i[23], data_raw0_i[19],
      data_raw0_i[15], data_raw0_i[11], data_raw0_i[7], data_raw0_i[3]} :
    mux_40Mbs_1bit_i == 2 ?
    { data_raw0_i[94], data_raw0_i[90], data_raw0_i[86], data_raw0_i[82],
      data_raw0_i[78], data_raw0_i[74], data_raw0_i[70], data_raw0_i[66],
      data_raw0_i[62], data_raw0_i[58], data_raw0_i[54], data_raw0_i[50],
      data_raw0_i[46], data_raw0_i[42], data_raw0_i[38], data_raw0_i[34],
      data_raw0_i[30], data_raw0_i[26], data_raw0_i[22], data_raw0_i[18],
      data_raw0_i[14], data_raw0_i[10], data_raw0_i[6], data_raw0_i[2]} :
    mux_40Mbs_1bit_i == 1 ?
    { data_raw0_i[93], data_raw0_i[89], data_raw0_i[85], data_raw0_i[81],
      data_raw0_i[77], data_raw0_i[73], data_raw0_i[69], data_raw0_i[65],
      data_raw0_i[61], data_raw0_i[57], data_raw0_i[53], data_raw0_i[49],
      data_raw0_i[45], data_raw0_i[41], data_raw0_i[37], data_raw0_i[33],
      data_raw0_i[29], data_raw0_i[25], data_raw0_i[21], data_raw0_i[17],
      data_raw0_i[13], data_raw0_i[9], data_raw0_i[5], data_raw0_i[1]} :
    { data_raw0_i[92], data_raw0_i[88], data_raw0_i[84], data_raw0_i[80],
      data_raw0_i[76], data_raw0_i[72], data_raw0_i[68], data_raw0_i[64],
      data_raw0_i[60], data_raw0_i[56], data_raw0_i[52], data_raw0_i[48],
      data_raw0_i[44], data_raw0_i[40], data_raw0_i[36], data_raw0_i[32],
      data_raw0_i[28], data_raw0_i[24], data_raw0_i[20], data_raw0_i[16],
      data_raw0_i[12], data_raw0_i[8], data_raw0_i[4], data_raw0_i[0]};

  assign data_40Mbs_raw1 =
    mux_40Mbs_1bit_i == 3 ?
    { data_raw1_i[95], data_raw1_i[91], data_raw1_i[87], data_raw1_i[83],
      data_raw1_i[79], data_raw1_i[75], data_raw1_i[71], data_raw1_i[67],
      data_raw1_i[63], data_raw1_i[59], data_raw1_i[55], data_raw1_i[51],
      data_raw1_i[47], data_raw1_i[43], data_raw1_i[39], data_raw1_i[35],
      data_raw1_i[31], data_raw1_i[27], data_raw1_i[23], data_raw1_i[19],
      data_raw1_i[15], data_raw1_i[11], data_raw1_i[7], data_raw1_i[3]} :
    mux_40Mbs_1bit_i == 2 ?
    { data_raw1_i[94], data_raw1_i[90], data_raw1_i[86], data_raw1_i[82],
      data_raw1_i[78], data_raw1_i[74], data_raw1_i[70], data_raw1_i[66],
      data_raw1_i[62], data_raw1_i[58], data_raw1_i[54], data_raw1_i[50],
      data_raw1_i[46], data_raw1_i[42], data_raw1_i[38], data_raw1_i[34],
      data_raw1_i[30], data_raw1_i[26], data_raw1_i[22], data_raw1_i[18],
      data_raw1_i[14], data_raw1_i[10], data_raw1_i[6], data_raw1_i[2]} :
    mux_40Mbs_1bit_i == 1 ?
    { data_raw1_i[93], data_raw1_i[89], data_raw1_i[85], data_raw1_i[81],
      data_raw1_i[77], data_raw1_i[73], data_raw1_i[69], data_raw1_i[65],
      data_raw1_i[61], data_raw1_i[57], data_raw1_i[53], data_raw1_i[49],
      data_raw1_i[45], data_raw1_i[41], data_raw1_i[37], data_raw1_i[33],
      data_raw1_i[29], data_raw1_i[25], data_raw1_i[21], data_raw1_i[17],
      data_raw1_i[13], data_raw1_i[9], data_raw1_i[5], data_raw1_i[1]} :
    { data_raw1_i[92], data_raw1_i[88], data_raw1_i[84], data_raw1_i[80],
      data_raw1_i[76], data_raw1_i[72], data_raw1_i[68], data_raw1_i[64],
      data_raw1_i[60], data_raw1_i[56], data_raw1_i[52], data_raw1_i[48],
      data_raw1_i[44], data_raw1_i[40], data_raw1_i[36], data_raw1_i[32],
      data_raw1_i[28], data_raw1_i[24], data_raw1_i[20], data_raw1_i[16],
      data_raw1_i[12], data_raw1_i[8], data_raw1_i[4], data_raw1_i[0]};

  assign data_40Mbs_raw2 =
    mux_40Mbs_1bit_i == 3 ?
    { data_raw2_i[95], data_raw2_i[91], data_raw2_i[87], data_raw2_i[83],
      data_raw2_i[79], data_raw2_i[75], data_raw2_i[71], data_raw2_i[67],
      data_raw2_i[63], data_raw2_i[59], data_raw2_i[55], data_raw2_i[51],
      data_raw2_i[47], data_raw2_i[43], data_raw2_i[39], data_raw2_i[35],
      data_raw2_i[31], data_raw2_i[27], data_raw2_i[23], data_raw2_i[19],
      data_raw2_i[15], data_raw2_i[11], data_raw2_i[7], data_raw2_i[3]} :
    mux_40Mbs_1bit_i == 2 ?
    { data_raw2_i[94], data_raw2_i[90], data_raw2_i[86], data_raw2_i[82],
      data_raw2_i[78], data_raw2_i[74], data_raw2_i[70], data_raw2_i[66],
      data_raw2_i[62], data_raw2_i[58], data_raw2_i[54], data_raw2_i[50],
      data_raw2_i[46], data_raw2_i[42], data_raw2_i[38], data_raw2_i[34],
      data_raw2_i[30], data_raw2_i[26], data_raw2_i[22], data_raw2_i[18],
      data_raw2_i[14], data_raw2_i[10], data_raw2_i[6], data_raw2_i[2]} :
    mux_40Mbs_1bit_i == 1 ?
    { data_raw2_i[93], data_raw2_i[89], data_raw2_i[85], data_raw2_i[81],
      data_raw2_i[77], data_raw2_i[73], data_raw2_i[69], data_raw2_i[65],
      data_raw2_i[61], data_raw2_i[57], data_raw2_i[53], data_raw2_i[49],
      data_raw2_i[45], data_raw2_i[41], data_raw2_i[37], data_raw2_i[33],
      data_raw2_i[29], data_raw2_i[25], data_raw2_i[21], data_raw2_i[17],
      data_raw2_i[13], data_raw2_i[9], data_raw2_i[5], data_raw2_i[1]} :
    { data_raw2_i[92], data_raw2_i[88], data_raw2_i[84], data_raw2_i[80],
      data_raw2_i[76], data_raw2_i[72], data_raw2_i[68], data_raw2_i[64],
      data_raw2_i[60], data_raw2_i[56], data_raw2_i[52], data_raw2_i[48],
      data_raw2_i[44], data_raw2_i[40], data_raw2_i[36], data_raw2_i[32],
      data_raw2_i[28], data_raw2_i[24], data_raw2_i[20], data_raw2_i[16],
      data_raw2_i[12], data_raw2_i[8], data_raw2_i[4], data_raw2_i[0]};

  assign data_40Mbs_raw3 =
    mux_40Mbs_1bit_i == 3 ?
    { data_raw3_i[95], data_raw3_i[91], data_raw3_i[87], data_raw3_i[83],
      data_raw3_i[79], data_raw3_i[75], data_raw3_i[71], data_raw3_i[67],
      data_raw3_i[63], data_raw3_i[59], data_raw3_i[55], data_raw3_i[51],
      data_raw3_i[47], data_raw3_i[43], data_raw3_i[39], data_raw3_i[35],
      data_raw3_i[31], data_raw3_i[27], data_raw3_i[23], data_raw3_i[19],
      data_raw3_i[15], data_raw3_i[11], data_raw3_i[7], data_raw3_i[3]} :
    mux_40Mbs_1bit_i == 2 ?
    { data_raw3_i[94], data_raw3_i[90], data_raw3_i[86], data_raw3_i[82],
      data_raw3_i[78], data_raw3_i[74], data_raw3_i[70], data_raw3_i[66],
      data_raw3_i[62], data_raw3_i[58], data_raw3_i[54], data_raw3_i[50],
      data_raw3_i[46], data_raw3_i[42], data_raw3_i[38], data_raw3_i[34],
      data_raw3_i[30], data_raw3_i[26], data_raw3_i[22], data_raw3_i[18],
      data_raw3_i[14], data_raw3_i[10], data_raw3_i[6], data_raw3_i[2]} :
    mux_40Mbs_1bit_i == 1 ?
    { data_raw3_i[93], data_raw3_i[89], data_raw3_i[85], data_raw3_i[81],
      data_raw3_i[77], data_raw3_i[73], data_raw3_i[69], data_raw3_i[65],
      data_raw3_i[61], data_raw3_i[57], data_raw3_i[53], data_raw3_i[49],
      data_raw3_i[45], data_raw3_i[41], data_raw3_i[37], data_raw3_i[33],
      data_raw3_i[29], data_raw3_i[25], data_raw3_i[21], data_raw3_i[17],
      data_raw3_i[13], data_raw3_i[9], data_raw3_i[5], data_raw3_i[1]} :
    { data_raw3_i[92], data_raw3_i[88], data_raw3_i[84], data_raw3_i[80],
      data_raw3_i[76], data_raw3_i[72], data_raw3_i[68], data_raw3_i[64],
      data_raw3_i[60], data_raw3_i[56], data_raw3_i[52], data_raw3_i[48],
      data_raw3_i[44], data_raw3_i[40], data_raw3_i[36], data_raw3_i[32],
      data_raw3_i[28], data_raw3_i[24], data_raw3_i[20], data_raw3_i[16],
      data_raw3_i[12], data_raw3_i[8], data_raw3_i[4], data_raw3_i[0]};

  assign data_40Mbs_raw4 =
    mux_40Mbs_1bit_i == 3 ?
    { data_raw4_i[95], data_raw4_i[91], data_raw4_i[87], data_raw4_i[83],
      data_raw4_i[79], data_raw4_i[75], data_raw4_i[71], data_raw4_i[67],
      data_raw4_i[63], data_raw4_i[59], data_raw4_i[55], data_raw4_i[51],
      data_raw4_i[47], data_raw4_i[43], data_raw4_i[39], data_raw4_i[35],
      data_raw4_i[31], data_raw4_i[27], data_raw4_i[23], data_raw4_i[19],
      data_raw4_i[15], data_raw4_i[11], data_raw4_i[7], data_raw4_i[3]} :
    mux_40Mbs_1bit_i == 2 ?
    { data_raw4_i[94], data_raw4_i[90], data_raw4_i[86], data_raw4_i[82],
      data_raw4_i[78], data_raw4_i[74], data_raw4_i[70], data_raw4_i[66],
      data_raw4_i[62], data_raw4_i[58], data_raw4_i[54], data_raw4_i[50],
      data_raw4_i[46], data_raw4_i[42], data_raw4_i[38], data_raw4_i[34],
      data_raw4_i[30], data_raw4_i[26], data_raw4_i[22], data_raw4_i[18],
      data_raw4_i[14], data_raw4_i[10], data_raw4_i[6], data_raw4_i[2]} :
    mux_40Mbs_1bit_i == 1 ?
    { data_raw4_i[93], data_raw4_i[89], data_raw4_i[85], data_raw4_i[81],
      data_raw4_i[77], data_raw4_i[73], data_raw4_i[69], data_raw4_i[65],
      data_raw4_i[61], data_raw4_i[57], data_raw4_i[53], data_raw4_i[49],
      data_raw4_i[45], data_raw4_i[41], data_raw4_i[37], data_raw4_i[33],
      data_raw4_i[29], data_raw4_i[25], data_raw4_i[21], data_raw4_i[17],
      data_raw4_i[13], data_raw4_i[9], data_raw4_i[5], data_raw4_i[1]} :
    { data_raw4_i[92], data_raw4_i[88], data_raw4_i[84], data_raw4_i[80],
      data_raw4_i[76], data_raw4_i[72], data_raw4_i[68], data_raw4_i[64],
      data_raw4_i[60], data_raw4_i[56], data_raw4_i[52], data_raw4_i[48],
      data_raw4_i[44], data_raw4_i[40], data_raw4_i[36], data_raw4_i[32],
      data_raw4_i[28], data_raw4_i[24], data_raw4_i[20], data_raw4_i[16],
      data_raw4_i[12], data_raw4_i[8], data_raw4_i[4], data_raw4_i[0]};

  assign data_40Mbs_raw5 =
    mux_40Mbs_1bit_i == 3 ?
    { data_raw5_i[95], data_raw5_i[91], data_raw5_i[87], data_raw5_i[83],
      data_raw5_i[79], data_raw5_i[75], data_raw5_i[71], data_raw5_i[67],
      data_raw5_i[63], data_raw5_i[59], data_raw5_i[55], data_raw5_i[51],
      data_raw5_i[47], data_raw5_i[43], data_raw5_i[39], data_raw5_i[35],
      data_raw5_i[31], data_raw5_i[27], data_raw5_i[23], data_raw5_i[19],
      data_raw5_i[15], data_raw5_i[11], data_raw5_i[7], data_raw5_i[3]} :
    mux_40Mbs_1bit_i == 2 ?
    { data_raw5_i[94], data_raw5_i[90], data_raw5_i[86], data_raw5_i[82],
      data_raw5_i[78], data_raw5_i[74], data_raw5_i[70], data_raw5_i[66],
      data_raw5_i[62], data_raw5_i[58], data_raw5_i[54], data_raw5_i[50],
      data_raw5_i[46], data_raw5_i[42], data_raw5_i[38], data_raw5_i[34],
      data_raw5_i[30], data_raw5_i[26], data_raw5_i[22], data_raw5_i[18],
      data_raw5_i[14], data_raw5_i[10], data_raw5_i[6], data_raw5_i[2]} :
    mux_40Mbs_1bit_i == 1 ?
    { data_raw5_i[93], data_raw5_i[89], data_raw5_i[85], data_raw5_i[81],
      data_raw5_i[77], data_raw5_i[73], data_raw5_i[69], data_raw5_i[65],
      data_raw5_i[61], data_raw5_i[57], data_raw5_i[53], data_raw5_i[49],
      data_raw5_i[45], data_raw5_i[41], data_raw5_i[37], data_raw5_i[33],
      data_raw5_i[29], data_raw5_i[25], data_raw5_i[21], data_raw5_i[17],
      data_raw5_i[13], data_raw5_i[9], data_raw5_i[5], data_raw5_i[1]} :
    { data_raw5_i[92], data_raw5_i[88], data_raw5_i[84], data_raw5_i[80],
      data_raw5_i[76], data_raw5_i[72], data_raw5_i[68], data_raw5_i[64],
      data_raw5_i[60], data_raw5_i[56], data_raw5_i[52], data_raw5_i[48],
      data_raw5_i[44], data_raw5_i[40], data_raw5_i[36], data_raw5_i[32],
      data_raw5_i[28], data_raw5_i[24], data_raw5_i[20], data_raw5_i[16],
      data_raw5_i[12], data_raw5_i[8], data_raw5_i[4], data_raw5_i[0]};


  /******** Group data when on-chip speed is either 40Mb/s or 80Mb/s ********/
  wire [95:0] data_80Mbs_grouped_1_0, data_80Mbs_grouped_3_2, data_80Mbs_grouped_5_4;
  wire [95:0] data_40Mbs_grouped_3_2_1_0, data_40Mbs_grouped_5_4_1_0, data_40Mbs_grouped_5_4_3_2;

  assign data_80Mbs_grouped_1_0 = {data_80Mbs_raw1, data_80Mbs_raw0};
  assign data_80Mbs_grouped_3_2 = {data_80Mbs_raw3, data_80Mbs_raw2};
  assign data_80Mbs_grouped_5_4 = {data_80Mbs_raw5, data_80Mbs_raw4};

  assign data_40Mbs_grouped_3_2_1_0 = {
    data_40Mbs_raw3, data_40Mbs_raw2, data_40Mbs_raw1, data_40Mbs_raw0
  };
  assign data_40Mbs_grouped_5_4_3_2 = {
    data_40Mbs_raw5, data_40Mbs_raw4, data_40Mbs_raw3, data_40Mbs_raw2
  };
  assign data_40Mbs_grouped_5_4_1_0 = {
    data_40Mbs_raw5, data_40Mbs_raw4, data_40Mbs_raw1, data_40Mbs_raw0
  };

  assign data_grouped_part1_o = onchip_speed_mode_i ? data_80Mbs_grouped_1_0 : data_40Mbs_grouped_3_2_1_0;
  assign data_grouped_part2_o = onchip_speed_mode_i ? data_80Mbs_grouped_3_2 : data_40Mbs_grouped_5_4_1_0;
  assign data_grouped_part3_o = onchip_speed_mode_i ? data_80Mbs_grouped_5_4 : data_40Mbs_grouped_5_4_3_2;

endmodule
