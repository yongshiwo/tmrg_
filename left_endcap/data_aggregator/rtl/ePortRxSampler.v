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
 *  file: ePortRxSampler.v
 *
 *  ePortRxSampler
 *
 *  History:
 *  2011/09/30 Paulo Moreira : Created
 *  2015/08/19 Szymon Kulis  : Modified for lpGBTX
 *  2023/06/20 Piotr Dorosz  : Adapted for MOSAIX
 *
 **/

module ePortRxSampler (
    // Control:
    input [3:0] ch0_sample_select_grey,
    input [3:0] ch1_sample_select_grey,
    input [3:0] ch2_sample_select_grey,
    input [3:0] ch3_sample_select_grey,

    // clock:
    input [3:0] sampling_clocks,
    input [3:0] edge_clock,

    // Input serial data, multiple phases:
    input [14:0] ch0_serial_data_phases,
    input [14:0] ch1_serial_data_phases,
    input [14:0] ch2_serial_data_phases,
    input [14:0] ch3_serial_data_phases,

    // Selected sample:
    output ch0_serial_data_out,
    output ch1_serial_data_out,
    output ch2_serial_data_out,
    output ch3_serial_data_out,

    // Bit boundaries detection:
    output [13:1] ch0_bit_edge,
    output [13:1] ch1_bit_edge,
    output [13:1] ch2_bit_edge,
    output [13:1] ch3_bit_edge
);

  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // tmrg triplicate ch0_sample_select_grey
  // tmrg triplicate ch1_sample_select_grey
  // tmrg triplicate ch2_sample_select_grey
  // tmrg triplicate ch3_sample_select_grey
  // -------------------------------------------------------------------------- //


  ePortRxSamplerSlice eprxss0 (
      .sample_select_grey(ch0_sample_select_grey),
      .edge_clock(edge_clock[0]),
      .sampling_clock(sampling_clocks[0]),
      .serial_data_phases(ch0_serial_data_phases),
      .serial_data_out(ch0_serial_data_out),
      .bit_edge(ch0_bit_edge)
  );

  ePortRxSamplerSlice eprxss1 (
      .sample_select_grey(ch1_sample_select_grey),
      .edge_clock(edge_clock[1]),
      .sampling_clock(sampling_clocks[1]),
      .serial_data_phases(ch1_serial_data_phases),
      .serial_data_out(ch1_serial_data_out),
      .bit_edge(ch1_bit_edge)
  );

  ePortRxSamplerSlice eprxss2 (
      .sample_select_grey(ch2_sample_select_grey),
      .edge_clock(edge_clock[2]),
      .sampling_clock(sampling_clocks[2]),
      .serial_data_phases(ch2_serial_data_phases),
      .serial_data_out(ch2_serial_data_out),
      .bit_edge(ch2_bit_edge)
  );

  ePortRxSamplerSlice eprxss3 (
      .sample_select_grey(ch3_sample_select_grey),
      .edge_clock(edge_clock[3]),
      .sampling_clock(sampling_clocks[3]),
      .serial_data_phases(ch3_serial_data_phases),
      .serial_data_out(ch3_serial_data_out),
      .bit_edge(ch3_bit_edge)
  );

endmodule
