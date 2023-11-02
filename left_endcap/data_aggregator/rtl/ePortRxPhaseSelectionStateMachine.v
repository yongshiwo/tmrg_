/** ****************************************************************************
 *  Adapted from lpGBTX ePortRx
 * *****************************************************************************
 *
 * Three possible modes of operation are foreseen for the phase selection logic:
 * 1) fixed tap, given by configuration
 * 2) automatic lock at startup
 * 3) continuous lock tracking
 *
 * The algorithm finds the first transition in the taps, starting from the
 * lower one. If no transition is found in the period cycle, this is counted as a
 * bad cycle, incrementing a bad-cycle counter.
 *
 * The target tap for sampling is set at 3 taps distance from the average position
 * of the transition.
 *
 * since two transition can fit in the full tap time span, only transitions on the
 * first 8 taps are considered at startup, in order to avoid locking a possible
 * leading transition.
 *
 * During normal operation, only transitions that are within +/- 2 taps distance
 * from the average transition point are considered and participate to the
 * averaging. In this case the cycle is considered good and a good-cycle counter is
 * incremented. Conversely, all other transitions increment the bad-cycle counter.
 *
 * The bad-cycle counter is reset every time a transition falls exactly in the
 * expected (average) position.
 *
 * The state machine is considered to be locked once the good-cycle counter reaches
 * its limit. On the other hand, the state machine unlocks once the bad-cycle
 * counter overflows. In this case the startup sequence is re-triggered.
 *
 *  History:
 *  2011/10/05 Paulo Moreira   : Created
 *             Sandro Bonacini : Modified
 *  2015/06/25 Szymon Kulis    : Untriplicated
 *  2015/08/20 Szymon Kulis    : Modified for lpGBTX
 *                               Next state logic moved from file ePortRxPhaseSelectionStateMachineLogic.v
 *  2016/06/24 Szymon Kulis    : Startup with initial value added
 *  2023/06/20 Piotr Dorosz    : Adapted for MOSAIX
 **/

