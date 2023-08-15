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
 *
 *  original name: ePortRxGroup
 *
 *  History:
 *  2011/10/03 Paulo Moreira   : Created
 *  2011/10/25 Sandro Bonacini : Modified
 *  2015/06/26 Szymon Kulis    : Untriplicated
 *  2015/08/14 Szymon Kulis    : Modified for lpGBT
 *  2023/06/20 Piotr Dorosz    : Adapted for MOSAIX
 *
 **/


module line_receiver (
    // Clocks inputs:
    input clk_40_i,
    input clk_40fsm_i,
    input clk_80_i,
    input clk_160_i,

    // Serial data inputs:
    input [3:0] serial_data_i,

    // Control inputs:
    input       data_gating_enable_i,
    input       enable_re_init_i,
    input [1:0] track_mode_i,
    input [3:0] enable_channel_i,
    input       reset_channels_i,
    input [3:0] train_channel_i,
    input [3:0] init_phase_ch0_i,
    input [3:0] init_phase_ch1_i,
    input [3:0] init_phase_ch2_i,
    input [3:0] init_phase_ch3_i,
    input [3:0] prbs_cnt_i,
    input       prbs_mode_i,
    input       prbs_on_i,

    // Data outputs:
    output [15:0] data_o,

    // Control outputs:
    output [3:0] locked_phase_ch0_o,
    output [3:0] locked_phase_ch1_o,
    output [3:0] locked_phase_ch2_o,
    output [3:0] locked_phase_ch3_o,
    output [3:0] prbs_error_o,
    output [3:0] prbs_valid_o,

    // Status outputs:
    output [3:0] channel_locked_o
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default triplicate
  // tmrg do_not_triplicate serial_data_i
  // tmrg do_not_triplicate VDD VSS
  // tmrg do_not_triplicate phase_generator
  // tmrg do_not_triplicate sampling_clocks re_sampling_clocks
  // tmrg do_not_triplicate ch0out
  // tmrg do_not_triplicate ch1out
  // tmrg do_not_triplicate ch2out
  // tmrg do_not_triplicate ch3out
  // tmrg do_not_triplicate serial_data_aligned
  // tmrg do_not_triplicate clk_80_i clk_160_i clk_40_i edge_clock
  // -------------------------------------------------------------------------- //


  wire [3:0] sampling_clocks;

  // sampling clock going to the resampling DFF
  wire [3:0] re_sampling_clocks;

  // 40Mhz clock to resample "edges" (xor outputs)
  wire [3:0] edge_clock;

  wire [14:0] cell_enable_ch0, cell_enable_ch1, cell_enable_ch2, cell_enable_ch3;

  wire [14:0] cell_buffer_enable_ch0, cell_buffer_enable_ch1, cell_buffer_enable_ch2, cell_buffer_enable_ch3;

  wire [14:0] ch0out, ch1out, ch2out, ch3out;

  // Bit boundaries detection:
  wire [13:1] bit_edge_ch0, bit_edge_ch1, bit_edge_ch2, bit_edge_ch3;

  // Serial Data
  wire [3:0] serial_data_aligned;

  // Group is enabled when any of the channels is enabled
  wire enable_group = |enable_channel_i;

  // Deserializer clocks
  wire clk_40_des;
  wire clk_80_des;  // tmrg do_not_triplicate clk_80_des
  wire clk_160_des;  // tmrg do_not_triplicate clk_160_des

  wire [3:0] enable_edge_clock;

  wire [3:0] phase_select_grey_ch0,
           phase_select_grey_ch1,
           phase_select_grey_ch2,
           phase_select_grey_ch3;

  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  // Phase Generator ------------------------------------------------------------------------------------------------------------------------------------------ //
  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  PhaseGenWrapper phase_generator (
      // Sampling clocks
      .sampling_clocks_i(sampling_clocks),

      // Delay line controll
      .ch0_bias_enable_i(enable_channel_i[0]),
      .ch1_bias_enable_i(enable_channel_i[1]),
      .ch2_bias_enable_i(enable_channel_i[2]),
      .ch3_bias_enable_i(enable_channel_i[3]),

      .ch0_cell_enable_i(cell_enable_ch0),
      .ch1_cell_enable_i(cell_enable_ch1),
      .ch2_cell_enable_i(cell_enable_ch2),
      .ch3_cell_enable_i(cell_enable_ch3),

      .ch0_cell_buffer_enable_i(cell_buffer_enable_ch0),
      .ch1_cell_buffer_enable_i(cell_buffer_enable_ch1),
      .ch2_cell_buffer_enable_i(cell_buffer_enable_ch2),
      .ch3_cell_buffer_enable_i(cell_buffer_enable_ch3),

      // Delay lines inputs:
      .ch0_i(serial_data_i[0]),
      .ch1_i(serial_data_i[1]),
      .ch2_i(serial_data_i[2]),
      .ch3_i(serial_data_i[3]),

      // Delay line outputs
      .ch0_o(ch0out),
      .ch1_o(ch1out),
      .ch2_o(ch2out),
      .ch3_o(ch3out)
  );

  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  // Data Sampler ------------------------------------------------------------------------------------------------------------------------------------------- //
  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  ePortRxSampler data_sampler (
      // Control:
      .ch0_sample_select_grey(phase_select_grey_ch0),
      .ch1_sample_select_grey(phase_select_grey_ch1),
      .ch2_sample_select_grey(phase_select_grey_ch2),
      .ch3_sample_select_grey(phase_select_grey_ch3),

      // sampling clocks:
      .sampling_clocks(re_sampling_clocks),
      .edge_clock(edge_clock),

      // Input serial data, multiple phases:
      .ch0_serial_data_phases(ch0out),
      .ch1_serial_data_phases(ch1out),
      .ch2_serial_data_phases(ch2out),
      .ch3_serial_data_phases(ch3out),

      // Selected sample:
      .ch0_serial_data_out(serial_data_aligned[0]),
      .ch1_serial_data_out(serial_data_aligned[1]),
      .ch2_serial_data_out(serial_data_aligned[2]),
      .ch3_serial_data_out(serial_data_aligned[3]),

      // Bit boundaries detection:
      .ch0_bit_edge(bit_edge_ch0),
      .ch1_bit_edge(bit_edge_ch1),
      .ch2_bit_edge(bit_edge_ch2),
      .ch3_bit_edge(bit_edge_ch3)
  );

  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  // PRBS Checker ------------------------------------------------------------------------------------------------------------------------------------------- //
  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  prbs_checker prbs_checker (
      .clk_i(clk_160_des),
      .rst_i(reset_channels_i),
      .ch0_data_i(serial_data_aligned[0]),
      .ch1_data_i(serial_data_aligned[1]),
      .ch2_data_i(serial_data_aligned[2]),
      .ch3_data_i(serial_data_aligned[3]),
      .prbs_cnt_i(prbs_cnt_i),
      .prbs_mode_i(prbs_mode_i),
      .prbs_on_i(prbs_on_i),
      .prbs_valid_o(prbs_valid_o),
      .prbs_error_o(prbs_error_o)
  );

  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  // De-Serializer ------------------------------------------------------------------------------------------------------------------------------------------ //
  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  ePortRxDeSerializer de_serializer (
      // Input clocks:
      .clk_40_i (clk_40_des),
      .clk_80_i (clk_80_des),
      .clk_160_i(clk_160_des),

      // Serial data inputs:
      .phase_aligner_channels_i(serial_data_aligned),

      // Parallel data output;
      .data_o(data_o)
  );

  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  // Phase Selection ---------------------------------------------------------------------------------------------------------------------------------------- //
  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  ePortRxPhaseSelectionLogic phase_selection_logic (
      // Clocks inputs:
      .clk_40_i(clk_40fsm_i),

      // Bit boundaries detection inputs:
      .ch0_bit_edge_i(bit_edge_ch0),
      .ch1_bit_edge_i(bit_edge_ch1),
      .ch2_bit_edge_i(bit_edge_ch2),
      .ch3_bit_edge_i(bit_edge_ch3),

      // Control inputs:
      .enable_group_i(enable_group),
      .enable_re_init_i(enable_re_init_i),
      .data_gating_enable_i(data_gating_enable_i),
      .track_mode_i(track_mode_i),
      .enable_channel_i(enable_channel_i),
      .reset_channel_i(reset_channels_i),
      .train_channel_i(train_channel_i),
      .phase_select_channel0_i(init_phase_ch0_i),
      .phase_select_channel1_i(init_phase_ch1_i),
      .phase_select_channel2_i(init_phase_ch2_i),
      .phase_select_channel3_i(init_phase_ch3_i),

      // Control outputs:
      .phase_select_channel0_o(locked_phase_ch0_o),
      .phase_select_channel1_o(locked_phase_ch1_o),
      .phase_select_channel2_o(locked_phase_ch2_o),
      .phase_select_channel3_o(locked_phase_ch3_o),
      .phase_select_channel0_grey_o(phase_select_grey_ch0),
      .phase_select_channel1_grey_o(phase_select_grey_ch1),
      .phase_select_channel2_grey_o(phase_select_grey_ch2),
      .phase_select_channel3_grey_o(phase_select_grey_ch3),
      .ch0_cell_enable_o(cell_enable_ch0),
      .ch1_cell_enable_o(cell_enable_ch1),
      .ch2_cell_enable_o(cell_enable_ch2),
      .ch3_cell_enable_o(cell_enable_ch3),
      .ch0_cell_buffer_enable_o(cell_buffer_enable_ch0),
      .ch1_cell_buffer_enable_o(cell_buffer_enable_ch1),
      .ch2_cell_buffer_enable_o(cell_buffer_enable_ch2),
      .ch3_cell_buffer_enable_o(cell_buffer_enable_ch3),
      .enable_edge_clock_o(enable_edge_clock),

      // Status outputs:
      .channel_locked_o(channel_locked_o)
  );

  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  // Clock Selection ---------------------------------------------------------------------------------------------------------------------------------------- //
  // -------------------------------------------------------------------------------------------------------------------------------------------------------- //
  ePortRxClockSelectionLogic clock_selection_logic (
      // Clock inputs
      .clk_40fsm_i(clk_40fsm_i),
      .clk_40_i(clk_40_i),
      .clk_80_i(clk_80_i),
      .clk_160_i(clk_160_i),

      // Control inputs
      .enable_group(enable_group),
      .enable_channel(enable_channel_i),
      .enable_edge_clock(enable_edge_clock),

      // Clock outputs
      .clk_40_des_o(clk_40_des),
      .clk_80_des_o(clk_80_des),
      .clk_160_des_o(clk_160_des),
      .edge_clock(edge_clock),
      .sampling_clocks(sampling_clocks),
      .resampling_clocks(re_sampling_clocks)
  );

endmodule
