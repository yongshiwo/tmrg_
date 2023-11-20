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

module offchip_mode_select (
    input [95:0] data_raw0_i,
    input [95:0] data_raw1_i,
    input [95:0] data_raw2_i,
    input [95:0] data_raw3_i,
    input [95:0] data_raw4_i,
    input [95:0] data_raw5_i,

    input [95:0] data_grouped_part1_i,
    input [95:0] data_grouped_part2_i,
    input [95:0] data_grouped_part3_i,

    input [1:0] onchip_speed_mode_i,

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

    output [191:0] data_10G_mode_uplink0_o,
    output [191:0] data_10G_mode_uplink1_o,
    output [191:0] data_10G_mode_uplink2_o,
    output [191:0] data_10G_mode_uplink3_o,
    output [191:0] data_10G_mode_uplink4_o,
    output [191:0] data_10G_mode_uplink5_o,
    output [191:0] data_10G_mode_uplink6_o,
    output [191:0] data_10G_mode_uplink7_o,

    output [95:0] data_5G_mode_uplink0_o,
    output [95:0] data_5G_mode_uplink1_o,
    output [95:0] data_5G_mode_uplink2_o,
    output [95:0] data_5G_mode_uplink3_o,
    output [95:0] data_5G_mode_uplink4_o,
    output [95:0] data_5G_mode_uplink5_o,
    output [95:0] data_5G_mode_uplink6_o,
    output [95:0] data_5G_mode_uplink7_o
);

  /* Choice of the on-chip speed mode */
  wire [95:0] data_5G_mode_group0;
  wire [95:0] data_5G_mode_group1;
  wire [95:0] data_5G_mode_group2;
  wire [95:0] data_5G_mode_group3;
  wire [95:0] data_5G_mode_group4;
  wire [95:0] data_5G_mode_group5;

  assign data_5G_mode_group0 =
onchip_speed_mode_i == 3 ? 96'd0 :
onchip_speed_mode_i == 2 ? data_raw0_i : data_grouped_lower_onchip_speed_part1;

  assign data_5G_mode_group1 =
onchip_speed_mode_i == 3 ? 96'd0 :
onchip_speed_mode_i == 2 ? data_raw1_i : data_grouped_lower_onchip_speed_part1;

  assign data_5G_mode_group2 =
onchip_speed_mode_i == 3 ? 96'd0 :
onchip_speed_mode_i == 2 ? data_raw2_i : data_grouped_lower_onchip_speed_part2;

  assign data_5G_mode_group3 =
onchip_speed_mode_i == 3 ? 96'd0 :
onchip_speed_mode_i == 2 ? data_raw3_i : data_grouped_lower_onchip_speed_part2;

  assign data_5G_mode_group4 =
onchip_speed_mode_i == 3 ? 96'd0 :
onchip_speed_mode_i == 2 ? data_raw4_i : data_grouped_lower_onchip_speed_part3;

  assign data_5G_mode_group5 =
onchip_speed_mode_i == 3 ? 96'd0 :
onchip_speed_mode_i == 2 ? data_raw5_i : data_grouped_lower_onchip_speed_part3;

  /* Routing data into one of the eight output uplinks 10 Gb/s mode */
  assign data_10G_mode_uplink0_o =
mux_10G_uplink0_i == 0 ? {data_raw1_i, data_raw0_i} :
mux_10G_uplink0_i == 1 ? {data_raw3_i, data_raw2_i} :
mux_10G_uplink0_i == 2 ? {data_raw5_i, data_raw4_i} : 192'd0;

  assign data_10G_mode_uplink1_o =
mux_10G_uplink1_i == 0 ? {data_raw1_i, data_raw0_i} :
mux_10G_uplink1_i == 1 ? {data_raw3_i, data_raw2_i} :
mux_10G_uplink1_i == 2 ? {data_raw5_i, data_raw4_i} : 192'd0;

  assign data_10G_mode_uplink2_o =
mux_10G_uplink2_i == 0 ? {data_raw1_i, data_raw0_i} :
mux_10G_uplink2_i == 1 ? {data_raw3_i, data_raw2_i} :
mux_10G_uplink2_i == 2 ? {data_raw5_i, data_raw4_i} : 192'd0;

  assign data_10G_mode_uplink3_o =
mux_10G_uplink3_i == 0 ? {data_raw1_i, data_raw0_i} :
mux_10G_uplink3_i == 1 ? {data_raw3_i, data_raw2_i} :
mux_10G_uplink3_i == 2 ? {data_raw5_i, data_raw4_i} : 192'd0;

  assign data_10G_mode_uplink4_o =
mux_10G_uplink4_i == 0 ? {data_raw1_i, data_raw0_i} :
mux_10G_uplink4_i == 1 ? {data_raw3_i, data_raw2_i} :
mux_10G_uplink4_i == 2 ? {data_raw5_i, data_raw4_i} : 192'd0;

  assign data_10G_mode_uplink5_o =
mux_10G_uplink5_i == 0 ? {data_raw1_i, data_raw0_i} :
mux_10G_uplink5_i == 1 ? {data_raw3_i, data_raw2_i} :
mux_10G_uplink5_i == 2 ? {data_raw5_i, data_raw4_i} : 192'd0;

  assign data_10G_mode_uplink6_o =
