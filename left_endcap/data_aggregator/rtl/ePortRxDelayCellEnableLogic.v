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
 *  file: ePortRxDelayCellEnableLogic.v
 *
 *  ePortRxDelayCellEnableLogic
 *  Delay line cell enable logic
 *
 *  History:
 *  2011/10/04 Paulo Moreira : Created
 *  2015/06/25 Szymon Kulis  : Untriplicated
 *  2015/08/17 Szymon Kulis  : Modified for lpGBT
 *  2016/06/09 Szymon Kulis  : Data gating added
 *  2023/06/20 Piotr Dorosz  : Adapted for MOSAIX
 *
 **/

module ePortRxDelayCellEnableLogic (
    // Inputs:
    input       enable_group_i,
    input       enable_channel_i,
    input       channel_locked_i,
    input [1:0] track_mode_i,
    input [3:0] selected_phase_i,
    input       data_gating_enable_i,

    // Outputs:
    output reg [14:0] delay_cell_enable_o,
    output reg [14:0] delay_cell_buffer_enable_o,
    output reg        enable_edge_clock_o
);

  localparam AdditionalCellsEnabled = 2;
  localparam EportRxTrackingModeFixed = 2'd0;
  localparam EportRxTrackingModeAutoStartup = 2'd1;
  localparam EportRxTrackingModeContinous = 2'd2;
  localparam EportRxTrackingModeContinousInitialPhase = 2'd3;

  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  // Delay line cell enable logic --------------------------------------------------------------------------------------------------------------------------- //
  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  integer tap;
  always @(*) begin
    if (enable_group_i && enable_channel_i) begin
      if (data_gating_enable_i &&
                        (
                        (track_mode_i == EportRxTrackingModeFixed) ||
                        (track_mode_i == EportRxTrackingModeAutoStartup && channel_locked_i)
                        )
                    )
                  begin
        enable_edge_clock_o = 1'b0;
        delay_cell_enable_o = 15'b0;
        delay_cell_buffer_enable_o = 15'b0;
        if (selected_phase_i <= 14) begin
          for (tap = 0; tap <= 14; tap = tap + 1)
          if (tap < selected_phase_i + AdditionalCellsEnabled) begin
            delay_cell_enable_o[tap] = 1'b1;
          end
          delay_cell_buffer_enable_o[selected_phase_i] = 1'b1;
        end
      end else begin
        // we keep everything enabled
        delay_cell_enable_o = {15{1'b1}};
        delay_cell_buffer_enable_o = {15{1'b1}};
        enable_edge_clock_o = 1'b1;
      end
    end else begin
      delay_cell_enable_o = {{15{1'b0}}};
      delay_cell_buffer_enable_o = {{15{1'b0}}};
      enable_edge_clock_o = 1'b0;
    end
    //delay_cell_buffer_enable_o = 15'h7FFF;
  end
endmodule
