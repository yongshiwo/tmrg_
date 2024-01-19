
/* *****************************************************************************
 *  MOSAIX                                                                     *
 *  Copyright (C) 2023 MOSAIX design team, CERN                                *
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
 *                                                                             *
 *  History:                                                                   *
 *  2023/04/04 Pedro Leitao    : Created simple wrapper with TX only           *
 *  2023/04/05 Pedro Leitao    : Adapted to ER2 stitched chip needs            *
 *                                 - only FEC12, no IC/EC                      *
 *                                 - reduced pattern generation features       *
 *  2024/01/16 Piotr Dorosz    : Added prbs check                              *
 *                                                                             *
 ******************************************************************************/

module lpgbtlink_tx (
    // Clocks for data path
    input wire clk_40M_i,
    input wire clk_40M_ser_i,
    input wire clk_80M_ser_i,
    input wire clk_160M_ser_i,
    input wire clk_320M_ser_i,

    // -------------------------------------------------------------------------
    // - Up link ---------------------------------------------------------------
    // -------------------------------------------------------------------------
    // input data:
    input [31:0] uplink_data_0_i,
    input [31:0] uplink_data_1_i,
    input [31:0] uplink_data_2_i,
    input [31:0] uplink_data_3_i,
    input [31:0] uplink_data_4_i,
    input [31:0] uplink_data_5_i,

    // control signals
    input        uplink_scrambler_bypass_i,
    input        uplink_scrambler_reset_i,
    input        uplink_fec_bypass_i,
    input        uplink_interleaver_bypass_i,
    input        uplink_tx_data_rate_i,
    input [ 3:0] uplink_test_pattern_i,
    input [31:0] uplink_constant_test_pattern_i,
    input        uplink_enable_i,

    // prbs signals
    input  [ 5:0] data_to_prbs_mux_i,
    input         prbs_rst_i,
    input         prbs_on_i,
    output [15:0] prbs_error_counter_o,

    // output data
    output [31:0] uplink_tx_data_32b320M_o
);
  // tmrg default triplicate
  // tmrg do_not_triplicate uplink_tx_data_32b320M_o clk_40M_ser_i clk_80M_ser_i clk_160M_ser_i clk_320M_ser_i

  wire [255:0] uplink_frame_raw;
  wire [255:0] uplink_frame;

  upLinkDataPath ULDP (
      .clk40M(clk_40M_i),
      .scramblerBypass(uplink_scrambler_bypass_i),
      .fecBypass(uplink_fec_bypass_i),
      .scramblerReset(uplink_scrambler_reset_i),
      .interleaverBypass(uplink_interleaver_bypass_i),
      .txData0(uplink_data_0_i),
      .txData1(uplink_data_1_i),
      .txData2(uplink_data_2_i),
      .txData3(uplink_data_3_i),
      .txData4(uplink_data_4_i),
      .txData5(uplink_data_5_i),
      .txDataRate(uplink_tx_data_rate_i),
      .upLinkFrame(uplink_frame_raw)
  );

  upLinkPatternGenerator ULPGEN (
      .clk40M(clk_40M_i),
      .constantPattern(uplink_constant_test_pattern_i),
      .inputDataFrame(uplink_frame_raw),
      .outputDataFrame(uplink_frame),
      .pattern(uplink_test_pattern_i),
      .txDataRate(uplink_tx_data_rate_i)
  );

  wire [31:0] uplink_tx_data_32b320M;
  //tmrg do_not_triplicate uplink_tx_data_32b320M
  serializerLowSpeed SLS (
      .clk40M(clk_40M_ser_i),
      .clk80M(clk_80M_ser_i),
      .clk160M(clk_160M_ser_i),
      .clk320M(clk_320M_ser_i),
      .dataIn(uplink_frame),
      .dataOut(uplink_tx_data_32b320M),
      .enable(uplink_enable_i),
      .txDataRate(uplink_tx_data_rate_i)
  );

  // adapt to GWT-PSI input
  assign uplink_tx_data_32b320M_o = uplink_tx_data_rate_i ? uplink_tx_data_32b320M :
    {
      uplink_tx_data_32b320M[31], uplink_tx_data_32b320M[31],
      uplink_tx_data_32b320M[30], uplink_tx_data_32b320M[30],
      uplink_tx_data_32b320M[29], uplink_tx_data_32b320M[29],
      uplink_tx_data_32b320M[28], uplink_tx_data_32b320M[28],
      uplink_tx_data_32b320M[27], uplink_tx_data_32b320M[27],
      uplink_tx_data_32b320M[26], uplink_tx_data_32b320M[26],
      uplink_tx_data_32b320M[25], uplink_tx_data_32b320M[25],
      uplink_tx_data_32b320M[24], uplink_tx_data_32b320M[24],
      uplink_tx_data_32b320M[15], uplink_tx_data_32b320M[15],
      uplink_tx_data_32b320M[14], uplink_tx_data_32b320M[14],
      uplink_tx_data_32b320M[13], uplink_tx_data_32b320M[13],
      uplink_tx_data_32b320M[12], uplink_tx_data_32b320M[12],
      uplink_tx_data_32b320M[11], uplink_tx_data_32b320M[11],
      uplink_tx_data_32b320M[10], uplink_tx_data_32b320M[10],
      uplink_tx_data_32b320M[ 9], uplink_tx_data_32b320M[ 9],
      uplink_tx_data_32b320M[ 8], uplink_tx_data_32b320M[ 8]
    };

  wire [3:0] data_ch;
  assign  data_ch = data_to_prbs_mux_i == 6'd47 ? uplink_data_5_i[4*7+:4] : // used only in high data rate
      data_to_prbs_mux_i == 6'd46 ? uplink_data_5_i[4*6+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd45 ? uplink_data_5_i[4*5+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd44 ? uplink_data_5_i[4*4+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd43 ? uplink_data_5_i[4*3+:4] :
                      data_to_prbs_mux_i == 6'd42 ? uplink_data_5_i[4*2+:4] :
                      data_to_prbs_mux_i == 6'd41 ? uplink_data_5_i[4*1+:4] :
                      data_to_prbs_mux_i == 6'd40 ? uplink_data_5_i[4*0+:4] :
                      data_to_prbs_mux_i == 6'd39 ? uplink_data_4_i[4*7+:4] : // used only in high data rate
      data_to_prbs_mux_i == 6'd38 ? uplink_data_4_i[4*6+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd37 ? uplink_data_4_i[4*5+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd36 ? uplink_data_4_i[4*4+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd35 ? uplink_data_4_i[4*3+:4] :
                      data_to_prbs_mux_i == 6'd34 ? uplink_data_4_i[4*2+:4] :
                      data_to_prbs_mux_i == 6'd33 ? uplink_data_4_i[4*1+:4] :
                      data_to_prbs_mux_i == 6'd32 ? uplink_data_4_i[4*0+:4] :
                      data_to_prbs_mux_i == 6'd31 ? uplink_data_3_i[4*7+:4] : // used only in high data rate
      data_to_prbs_mux_i == 6'd30 ? uplink_data_3_i[4*6+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd29 ? uplink_data_3_i[4*5+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd28 ? uplink_data_3_i[4*4+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd27 ? uplink_data_3_i[4*3+:4] :
                      data_to_prbs_mux_i == 6'd26 ? uplink_data_3_i[4*2+:4] :
                      data_to_prbs_mux_i == 6'd25 ? uplink_data_3_i[4*1+:4] :
                      data_to_prbs_mux_i == 6'd24 ? uplink_data_3_i[4*0+:4] :
                      data_to_prbs_mux_i == 6'd23 ? uplink_data_2_i[4*7+:4] : // used only in high data rate
      data_to_prbs_mux_i == 6'd22 ? uplink_data_2_i[4*6+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd21 ? uplink_data_2_i[4*5+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd20 ? uplink_data_2_i[4*4+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd19 ? uplink_data_2_i[4*3+:4] :
                      data_to_prbs_mux_i == 6'd18 ? uplink_data_2_i[4*2+:4] :
                      data_to_prbs_mux_i == 6'd17 ? uplink_data_2_i[4*1+:4] :
                      data_to_prbs_mux_i == 6'd16 ? uplink_data_2_i[4*0+:4] :
                      data_to_prbs_mux_i == 6'd15 ? uplink_data_1_i[4*7+:4] : // used only in high data rate
      data_to_prbs_mux_i == 6'd14 ? uplink_data_1_i[4*6+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd13 ? uplink_data_1_i[4*5+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd12 ? uplink_data_1_i[4*4+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd11 ? uplink_data_1_i[4*3+:4] :
                      data_to_prbs_mux_i == 6'd10 ? uplink_data_1_i[4*2+:4] :
                      data_to_prbs_mux_i == 6'd9 ? uplink_data_1_i[4*1+:4] :
                      data_to_prbs_mux_i == 6'd8 ? uplink_data_1_i[4*0+:4] :
                      data_to_prbs_mux_i == 6'd7 ? uplink_data_0_i[4*7+:4] : // used only in high data rate
      data_to_prbs_mux_i == 6'd6 ? uplink_data_0_i[4*6+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd5 ? uplink_data_0_i[4*5+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd4 ? uplink_data_0_i[4*4+:4] :  // used only in high data rate
      data_to_prbs_mux_i == 6'd3 ? uplink_data_0_i[4*3+:4] :
                      data_to_prbs_mux_i == 6'd2 ? uplink_data_0_i[4*2+:4] :
                      data_to_prbs_mux_i == 6'd1 ? uplink_data_0_i[4*1+:4] :
                      data_to_prbs_mux_i == 6'd0 ? uplink_data_0_i[4*0+:4] : 4'd0;

  prbs_check prbsch (
      .clk_i(clk_40M_i),
      .rst_i(prbs_rst_i),
      .data_i(data_ch),
      .prbs_on_i(prbs_on_i),
      .prbs_error_counter_o(prbs_error_counter_o)
  );

endmodule