`timescale 1ps / 1ps
module ePortRxPhaseSelectionStateMachine (
    input clk_40_i,

    input [13:1] ch0_bit_edge_i,
    input [13:1] ch1_bit_edge_i,
    input [13:1] ch2_bit_edge_i,
    input [13:1] ch3_bit_edge_i,
    // Control inputs:
    input        enable_re_init_i,
    input [ 1:0] track_mode_i,
    input [ 3:0] enable_channel_i,
    input        reset_channel_i,
    input [ 3:0] train_channel_i,
    input [ 3:0] ch0_init_phase_i,
    input [ 3:0] ch1_init_phase_i,
    input [ 3:0] ch2_init_phase_i,
    input [ 3:0] ch3_init_phase_i,

    // Control outputs:
    output [3:0] ch0_phase_select_o,
    output [3:0] ch1_phase_select_o,
    output [3:0] ch2_phase_select_o,
    output [3:0] ch3_phase_select_o,

    // Status outputs:
    output reg [3:0] channel_locked_o
);

  localparam EportRxTrackingModeFixed = 2'd0;
  localparam EportRxTrackingModeAutoStartup = 2'd1;
  localparam EportRxTrackingModeContinous = 2'd2;
  localparam EportRxTrackingModeContinousInitialPhase = 2'd3;
  localparam ChFilterWidth = 3;
  localparam ChTotalWidth = 7;  // ChFilterWidth + 4;
  localparam TrCountWidth = 6;  // ChFilterWidth + 3
  localparam ChTargetEdgeDistance = 4;  // because of -1 in first transition
  //localparam COUNTERFULL = {(TrCountWidth) {1'b1}};
  localparam COUNTERFULL = 6'b111101;

  reg [ChTotalWidth-1:0] phase_select_filter_next;
  reg [TrCountWidth-1:0] transition_count_next;
  wire [ChTotalWidth*4-1:0] phase_select_filter;
  wire [TrCountWidth*4-1:0] transition_count;
  reg [1:0] channel;
  reg [1:0] channel_next;
  wire [1:0] channel_next_voted = channel_next;
  reg [13:1] bit_edge_mux_out;
  reg channel_locked_next;

  // values of the phase_select_filter_chn, badtransition_count, goodtransition_count
  // for the channel under tuning
  reg [6:0] phase_select_filter_chn;
  wire [3:0] phase_select_chn = phase_select_filter_chn[ChFilterWidth+3:ChFilterWidth];
  reg [TrCountWidth-1:0] transition_count_chn;
  reg [13:1] bit_edge_chn;
  reg train_chn;
  reg enable_chn;
  reg reset_chn;
  reg locked_chn;
  reg [3:0] init_phase_chn;


  // Multiplexing for phase selection state machine
  always @* begin
    train_chn = train_channel_i[channel];
    enable_chn = enable_channel_i[channel];
    reset_chn = reset_channel_i;
    locked_chn = channel_locked_o[channel];
    bit_edge_mux_out = ch0_bit_edge_i;
    case (channel)
      2'd0: begin
        init_phase_chn = ch0_init_phase_i;
        phase_select_filter_chn   = phase_select_filter   [0*ChTotalWidth + ChTotalWidth-1 : 0*ChTotalWidth];
        transition_count_chn = transition_count[0*TrCountWidth+TrCountWidth-1 : 0*TrCountWidth];
        if (enable_channel_i[1]) bit_edge_mux_out = ch1_bit_edge_i;
      end
      2'd1: begin
        init_phase_chn = ch1_init_phase_i;
        phase_select_filter_chn   = phase_select_filter   [1*ChTotalWidth + ChTotalWidth-1 : 1*ChTotalWidth];
        transition_count_chn = transition_count[1*TrCountWidth+TrCountWidth-1 : 1*TrCountWidth];
        if (enable_channel_i[2]) bit_edge_mux_out = ch2_bit_edge_i;
      end
      2'd2: begin
        init_phase_chn = ch2_init_phase_i;
        phase_select_filter_chn   = phase_select_filter   [2*ChTotalWidth + ChTotalWidth-1 : 2*ChTotalWidth];
        transition_count_chn = transition_count[2*TrCountWidth+TrCountWidth-1 : 2*TrCountWidth];
        if (enable_channel_i[3]) bit_edge_mux_out = ch3_bit_edge_i;
      end
      2'd3: begin
        init_phase_chn = ch3_init_phase_i;
        phase_select_filter_chn   = phase_select_filter   [3*ChTotalWidth + ChTotalWidth-1 : 3*ChTotalWidth];
        transition_count_chn = transition_count[3*TrCountWidth+TrCountWidth-1 : 3*TrCountWidth];
        if (enable_channel_i[0]) bit_edge_mux_out = ch0_bit_edge_i;
      end
      default: begin
        init_phase_chn = ch0_init_phase_i;
        phase_select_filter_chn   = phase_select_filter   [0*ChTotalWidth + ChTotalWidth-1 : 0*ChTotalWidth];
        transition_count_chn = transition_count[0*TrCountWidth+TrCountWidth-1 : 0*TrCountWidth];
        if (enable_channel_i[1]) bit_edge_mux_out = ch1_bit_edge_i;
      end
    endcase

    if (reset_channel_i) if (enable_channel_i[0]) bit_edge_mux_out = ch0_bit_edge_i;
  end


  // we do not care about voting here as the signal has non triplicated source anyway
  always @(posedge clk_40_i) bit_edge_chn <= #1 bit_edge_mux_out;

  // demultiplexing for the output ports
  wire [ChTotalWidth-1:0] ch0phase_select_filter = phase_select_filter[ChTotalWidth-1:0];
  wire [ChTotalWidth-1:0] ch1phase_select_filter=phase_select_filter[ChTotalWidth*2-1:ChTotalWidth];
  wire [ChTotalWidth-1:0] ch2phase_select_filter=phase_select_filter[ChTotalWidth*3-1:ChTotalWidth*2];
  wire [ChTotalWidth-1:0] ch3phase_select_filter=phase_select_filter[ChTotalWidth*4-1:ChTotalWidth*3];

  assign ch0_phase_select_o = ch0phase_select_filter[ChTotalWidth-1:ChFilterWidth];
  assign ch1_phase_select_o = ch1phase_select_filter[ChTotalWidth-1:ChFilterWidth];
  assign ch2_phase_select_o = ch2phase_select_filter[ChTotalWidth-1:ChFilterWidth];
  assign ch3_phase_select_o = ch3phase_select_filter[ChTotalWidth-1:ChFilterWidth];


  wire [3:0] reg_reset = {4{reset_channel_i}} | train_channel_i;

  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  // - phase_select_filter register  - - - - - - - - - - - - - - - - - - - - - -
  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

  reg  [3:0] phase_select_filter_regs_load;  // load signal
  always @* begin
    phase_select_filter_regs_load = 4'b0;

    // in continuous mode we update the phase all the time if the channel is enabled
    if (enable_channel_i [channel] && (track_mode_i==EportRxTrackingModeContinous || track_mode_i==EportRxTrackingModeContinousInitialPhase ))
      phase_select_filter_regs_load[channel] = 1'b1;

    // in auto startup mode we update phase only when the we are not locked yet
    if ( enable_channel_i [channel] &&  track_mode_i==EportRxTrackingModeAutoStartup && ~channel_locked_o[channel] )
      phase_select_filter_regs_load[channel] = 1'b1;
  end


  reg [27:0] initial_phase;
  always @(ch0_init_phase_i or ch1_init_phase_i or ch2_init_phase_i or ch3_init_phase_i or track_mode_i) begin
    if (track_mode_i == EportRxTrackingModeContinousInitialPhase)
      initial_phase = {
        ch3_init_phase_i,
        1'b0,
        {(ChFilterWidth - 1) {1'b1}},
        ch2_init_phase_i,
        1'b0,
        {(ChFilterWidth - 1) {1'b1}},
        ch1_init_phase_i,
        1'b0,
        {(ChFilterWidth - 1) {1'b1}},
        ch0_init_phase_i,
        1'b0,
        {(ChFilterWidth - 1) {1'b1}}
      };
    else
      initial_phase = {
        4'hF,
        1'b0,
        {(ChFilterWidth - 1) {1'b1}},
        4'hF,
        1'b0,
        {(ChFilterWidth - 1) {1'b1}},
        4'hF,
        1'b0,
        {(ChFilterWidth - 1) {1'b1}},
        4'hF,
        1'b0,
        {(ChFilterWidth - 1) {1'b1}}
      };
  end
  ePortRxReg #(
      .WIDTH(7)
  ) phase_select_filter_regs[3:0] (
      .rst(reg_reset),
      .clk(clk_40_i),
      .in(phase_select_filter_next),
      .load(phase_select_filter_regs_load),
      .out(phase_select_filter),
      .default_value(initial_phase)
  );

  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  // - transition_count register - - - - - - - - - - - - - - - - - - - - - -
  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

  // this register is used only in continuous tracking mode
  reg [3:0] transition_count_regs_load;
  always @* begin
    transition_count_regs_load = 4'b0;
    if (enable_channel_i [channel] && (track_mode_i==EportRxTrackingModeContinous || track_mode_i==EportRxTrackingModeContinousInitialPhase) )
      transition_count_regs_load[channel] = 1'b1;

    if (enable_channel_i[channel] && track_mode_i != EportRxTrackingModeFixed && ~channel_locked_o[channel])
      transition_count_regs_load[channel] = 1'b1;

  end


  ePortRxReg #(
      .WIDTH(6)
  ) transition_count_regs[3:0] (
      .rst(reg_reset),
      .clk(clk_40_i),
      .in(transition_count_next),
      .load(transition_count_regs_load),
      .out(transition_count),
      .default_value(24'b0)
  );

  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  // - locked register - - - - - - - - - - - - - - - - - - - - - - - - - - - -
  // - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -

  reg [3:0] locked_regs_load;
  always @* begin
    locked_regs_load = 4'b0;
    if ( enable_channel_i [channel] &&  track_mode_i==EportRxTrackingModeAutoStartup && ~channel_locked_o[channel] )
      locked_regs_load[channel] = 1'b1;

    if (enable_channel_i [channel] && (track_mode_i==EportRxTrackingModeContinous || track_mode_i==EportRxTrackingModeContinousInitialPhase))
      locked_regs_load[channel] = 1'b1;
  end

  reg [3:0] initial_lock;
  always @(track_mode_i or enable_channel_i) begin
    initial_lock = 4'b0000;
    if (track_mode_i == EportRxTrackingModeFixed) initial_lock = 4'b1111;
    else if (track_mode_i == EportRxTrackingModeContinousInitialPhase) initial_lock = 4'b1111;
    else begin
      initial_lock[3] = !enable_channel_i[3];
      initial_lock[2] = !enable_channel_i[2];
      initial_lock[1] = !enable_channel_i[1];
      initial_lock[0] = !enable_channel_i[0];
    end
  end

  ePortRxReg #(
      .WIDTH(1)
  ) locked_regs[3:0] (
      .rst(reg_reset),
      .clk(clk_40_i),
      .in(channel_locked_next),
      .load(locked_regs_load),
      .out(channel_locked_o),
      .default_value(initial_lock)
  );


  // Next channel logic
  always @(channel or reset_channel_i) begin
    if (reset_channel_i) channel_next = #1 2'b0;
    else channel_next = #1 channel + 2'b01;
  end

  always @(posedge clk_40_i) begin
    channel <= #1 channel_next_voted;
  end

  integer i, j;

  // Edge detection
  reg [3:0] first_transition, target;

  localparam NoTransition = 4'hF;

  wire [2:0] phase_select_chn_zero = phase_select_chn;
  wire [2:0] phase_select_chn_plus1 = phase_select_chn + 1;
  wire [2:0] phase_select_chn_plus2 = phase_select_chn + 2;
  wire [2:0] phase_select_chn_minus1 = phase_select_chn - 1;
  wire [2:0] phase_select_chn_minus2 = phase_select_chn - 2;

  always @* begin
    first_transition = NoTransition;
    target = NoTransition;
    phase_select_filter_next = phase_select_filter_chn;
    transition_count_next = transition_count_chn;


    for (i = 13; i > 0; i = i - 1) begin
      if (bit_edge_chn[i]) first_transition = i % 8;
    end
    if (track_mode_i == EportRxTrackingModeContinousInitialPhase && train_chn) begin
      phase_select_filter_next = {init_phase_chn, 1'b0, {(ChFilterWidth - 1) {1'b1}}};
      transition_count_next = 0;
    end else if (first_transition != NoTransition) begin

      target = first_transition + ChTargetEdgeDistance;

      // after reset phase_select_filter_chn is 0
      if ((phase_select_chn == 4'hF) || train_chn) begin
        // store only edges on the beginning of the delay line
        phase_select_filter_next = {target, 1'b0, {(ChFilterWidth - 1) {1'b1}}};
        transition_count_next = 0;
      end else begin
        if (target[2:0] == phase_select_chn_zero[2:0]) begin
          // here we are counting good transitions when the channel is still unlocked
          if (!locked_chn) transition_count_next = transition_count_chn + 1;
          else
            transition_count_next = 0; // if we have good transition when locked, we reset bad transition counter
        end else if (target[2:0] == phase_select_chn_plus1 || target[2:0] == phase_select_chn_plus2) begin
          // if we are in the locking phase, we don't allow phase to be larger than 11
          if (!locked_chn && phase_select_filter_chn == 7'b1011111)  // phaseSelect == 11.7
            phase_select_filter_next = 7'b0100000;  // jump to 4.0
          else if (phase_select_filter_chn < 7'b1110111)
            phase_select_filter_next = phase_select_filter_chn + 1;
        end
          else if (target[2:0]==phase_select_chn_minus1 || target[2:0]==phase_select_chn_minus2)
            begin
          // if we are in the locking phase, we don't allow phase to be lower than 4
          if (!locked_chn && phase_select_filter_chn == 7'b0100000)  // phaseSelect == 4.0
            phase_select_filter_next = 7'b1011111;  // jump to 11.7
          else if (phase_select_filter_chn > 7'b0000001)
            phase_select_filter_next = phase_select_filter_chn - 1;
        end else begin
          // here we are counting bad transitions when the channel is already locked
          if (locked_chn) transition_count_next = transition_count_chn + 1;

        end

      end
    end

    // Lock detection logic
    if (reset_chn) begin
      case (track_mode_i)
        EportRxTrackingModeFixed:                 channel_locked_next = 1'b1;
        EportRxTrackingModeAutoStartup:           channel_locked_next = !enable_chn;
        EportRxTrackingModeContinous:             channel_locked_next = !enable_chn;
        EportRxTrackingModeContinousInitialPhase: channel_locked_next = 1'b1;
        default:                                  channel_locked_next = 1'b1;
      endcase
    end else begin
      channel_locked_next = locked_chn;

      case (track_mode_i)
        EportRxTrackingModeFixed: channel_locked_next = 1'b1;

        EportRxTrackingModeAutoStartup: begin
          // if we have enough good transitions go to locked state
          if (!locked_chn && transition_count_chn == COUNTERFULL) begin
            channel_locked_next   = 1'b1;
            transition_count_next = 0;
          end
        end

        EportRxTrackingModeContinous, EportRxTrackingModeContinousInitialPhase: begin
          // if we have too many bad transitions go to unlocked state
          if (locked_chn &&
                        transition_count_chn==COUNTERFULL &&
                        first_transition!=NoTransition &&
                        (track_mode_i!=EportRxTrackingModeContinous || !enable_re_init_i)
                       )
                      begin
            channel_locked_next = 1'b0;
            transition_count_next = 0;
            phase_select_filter_next = {target, 1'b0, {(ChFilterWidth - 1) {1'b1}}};
          end
          // if we have enough good transitions go to locked state
          if (!locked_chn && transition_count_chn == COUNTERFULL) begin
            channel_locked_next   = 1'b1;
            transition_count_next = 0;
          end
        end
        default: channel_locked_next = 1'b1;
      endcase
    end
  end

endmodule
