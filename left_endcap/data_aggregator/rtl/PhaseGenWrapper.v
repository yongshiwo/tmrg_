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
 *  file: PhaseGenWrapper.v
 *
 *  PhaseGenWrapper
 *
 *  History:
 *  2016/06/08 Szymon Kulis  : Created
 *  2023/06/20 Piotr Dorosz  : Adapted for MOSAIX
 *  2023/09/28 Piotr Dorosz  : Placed 24 delay lines inside
 *
 **/

module PhaseGenWrapper (
    // power
    //    input          VDD,
    //    input          VSS,
    // Sampling clock
    input [3:0] sampling_clocks_lr0_i,
    input [3:0] sampling_clocks_lr1_i,
    input [3:0] sampling_clocks_lr2_i,
    input [3:0] sampling_clocks_lr3_i,
    input [3:0] sampling_clocks_lr4_i,
    input [3:0] sampling_clocks_lr5_i,

    // Delay line controll
    input [3:0] enable_lr0_i,  // to be assigned
    input [3:0] enable_lr1_i,  // to be assigned
    input [3:0] enable_lr2_i,  // to be assigned
    input [3:0] enable_lr3_i,  // to be assigned
    input [3:0] enable_lr4_i,  // to be assigned
    input [3:0] enable_lr5_i,  // to be assigned

    // Delay line enable signals LR0
    input [14:0] ch0_cell_enable_lr0_i,  // to be assigned
    input [14:0] ch1_cell_enable_lr0_i,  // to be assigned
    input [14:0] ch2_cell_enable_lr0_i,  // to be assigned
    input [14:0] ch3_cell_enable_lr0_i,  // to be assigned
    input [14:0] ch0_cell_buffer_enable_lr0_i,  // to be assigned
    input [14:0] ch1_cell_buffer_enable_lr0_i,  // to be assigned
    input [14:0] ch2_cell_buffer_enable_lr0_i,  // to be assigned
    input [14:0] ch3_cell_buffer_enable_lr0_i,  // to be assigned
    // Delay line enable signals LR1
    input [14:0] ch0_cell_enable_lr1_i,  // to be assigned
    input [14:0] ch1_cell_enable_lr1_i,  // to be assigned
    input [14:0] ch2_cell_enable_lr1_i,  // to be assigned
    input [14:0] ch3_cell_enable_lr1_i,  // to be assigned
    input [14:0] ch0_cell_buffer_enable_lr1_i,  // to be assigned
    input [14:0] ch1_cell_buffer_enable_lr1_i,  // to be assigned
    input [14:0] ch2_cell_buffer_enable_lr1_i,  // to be assigned
    input [14:0] ch3_cell_buffer_enable_lr1_i,  // to be assigned
    // Delay line enable signals LR2
    input [14:0] ch0_cell_enable_lr2_i,  // to be assigned
    input [14:0] ch1_cell_enable_lr2_i,  // to be assigned
    input [14:0] ch2_cell_enable_lr2_i,  // to be assigned
    input [14:0] ch3_cell_enable_lr2_i,  // to be assigned
    input [14:0] ch0_cell_buffer_enable_lr2_i,  // to be assigned
    input [14:0] ch1_cell_buffer_enable_lr2_i,  // to be assigned
    input [14:0] ch2_cell_buffer_enable_lr2_i,  // to be assigned
    input [14:0] ch3_cell_buffer_enable_lr2_i,  // to be assigned
    // Delay line enable signals LR3
    input [14:0] ch0_cell_enable_lr3_i,  // to be assigned
    input [14:0] ch1_cell_enable_lr3_i,  // to be assigned
    input [14:0] ch2_cell_enable_lr3_i,  // to be assigned
    input [14:0] ch3_cell_enable_lr3_i,  // to be assigned
    input [14:0] ch0_cell_buffer_enable_lr3_i,  // to be assigned
    input [14:0] ch1_cell_buffer_enable_lr3_i,  // to be assigned
    input [14:0] ch2_cell_buffer_enable_lr3_i,  // to be assigned
    input [14:0] ch3_cell_buffer_enable_lr3_i,  // to be assigned
    // Delay line enable signals LR4
    input [14:0] ch0_cell_enable_lr4_i,  // to be assigned
    input [14:0] ch1_cell_enable_lr4_i,  // to be assigned
    input [14:0] ch2_cell_enable_lr4_i,  // to be assigned
    input [14:0] ch3_cell_enable_lr4_i,  // to be assigned
    input [14:0] ch0_cell_buffer_enable_lr4_i,  // to be assigned
    input [14:0] ch1_cell_buffer_enable_lr4_i,  // to be assigned
    input [14:0] ch2_cell_buffer_enable_lr4_i,  // to be assigned
    input [14:0] ch3_cell_buffer_enable_lr4_i,  // to be assigned
    // Delay line enable signals LR5
    input [14:0] ch0_cell_enable_lr5_i,  // to be assigned
    input [14:0] ch1_cell_enable_lr5_i,  // to be assigned
    input [14:0] ch2_cell_enable_lr5_i,  // to be assigned
    input [14:0] ch3_cell_enable_lr5_i,  // to be assigned
    input [14:0] ch0_cell_buffer_enable_lr5_i,  // to be assigned
    input [14:0] ch1_cell_buffer_enable_lr5_i,  // to be assigned
    input [14:0] ch2_cell_buffer_enable_lr5_i,  // to be assigned
    input [14:0] ch3_cell_buffer_enable_lr5_i,  // to be assigned

    // Delay lines inputs:
    input [3:0] serial_data_lr0_i,
    input [3:0] serial_data_lr1_i,
    input [3:0] serial_data_lr2_i,
    input [3:0] serial_data_lr3_i,
    input [3:0] serial_data_lr4_i,
    input [3:0] serial_data_lr5_i,

    // Delay line outputs
    output [14:0] gen_phases_ch0_lr0_o,
    output [14:0] gen_phases_ch1_lr0_o,
    output [14:0] gen_phases_ch2_lr0_o,
    output [14:0] gen_phases_ch3_lr0_o,
    output [14:0] gen_phases_ch0_lr1_o,
    output [14:0] gen_phases_ch1_lr1_o,
    output [14:0] gen_phases_ch2_lr1_o,
    output [14:0] gen_phases_ch3_lr1_o,
    output [14:0] gen_phases_ch0_lr2_o,
    output [14:0] gen_phases_ch1_lr2_o,
    output [14:0] gen_phases_ch2_lr2_o,
    output [14:0] gen_phases_ch3_lr2_o,
    output [14:0] gen_phases_ch0_lr3_o,
    output [14:0] gen_phases_ch1_lr3_o,
    output [14:0] gen_phases_ch2_lr3_o,
    output [14:0] gen_phases_ch3_lr3_o,
    output [14:0] gen_phases_ch0_lr4_o,
    output [14:0] gen_phases_ch1_lr4_o,
    output [14:0] gen_phases_ch2_lr4_o,
    output [14:0] gen_phases_ch3_lr4_o,
    output [14:0] gen_phases_ch0_lr5_o,
    output [14:0] gen_phases_ch1_lr5_o,
    output [14:0] gen_phases_ch2_lr5_o,
    output [14:0] gen_phases_ch3_lr5_o
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // -------------------------------------------------------------------------- //

  phase_generator phase_generator (
      // Sampling clocks
      .sampling_clocks_lr0_i(sampling_clocks_lr0_i),
      .sampling_clocks_lr1_i(sampling_clocks_lr1_i),
      .sampling_clocks_lr2_i(sampling_clocks_lr2_i),
      .sampling_clocks_lr3_i(sampling_clocks_lr3_i),
      .sampling_clocks_lr4_i(sampling_clocks_lr4_i),
      .sampling_clocks_lr5_i(sampling_clocks_lr5_i),

      // Delay line controll
      .enable_lr0_i(enable_lr0_i),
      .enable_lr1_i(enable_lr1_i),
      .enable_lr2_i(enable_lr2_i),
      .enable_lr3_i(enable_lr3_i),
      .enable_lr4_i(enable_lr4_i),
      .enable_lr5_i(enable_lr5_i),

      .ch0_cell_enable_lr0_i(ch0_cell_enable_lr0_i),
      .ch1_cell_enable_lr0_i(ch1_cell_enable_lr0_i),
      .ch2_cell_enable_lr0_i(ch2_cell_enable_lr0_i),
      .ch3_cell_enable_lr0_i(ch3_cell_enable_lr0_i),
      .ch0_cell_buffer_enable_lr0_i(ch0_cell_buffer_enable_lr0_i),
      .ch1_cell_buffer_enable_lr0_i(ch1_cell_buffer_enable_lr0_i),
      .ch2_cell_buffer_enable_lr0_i(ch2_cell_buffer_enable_lr0_i),
      .ch3_cell_buffer_enable_lr0_i(ch3_cell_buffer_enable_lr0_i),

      .ch0_cell_enable_lr1_i(ch0_cell_enable_lr1_i),
      .ch1_cell_enable_lr1_i(ch1_cell_enable_lr1_i),
      .ch2_cell_enable_lr1_i(ch2_cell_enable_lr1_i),
      .ch3_cell_enable_lr1_i(ch3_cell_enable_lr1_i),
      .ch0_cell_buffer_enable_lr1_i(ch0_cell_buffer_enable_lr1_i),
      .ch1_cell_buffer_enable_lr1_i(ch1_cell_buffer_enable_lr1_i),
      .ch2_cell_buffer_enable_lr1_i(ch2_cell_buffer_enable_lr1_i),
      .ch3_cell_buffer_enable_lr1_i(ch3_cell_buffer_enable_lr1_i),

      .ch0_cell_enable_lr2_i(ch0_cell_enable_lr2_i),
      .ch1_cell_enable_lr2_i(ch1_cell_enable_lr2_i),
      .ch2_cell_enable_lr2_i(ch2_cell_enable_lr2_i),
      .ch3_cell_enable_lr2_i(ch3_cell_enable_lr2_i),
      .ch0_cell_buffer_enable_lr2_i(ch0_cell_buffer_enable_lr2_i),
      .ch1_cell_buffer_enable_lr2_i(ch1_cell_buffer_enable_lr2_i),
      .ch2_cell_buffer_enable_lr2_i(ch2_cell_buffer_enable_lr2_i),
      .ch3_cell_buffer_enable_lr2_i(ch3_cell_buffer_enable_lr2_i),

      .ch0_cell_enable_lr3_i(ch0_cell_enable_lr3_i),
      .ch1_cell_enable_lr3_i(ch1_cell_enable_lr3_i),
      .ch2_cell_enable_lr3_i(ch2_cell_enable_lr3_i),
      .ch3_cell_enable_lr3_i(ch3_cell_enable_lr3_i),
      .ch0_cell_buffer_enable_lr3_i(ch0_cell_buffer_enable_lr3_i),
      .ch1_cell_buffer_enable_lr3_i(ch1_cell_buffer_enable_lr3_i),
      .ch2_cell_buffer_enable_lr3_i(ch2_cell_buffer_enable_lr3_i),
      .ch3_cell_buffer_enable_lr3_i(ch3_cell_buffer_enable_lr3_i),

      .ch0_cell_enable_lr4_i(ch0_cell_enable_lr4_i),
      .ch1_cell_enable_lr4_i(ch1_cell_enable_lr4_i),
      .ch2_cell_enable_lr4_i(ch2_cell_enable_lr4_i),
      .ch3_cell_enable_lr4_i(ch3_cell_enable_lr4_i),
      .ch0_cell_buffer_enable_lr4_i(ch0_cell_buffer_enable_lr4_i),
      .ch1_cell_buffer_enable_lr4_i(ch1_cell_buffer_enable_lr4_i),
      .ch2_cell_buffer_enable_lr4_i(ch2_cell_buffer_enable_lr4_i),
      .ch3_cell_buffer_enable_lr4_i(ch3_cell_buffer_enable_lr4_i),

      .ch0_cell_enable_lr5_i(ch0_cell_enable_lr5_i),
      .ch1_cell_enable_lr5_i(ch1_cell_enable_lr5_i),
      .ch2_cell_enable_lr5_i(ch2_cell_enable_lr5_i),
      .ch3_cell_enable_lr5_i(ch3_cell_enable_lr5_i),
      .ch0_cell_buffer_enable_lr5_i(ch0_cell_buffer_enable_lr5_i),
      .ch1_cell_buffer_enable_lr5_i(ch1_cell_buffer_enable_lr5_i),
      .ch2_cell_buffer_enable_lr5_i(ch2_cell_buffer_enable_lr5_i),
      .ch3_cell_buffer_enable_lr5_i(ch3_cell_buffer_enable_lr5_i),

      // Delay lines inputs:
      .serial_data_lr0_i(serial_data_lr0_i),
      .serial_data_lr1_i(serial_data_lr1_i),
      .serial_data_lr2_i(serial_data_lr2_i),
      .serial_data_lr3_i(serial_data_lr3_i),
      .serial_data_lr4_i(serial_data_lr4_i),
      .serial_data_lr5_i(serial_data_lr5_i),

      // Delay line outputs
      .gen_phases_ch0_lr0_o(gen_phases_ch0_lr0_o),
      .gen_phases_ch1_lr0_o(gen_phases_ch1_lr0_o),
      .gen_phases_ch2_lr0_o(gen_phases_ch2_lr0_o),
      .gen_phases_ch3_lr0_o(gen_phases_ch3_lr0_o),

      .gen_phases_ch0_lr1_o(gen_phases_ch0_lr1_o),
      .gen_phases_ch1_lr1_o(gen_phases_ch1_lr1_o),
      .gen_phases_ch2_lr1_o(gen_phases_ch2_lr1_o),
      .gen_phases_ch3_lr1_o(gen_phases_ch3_lr1_o),

      .gen_phases_ch0_lr2_o(gen_phases_ch0_lr2_o),
      .gen_phases_ch1_lr2_o(gen_phases_ch1_lr2_o),
      .gen_phases_ch2_lr2_o(gen_phases_ch2_lr2_o),
      .gen_phases_ch3_lr2_o(gen_phases_ch3_lr2_o),

      .gen_phases_ch0_lr3_o(gen_phases_ch0_lr3_o),
      .gen_phases_ch1_lr3_o(gen_phases_ch1_lr3_o),
      .gen_phases_ch2_lr3_o(gen_phases_ch2_lr3_o),
      .gen_phases_ch3_lr3_o(gen_phases_ch3_lr3_o),

      .gen_phases_ch0_lr4_o(gen_phases_ch0_lr4_o),
      .gen_phases_ch1_lr4_o(gen_phases_ch1_lr4_o),
      .gen_phases_ch2_lr4_o(gen_phases_ch2_lr4_o),
      .gen_phases_ch3_lr4_o(gen_phases_ch3_lr4_o),

      .gen_phases_ch0_lr5_o(gen_phases_ch0_lr5_o),
      .gen_phases_ch1_lr5_o(gen_phases_ch1_lr5_o),
      .gen_phases_ch2_lr5_o(gen_phases_ch2_lr5_o),
      .gen_phases_ch3_lr5_o(gen_phases_ch3_lr5_o)
  );

endmodule
