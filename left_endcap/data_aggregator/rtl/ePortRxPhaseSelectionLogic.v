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
 *  file: ePortRxPhaseSelectionLogic.v
 *
 *  ePortRxPhaseSelectionLogic
 *
 *  History:
 *  2011/10/05 Paulo Moreira   : Created
 *  2015/06/25 Szymon Kulis    : Untriplicated
 *  2023/06/20 Piotr Dorosz    : Adapted for MOSAIX
 *
 **/

module ePortRxPhaseSelectionLogic (
    // Clocks inputs:
    input clk_40_i,

    // information about edges
    input [13:1] ch0_bit_edge_i,
    input [13:1] ch1_bit_edge_i,
    input [13:1] ch2_bit_edge_i,
    input [13:1] ch3_bit_edge_i,

    // Control inputs:
    input       enable_group_i,
    input       data_gating_enable_i,
    input       enable_re_init_i,
    input [1:0] track_mode_i,
    input [3:0] enable_channel_i,
    input       reset_channel_i,
    input [3:0] train_channel_i,
    input [3:0] phase_select_channel0_i,
    input [3:0] phase_select_channel1_i,
    input [3:0] phase_select_channel2_i,
    input [3:0] phase_select_channel3_i,

    // Control outputs:
    output [ 3:0] phase_select_channel0_o,
    output [ 3:0] phase_select_channel1_o,
    output [ 3:0] phase_select_channel2_o,
    output [ 3:0] phase_select_channel3_o,
    output [ 3:0] phase_select_channel0_grey_o,
    output [ 3:0] phase_select_channel1_grey_o,
    output [ 3:0] phase_select_channel2_grey_o,
    output [ 3:0] phase_select_channel3_grey_o,
    output [14:0] ch0_cell_enable_o,
    output [14:0] ch1_cell_enable_o,
    output [14:0] ch2_cell_enable_o,
    output [14:0] ch3_cell_enable_o,
    output [14:0] ch0_cell_buffer_enable_o,
    output [14:0] ch1_cell_buffer_enable_o,
    output [14:0] ch2_cell_buffer_enable_o,
    output [14:0] ch3_cell_buffer_enable_o,
    output [ 3:0] enable_edge_clock_o,

    // Status outputs:
    output [3:0] channel_locked_o
);

  localparam EportRxTrackingModeFixed = 2'd0;
  localparam EportRxTrackingModeAutoStartup = 2'd1;
  localparam EportRxTrackingModeContinous = 2'd2;
  localparam EportRxTrackingModeContinousInitialPhase = 2'd3;

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default triplicate
  // -------------------------------------------------------------------------- //

  wire [3:0] i1_phase_select_channel0;
  wire [3:0] i1_phase_select_channel1;
  wire [3:0] i1_phase_select_channel2;
  wire [3:0] i1_phase_select_channel3;
  wire [3:0] channel_locked_fsm;

  // ----------------------------------------------------------------------------- //
  // Phase Aligner Channels enable logic ----------------------------------------- //
  // ----------------------------------------------------------------------------- //

  ePortRxDelayCellEnableLogic eprxdcel0 (
      .enable_group_i(enable_group_i),
      .enable_channel_i(enable_channel_i[0]),
      .channel_locked_i(channel_locked_o[0]),
      .track_mode_i(track_mode_i),
      .enable_edge_clock_o(enable_edge_clock_o[0]),
      .data_gating_enable_i(data_gating_enable_i),
      .selected_phase_i(phase_select_channel0_o),
      .delay_cell_enable_o(ch0_cell_enable_o),
      .delay_cell_buffer_enable_o(ch0_cell_buffer_enable_o)
  );

  ePortRxDelayCellEnableLogic eprxdcel1 (
      .enable_group_i(enable_group_i),
      .enable_channel_i(enable_channel_i[1]),
      .channel_locked_i(channel_locked_o[1]),
      .track_mode_i(track_mode_i),
      .enable_edge_clock_o(enable_edge_clock_o[1]),
      .data_gating_enable_i(data_gating_enable_i),
      .selected_phase_i(phase_select_channel1_o),
      .delay_cell_enable_o(ch1_cell_enable_o),
      .delay_cell_buffer_enable_o(ch1_cell_buffer_enable_o)
  );

  ePortRxDelayCellEnableLogic eprxdcel2 (
      .enable_group_i(enable_group_i),
      .enable_channel_i(enable_channel_i[2]),
      .channel_locked_i(channel_locked_o[2]),
      .track_mode_i(track_mode_i),
      .enable_edge_clock_o(enable_edge_clock_o[2]),
      .data_gating_enable_i(data_gating_enable_i),
      .selected_phase_i(phase_select_channel2_o),
      .delay_cell_enable_o(ch2_cell_enable_o),
      .delay_cell_buffer_enable_o(ch2_cell_buffer_enable_o)
  );

  ePortRxDelayCellEnableLogic eprxdcel3 (
      .enable_group_i(enable_group_i),
      .enable_channel_i(enable_channel_i[3]),
      .channel_locked_i(channel_locked_o[3]),
      .track_mode_i(track_mode_i),
      .enable_edge_clock_o(enable_edge_clock_o[3]),
      .data_gating_enable_i(data_gating_enable_i),
      .selected_phase_i(phase_select_channel3_o),
      .delay_cell_enable_o(ch3_cell_enable_o),
      .delay_cell_buffer_enable_o(ch3_cell_buffer_enable_o)
  );

  // ----------------------------------------------------------------------------- //
  // Phase selection logic ------------------------------------------------------- //
  // ----------------------------------------------------------------------------- //
  // The multiplexer overrides the phase selection state machine in case the
  // trackin mode is "static phase selection" in this case the phase selection state
  // machine should be idle to save power

  // Selection between "static phase selection" or "training with learned static phase" / "automatic phase tracking"

  ePortRxPhaseSelectionMux eprxpsm (
      // Control inputs:
      .track_mode_i(track_mode_i),
      .enable_channel_i(enable_channel_i),

      // clock:
      .clk_40_i(clk_40_i),

      // Inputs
      .i0_phase_select_channel0_i(phase_select_channel0_i),
      .i0_phase_select_channel1_i(phase_select_channel1_i),
      .i0_phase_select_channel2_i(phase_select_channel2_i),
      .i0_phase_select_channel3_i(phase_select_channel3_i),

      .i1_phase_select_channel0_i(i1_phase_select_channel0),
      .i1_phase_select_channel1_i(i1_phase_select_channel1),
      .i1_phase_select_channel2_i(i1_phase_select_channel2),
      .i1_phase_select_channel3_i(i1_phase_select_channel3),

      // Outputs:
      .phase_select_channel0_o(phase_select_channel0_o),
      .phase_select_channel1_o(phase_select_channel1_o),
      .phase_select_channel2_o(phase_select_channel2_o),
      .phase_select_channel3_o(phase_select_channel3_o),

      .phase_select_channel0_grey_o(phase_select_channel0_grey_o),
      .phase_select_channel1_grey_o(phase_select_channel1_grey_o),
      .phase_select_channel2_grey_o(phase_select_channel2_grey_o),
      .phase_select_channel3_grey_o(phase_select_channel3_grey_o)
  );


  // Phase tracking state machine for "training with learned static phase"  and "automatic phase tracking" modes

  reg pssm_clock_gate;

  always @(track_mode_i or enable_group_i or reset_channel_i or channel_locked_o) begin
    pssm_clock_gate = 1'b1;
    if (!enable_group_i) pssm_clock_gate = 1'b0;
    if (track_mode_i == EportRxTrackingModeFixed) pssm_clock_gate = 1'b0;
    // In principle, from the functional point of view we should have:
    //   if (track_mode_i == EportRxTrackingModeAutoStartup && channel_locked_o==4'b1111) pssm_clock_gate=1'b0;
    // as if all channels are locked no need to run FSM
    // Unfortunetely, if we disable clock than the whoe FMS is sensitive to SEU
    // For robustnes mettod it was decided to leave this clock ON, and implement
    // tmrError gated only for the memory elements below
    if (reset_channel_i) pssm_clock_gate = 1'b1;  // needed for fixed mode to update lock
  end

  // clock gating for phase selection state machine
  wire clk_40_ipssm;
  reg  enable_flop;

  always @(negedge clk_40_i) begin
    enable_flop <= pssm_clock_gate;
  end
  assign clk_40_ipssm = clk_40_i & enable_flop;

  ePortRxPhaseSelectionStateMachine eprxpssm (
      // Clocks inputs:
      .clk_40_i(clk_40_ipssm),

      // Bit boundaries detection inputs:
      .ch0_bit_edge_i(ch0_bit_edge_i),
      .ch1_bit_edge_i(ch1_bit_edge_i),
      .ch2_bit_edge_i(ch2_bit_edge_i),
      .ch3_bit_edge_i(ch3_bit_edge_i),

      // Control inputs:
      .enable_re_init_i(enable_re_init_i),
      .track_mode_i(track_mode_i),
      .enable_channel_i(enable_channel_i),
      .reset_channel_i(reset_channel_i),
      .train_channel_i(train_channel_i),
      .ch0_init_phase_i(phase_select_channel0_i),
      .ch1_init_phase_i(phase_select_channel1_i),
      .ch2_init_phase_i(phase_select_channel2_i),
      .ch3_init_phase_i(phase_select_channel3_i),

      // Control outputs:
      .ch0_phase_select_o(i1_phase_select_channel0),
      .ch1_phase_select_o(i1_phase_select_channel1),
      .ch2_phase_select_o(i1_phase_select_channel2),
      .ch3_phase_select_o(i1_phase_select_channel3),

      // Status outputs:
      .channel_locked_o(channel_locked_fsm)
  );

  // If the clock is gated to EPRXPSSM, the channel_locked_fsm
  // can randomly change due to SEUs. We declare all channels
  // always locked in this case.
  assign channel_locked_o = (pssm_clock_gate) ? channel_locked_fsm : 4'hF;

endmodule