mux_10G_uplink6_i == 0 ? {data_raw1_i, data_raw0_i} :
mux_10G_uplink6_i == 1 ? {data_raw3_i, data_raw2_i} :
mux_10G_uplink6_i == 2 ? {data_raw5_i, data_raw4_i} : 192'd0;

  assign data_10G_mode_uplink7_o =
mux_10G_uplink7_i == 0 ? {data_raw1_i, data_raw0_i} :
mux_10G_uplink7_i == 1 ? {data_raw3_i, data_raw2_i} :
mux_10G_uplink7_i == 2 ? {data_raw5_i, data_raw4_i} : 192'd0;

  /* Routing data into one of the eight output uplinks 5 Gb/s mode */
  assign data_5G_mode_uplink0_o =
mux_5G_uplink0_i == 0 ? data_5G_mode_group0 :
mux_5G_uplink0_i == 1 ? data_5G_mode_group1 :
mux_5G_uplink0_i == 2 ? data_5G_mode_group2 :
mux_5G_uplink0_i == 3 ? data_5G_mode_group3 :
mux_5G_uplink0_i == 4 ? data_5G_mode_group4 :
mux_5G_uplink0_i == 5 ? data_5G_mode_group5 : 96'd0;

  assign data_5G_mode_uplink1_o =
mux_5G_uplink1_i == 0 ? data_5G_mode_group0 :
mux_5G_uplink1_i == 1 ? data_5G_mode_group1 :
mux_5G_uplink1_i == 2 ? data_5G_mode_group2 :
mux_5G_uplink1_i == 3 ? data_5G_mode_group3 :
mux_5G_uplink1_i == 4 ? data_5G_mode_group4 :
mux_5G_uplink1_i == 5 ? data_5G_mode_group5 : 96'd0;

  assign data_5G_mode_uplink2_o =
mux_5G_uplink2_i == 0 ? data_5G_mode_group0 :
mux_5G_uplink2_i == 1 ? data_5G_mode_group1 :
mux_5G_uplink2_i == 2 ? data_5G_mode_group2 :
mux_5G_uplink2_i == 3 ? data_5G_mode_group3 :
mux_5G_uplink2_i == 4 ? data_5G_mode_group4 :
mux_5G_uplink2_i == 5 ? data_5G_mode_group5 : 96'd0;

  assign data_5G_mode_uplink3_o =
mux_5G_uplink3_i == 0 ? data_5G_mode_group0 :
mux_5G_uplink3_i == 1 ? data_5G_mode_group1 :
mux_5G_uplink3_i == 2 ? data_5G_mode_group2 :
mux_5G_uplink3_i == 3 ? data_5G_mode_group3 :
mux_5G_uplink3_i == 4 ? data_5G_mode_group4 :
mux_5G_uplink3_i == 5 ? data_5G_mode_group5 : 96'd0;

  assign data_5G_mode_uplink4_o =
mux_5G_uplink4_i == 0 ? data_5G_mode_group0 :
mux_5G_uplink4_i == 1 ? data_5G_mode_group1 :
mux_5G_uplink4_i == 2 ? data_5G_mode_group2 :
mux_5G_uplink4_i == 3 ? data_5G_mode_group3 :
mux_5G_uplink4_i == 4 ? data_5G_mode_group4 :
mux_5G_uplink4_i == 5 ? data_5G_mode_group5 : 96'd0;

  assign data_5G_mode_uplink5_o =
mux_5G_uplink5_i == 0 ? data_5G_mode_group0 :
mux_5G_uplink5_i == 1 ? data_5G_mode_group1 :
mux_5G_uplink5_i == 2 ? data_5G_mode_group2 :
mux_5G_uplink5_i == 3 ? data_5G_mode_group3 :
mux_5G_uplink5_i == 4 ? data_5G_mode_group4 :
mux_5G_uplink5_i == 5 ? data_5G_mode_group5 : 96'd0;

  assign data_5G_mode_uplink6_o =
mux_5G_uplink6_i == 0 ? data_5G_mode_group0 :
mux_5G_uplink6_i == 1 ? data_5G_mode_group1 :
mux_5G_uplink6_i == 2 ? data_5G_mode_group2 :
mux_5G_uplink6_i == 3 ? data_5G_mode_group3 :
mux_5G_uplink6_i == 4 ? data_5G_mode_group4 :
mux_5G_uplink6_i == 5 ? data_5G_mode_group5 : 96'd0;

  assign data_5G_mode_uplink7_o =
mux_5G_uplink7_i == 0 ? data_5G_mode_group0 :
mux_5G_uplink7_i == 1 ? data_5G_mode_group1 :
mux_5G_uplink7_i == 2 ? data_5G_mode_group2 :
mux_5G_uplink7_i == 3 ? data_5G_mode_group3 :
mux_5G_uplink7_i == 4 ? data_5G_mode_group4 :
mux_5G_uplink7_i == 5 ? data_5G_mode_group5 : 96'd0;

endmodule
