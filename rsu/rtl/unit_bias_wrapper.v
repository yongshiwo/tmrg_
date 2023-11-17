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
**  2023/11/14 Pedro Leitao    : Created                                       *
**                                                                             *
********************************************************************************/

module unit_bias_wrapper #(
    parameter NumberOfDoubleCols = 32
) (

    inout wire [NumberOfDoubleCols-1:0] ibias_io,
    inout wire [NumberOfDoubleCols-1:0] ibiasn_io,
    inout wire [NumberOfDoubleCols-1:0] vcasn_io,
    inout wire [NumberOfDoubleCols-1:0] ireset_io,
    inout wire [NumberOfDoubleCols-1:0] vrcas_io,
    inout wire [NumberOfDoubleCols-1:0] idb_io,
    inout wire [NumberOfDoubleCols-1:0] vs_io,
    inout wire [NumberOfDoubleCols-1:0] vcasb_io,
    inout wire [NumberOfDoubleCols-1:0] vpulseh_io,
    inout wire [NumberOfDoubleCols-1:0] vpulsel_io,

    input wire [9:0] bgr_set_i,
    input wire [3:0] tune_curr_i,
    input wire [3:0] tune_volt_i,
    input wire [6:0] ndac_ibias_i,
    input wire [6:0] ndac_ireset_i,
    input wire en_hr_ireset_i,
    input wire [6:0] ndac_idb_i,
    input wire [6:0] ndac_vs_i,
    input wire [8:0] ndac_vcasb_i,
    input wire [8:0] ndac_vpulseh_i,
    input wire en_amp_pwr_boost_i,
    input wire mon_tile_sel_i,
    input wire [4:0] mon_curr_sel_i,
    input wire [8:0] mon_volt_sel_i,
    inout wire mon_volt_mon_io,
    inout wire mon_curr_mon_io
);

  // macrocell to be instantiated here.

endmodule
