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
 *  file: ePortRxPhaseSelectionMux.v
 *
 *  History:
 *  2011/10/03 Paulo Moreira   : Created
 *  2015/06/26 Szymon Kulis    : Untriplicated
 *  2015/08/14 Szymon Kulis    : Modified for lpGBT
 *  2023/06/20 Piotr Dorosz    : Adapted for MOSAIX
 *
 **/

module ePortRxPhaseSelectionMux (
    // Control inputs:
    input [1:0] track_mode_i,
    input [3:0] enable_channel_i,

    // clock:
    input clk_40_i,

    // Inputs
    input [3:0] i0_phase_select_channel0_i,
    input [3:0] i0_phase_select_channel1_i,
    input [3:0] i0_phase_select_channel2_i,
    input [3:0] i0_phase_select_channel3_i,

    input [3:0] i1_phase_select_channel0_i,
    input [3:0] i1_phase_select_channel1_i,
    input [3:0] i1_phase_select_channel2_i,
    input [3:0] i1_phase_select_channel3_i,

    // Outputs:
    output [3:0] phase_select_channel0_o,
    output [3:0] phase_select_channel1_o,
    output [3:0] phase_select_channel2_o,
    output [3:0] phase_select_channel3_o,

    // Outputs:
    output reg [3:0] phase_select_channel0_grey_o,
    output reg [3:0] phase_select_channel1_grey_o,
    output reg [3:0] phase_select_channel2_grey_o,
    output reg [3:0] phase_select_channel3_grey_o
);

  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  // Multiplexer -------------------------------------------------------------------------------------------------------------------------------------------- //
  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  // If the channel is disabled, the i1PhaseSelectChannelN may be corupted by SEU.
  // In order not to confuse users we preset it always to 0xF.
  assign phase_select_channel0_o = (track_mode_i == 2'b00)? i0_phase_select_channel0_i : ( enable_channel_i[0] ? i1_phase_select_channel0_i : 4'hF);
  assign phase_select_channel1_o = (track_mode_i == 2'b00)? i0_phase_select_channel1_i : ( enable_channel_i[1] ? i1_phase_select_channel1_i : 4'hF);
  assign phase_select_channel2_o = (track_mode_i == 2'b00)? i0_phase_select_channel2_i : ( enable_channel_i[2] ? i1_phase_select_channel2_i : 4'hF);
  assign phase_select_channel3_o = (track_mode_i == 2'b00)? i0_phase_select_channel3_i : ( enable_channel_i[3] ? i1_phase_select_channel3_i : 4'hF);

  // Grey encoders
  wire [3:0] phase_select_channel0_grey_o_;
  wire [3:0] phase_select_channel1_grey_o_;
  wire [3:0] phase_select_channel2_grey_o_;
  wire [3:0] phase_select_channel3_grey_o_;

  ePortRxGreyEncoder ge0 (
      .data_i(phase_select_channel0_o),
      .data_o(phase_select_channel0_grey_o_)
  );

  ePortRxGreyEncoder ge1 (
      .data_i(phase_select_channel1_o),
      .data_o(phase_select_channel1_grey_o_)
  );

  ePortRxGreyEncoder ge2 (
      .data_i(phase_select_channel2_o),
      .data_o(phase_select_channel2_grey_o_)
  );

  ePortRxGreyEncoder ge3 (
      .data_i(phase_select_channel3_o),
      .data_o(phase_select_channel3_grey_o_)
  );

  always @(posedge clk_40_i) begin
    phase_select_channel0_grey_o <= phase_select_channel0_grey_o_;
    phase_select_channel1_grey_o <= phase_select_channel1_grey_o_;
    phase_select_channel2_grey_o <= phase_select_channel2_grey_o_;
    phase_select_channel3_grey_o <= phase_select_channel3_grey_o_;
  end

endmodule
