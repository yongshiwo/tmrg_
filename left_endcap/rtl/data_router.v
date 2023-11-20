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
**  2023/10/09 Piotr Dorosz    : Created                                       *
**                                                                             *
********************************************************************************/

module data_router (

    input mux_80Mbs_2bit_i,
    input [1:0] mux_40Mbs_1bit_i,
    input [1:0] onchip_speed_mode_i,
    input uplink_mode_10G_i,
    input [1:0] mux_10G_uplink0_i,
    input [1:0] mux_10G_uplink1_i,
    input [1:0] mux_10G_uplink2_i,
    input [1:0] mux_10G_uplink3_i,
    input [1:0] mux_10G_uplink4_i,
    input [1:0] mux_10G_uplink5_i,
    input [1:0] mux_10G_uplink6_i,
    input [1:0] mux_10G_uplink7_i,
    input [2:0] mux_5G_uplink0_i,
    input [2:0] mux_5G_uplink1_i,
    input [2:0] mux_5G_uplink2_i,
    input [2:0] mux_5G_uplink3_i,
    input [2:0] mux_5G_uplink4_i,
    input [2:0] mux_5G_uplink5_i,
    input [2:0] mux_5G_uplink6_i,
    input [2:0] mux_5G_uplink7_i,

    input [95:0] data_raw0_i,
    input [95:0] data_raw1_i,
    input [95:0] data_raw2_i,
    input [95:0] data_raw3_i,
    input [95:0] data_raw4_i,
    input [95:0] data_raw5_i,

    output [191:0] data_uplink0_o,
    output [191:0] data_uplink1_o,
    output [191:0] data_uplink2_o,
    output [191:0] data_uplink3_o,
    output [191:0] data_uplink4_o,
    output [191:0] data_uplink5_o,
    output [191:0] data_uplink6_o,
    output [191:0] data_uplink7_o

);

  wire [95:0] data_grouped_lower_onchip_speed_part1;
  wire [95:0] data_grouped_lower_onchip_speed_part2;
  wire [95:0] data_grouped_lower_onchip_speed_part3;

  onchip_bit_select onchip_bit_select (
      .data_raw0_i(data_raw0_i),
      .data_raw1_i(data_raw1_i),
      .data_raw2_i(data_raw2_i),
      .data_raw3_i(data_raw3_i),
      .data_raw4_i(data_raw4_i),
      .data_raw5_i(data_raw5_i),
      .mux_80Mbs_2bit_i(mux_80Mbs_2bit_i),
      .mux_40Mbs_1bit_i(mux_40Mbs_1bit_i),
      .onchip_speed_mode_i(onchip_speed_mode_i[0]),
      .data_grouped_part1_o(data_grouped_lower_onchip_speed_part1),
      .data_grouped_part2_o(data_grouped_lower_onchip_speed_part2),
      .data_grouped_part3_o(data_grouped_lower_onchip_speed_part3)
  );

  wire [ 95:0] data_5G_mode_uplink0;
  wire [ 95:0] data_5G_mode_uplink1;
  wire [ 95:0] data_5G_mode_uplink2;
  wire [ 95:0] data_5G_mode_uplink3;
  wire [ 95:0] data_5G_mode_uplink4;
  wire [ 95:0] data_5G_mode_uplink5;
  wire [ 95:0] data_5G_mode_uplink6;
  wire [ 95:0] data_5G_mode_uplink7;

  wire [191:0] data_10G_mode_uplink0;
  wire [191:0] data_10G_mode_uplink1;
  wire [191:0] data_10G_mode_uplink2;
  wire [191:0] data_10G_mode_uplink3;
  wire [191:0] data_10G_mode_uplink4;
  wire [191:0] data_10G_mode_uplink5;
  wire [191:0] data_10G_mode_uplink6;
  wire [191:0] data_10G_mode_uplink7;

  offchip_mode_select offchip_mode_select (
      .data_raw0_i(data_raw0_i),
      .data_raw1_i(data_raw1_i),
      .data_raw2_i(data_raw2_i),
      .data_raw3_i(data_raw3_i),
      .data_raw4_i(data_raw4_i),
      .data_raw5_i(data_raw5_i),

      .data_grouped_part1_i(data_grouped_lower_onchip_speed_part1),
      .data_grouped_part2_i(data_grouped_lower_onchip_speed_part2),
      .data_grouped_part3_i(data_grouped_lower_onchip_speed_part3),

      .onchip_speed_mode_i(onchip_speed_mode_i),

      .mux_10G_uplink0_i(mux_10G_uplink0_i),
      .mux_10G_uplink1_i(mux_10G_uplink1_i),
      .mux_10G_uplink2_i(mux_10G_uplink2_i),
      .mux_10G_uplink3_i(mux_10G_uplink3_i),
      .mux_10G_uplink4_i(mux_10G_uplink4_i),
      .mux_10G_uplink5_i(mux_10G_uplink5_i),
      .mux_10G_uplink6_i(mux_10G_uplink6_i),
      .mux_10G_uplink7_i(mux_10G_uplink7_i),

      .mux_5G_uplink0_i(mux_5G_uplink0_i),
      .mux_5G_uplink1_i(mux_5G_uplink1_i),
      .mux_5G_uplink2_i(mux_5G_uplink2_i),
      .mux_5G_uplink3_i(mux_5G_uplink3_i),
      .mux_5G_uplink4_i(mux_5G_uplink4_i),
      .mux_5G_uplink5_i(mux_5G_uplink5_i),
      .mux_5G_uplink6_i(mux_5G_uplink6_i),
      .mux_5G_uplink7_i(mux_5G_uplink7_i),

      .data_10G_mode_uplink0_o(data_10G_mode_uplink0),
      .data_10G_mode_uplink1_o(data_10G_mode_uplink1),
      .data_10G_mode_uplink2_o(data_10G_mode_uplink2),
      .data_10G_mode_uplink3_o(data_10G_mode_uplink3),
      .data_10G_mode_uplink4_o(data_10G_mode_uplink4),
      .data_10G_mode_uplink5_o(data_10G_mode_uplink5),
      .data_10G_mode_uplink6_o(data_10G_mode_uplink6),
      .data_10G_mode_uplink7_o(data_10G_mode_uplink7),

      .data_5G_mode_uplink0_o(data_5G_mode_uplink0),
      .data_5G_mode_uplink1_o(data_5G_mode_uplink1),
      .data_5G_mode_uplink2_o(data_5G_mode_uplink2),
      .data_5G_mode_uplink3_o(data_5G_mode_uplink3),
      .data_5G_mode_uplink4_o(data_5G_mode_uplink4),
      .data_5G_mode_uplink5_o(data_5G_mode_uplink5),
      .data_5G_mode_uplink6_o(data_5G_mode_uplink6),
      .data_5G_mode_uplink7_o(data_5G_mode_uplink7)
  );

  assign data_uplink0_o =
    uplink_mode_10G_i ? data_10G_mode_uplink0 : {16'd0,data_5G_mode_uplink0[95:80],16'd0,data_5G_mode_uplink0[79:64],16'd0,data_5G_mode_uplink0[63:48],16'd0,data_5G_mode_uplink0[47:32],16'd0,data_5G_mode_uplink0[31:16],16'd0,data_5G_mode_uplink0[15:0]};
  assign data_uplink1_o =
    uplink_mode_10G_i ? data_10G_mode_uplink1 : {16'd0,data_5G_mode_uplink1[95:80],16'd0,data_5G_mode_uplink1[79:64],16'd0,data_5G_mode_uplink1[63:48],16'd0,data_5G_mode_uplink1[47:32],16'd0,data_5G_mode_uplink1[31:16],16'd0,data_5G_mode_uplink1[15:0]};
  assign data_uplink2_o =
    uplink_mode_10G_i ? data_10G_mode_uplink2 : {16'd0,data_5G_mode_uplink2[95:80],16'd0,data_5G_mode_uplink2[79:64],16'd0,data_5G_mode_uplink2[63:48],16'd0,data_5G_mode_uplink2[47:32],16'd0,data_5G_mode_uplink2[31:16],16'd0,data_5G_mode_uplink2[15:0]};
  assign data_uplink3_o =
    uplink_mode_10G_i ? data_10G_mode_uplink3 : {16'd0,data_5G_mode_uplink3[95:80],16'd0,data_5G_mode_uplink3[79:64],16'd0,data_5G_mode_uplink3[63:48],16'd0,data_5G_mode_uplink3[47:32],16'd0,data_5G_mode_uplink3[31:16],16'd0,data_5G_mode_uplink3[15:0]};
  assign data_uplink4_o =
    uplink_mode_10G_i ? data_10G_mode_uplink4 : {16'd0,data_5G_mode_uplink4[95:80],16'd0,data_5G_mode_uplink4[79:64],16'd0,data_5G_mode_uplink4[63:48],16'd0,data_5G_mode_uplink4[47:32],16'd0,data_5G_mode_uplink4[31:16],16'd0,data_5G_mode_uplink4[15:0]};
  assign data_uplink5_o =
    uplink_mode_10G_i ? data_10G_mode_uplink5 : {16'd0,data_5G_mode_uplink5[95:80],16'd0,data_5G_mode_uplink5[79:64],16'd0,data_5G_mode_uplink5[63:48],16'd0,data_5G_mode_uplink5[47:32],16'd0,data_5G_mode_uplink5[31:16],16'd0,data_5G_mode_uplink5[15:0]};
  assign data_uplink6_o =
    uplink_mode_10G_i ? data_10G_mode_uplink6 : {16'd0,data_5G_mode_uplink6[95:80],16'd0,data_5G_mode_uplink6[79:64],16'd0,data_5G_mode_uplink6[63:48],16'd0,data_5G_mode_uplink6[47:32],16'd0,data_5G_mode_uplink6[31:16],16'd0,data_5G_mode_uplink6[15:0]};
  assign data_uplink7_o =
    uplink_mode_10G_i ? data_10G_mode_uplink7 : {16'd0,data_5G_mode_uplink7[95:80],16'd0,data_5G_mode_uplink7[79:64],16'd0,data_5G_mode_uplink7[63:48],16'd0,data_5G_mode_uplink7[47:32],16'd0,data_5G_mode_uplink7[31:16],16'd0,data_5G_mode_uplink7[15:0]};

endmodule
