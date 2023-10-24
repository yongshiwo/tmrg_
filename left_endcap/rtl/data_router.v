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
`timescale 1ps / 1ps

module data_router (
    input [2:0] group0_mux_i,
    input [2:0] group1_mux_i,
    input [2:0] group2_mux_i,
    input [2:0] group3_mux_i,
    input [2:0] group4_mux_i,
    input [2:0] group5_mux_i,

    input [95:0] data_group0_i,
    input [95:0] data_group1_i,
    input [95:0] data_group2_i,
    input [95:0] data_group3_i,
    input [95:0] data_group4_i,
    input [95:0] data_group5_i,

    output [95:0] data_group0_o,
    output [95:0] data_group1_o,
    output [95:0] data_group2_o,
    output [95:0] data_group3_o,
    output [95:0] data_group4_o,
    output [95:0] data_group5_o
);

  assign data_group0_o =
    group0_mux_i == 0 ? data_group0_i :
    group0_mux_i == 1 ? data_group1_i :
    group0_mux_i == 2 ? data_group2_i :
    group0_mux_i == 3 ? data_group3_i :
    group0_mux_i == 4 ? data_group4_i :
    group0_mux_i == 5 ? data_group5_i : 1'b0;

  assign data_group1_o =
    group1_mux_i == 0 ? data_group0_i :
    group1_mux_i == 1 ? data_group1_i :
    group1_mux_i == 2 ? data_group2_i :
    group1_mux_i == 3 ? data_group3_i :
    group1_mux_i == 4 ? data_group4_i :
    group1_mux_i == 5 ? data_group5_i : 1'b0;

  assign data_group2_o =
    group2_mux_i == 0 ? data_group0_i :
    group2_mux_i == 1 ? data_group1_i :
    group2_mux_i == 2 ? data_group2_i :
    group2_mux_i == 3 ? data_group3_i :
    group2_mux_i == 4 ? data_group4_i :
    group2_mux_i == 5 ? data_group5_i : 1'b0;

  assign data_group3_o =
    group3_mux_i == 0 ? data_group0_i :
    group3_mux_i == 1 ? data_group1_i :
    group3_mux_i == 2 ? data_group2_i :
    group3_mux_i == 3 ? data_group3_i :
    group3_mux_i == 4 ? data_group4_i :
    group3_mux_i == 5 ? data_group5_i : 1'b0;

  assign data_group4_o =
    group4_mux_i == 0 ? data_group0_i :
    group4_mux_i == 1 ? data_group1_i :
    group4_mux_i == 2 ? data_group2_i :
    group4_mux_i == 3 ? data_group3_i :
    group4_mux_i == 4 ? data_group4_i :
    group4_mux_i == 5 ? data_group5_i : 1'b0;

  assign data_group5_o =
    group5_mux_i == 0 ? data_group0_i :
    group5_mux_i == 1 ? data_group1_i :
    group5_mux_i == 2 ? data_group2_i :
    group5_mux_i == 3 ? data_group3_i :
    group5_mux_i == 4 ? data_group4_i :
    group5_mux_i == 5 ? data_group5_i : 1'b0;

endmodule
