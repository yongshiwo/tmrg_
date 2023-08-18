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
 *  file: ePortRxGreyEncoder.v
 *
 *  History:
 *  2020/04/01 Szymon Kulis  : Created
 *
 **/

module ePortRxGreyEncoder (
    input [3:0] data_i,
    output reg [3:0] data_o
);
  // -------------------------------------------------------------------------- //
  // ------------- Triple Modular Redundancy Generator Directives ------------- //
  // -------------------------------------------------------------------------- //
  // tmrg default do_not_triplicate
  // tmrg triplicate data_i data_o
  // -------------------------------------------------------------------------- //
  // verilog_lint: waive-start explicit-function-lifetime

  function [3:0] binary2gray;
    input [3:0] value;
    integer i;
    begin
      binary2gray[3] = value[3];
      for (i = 3; i > 0; i = i - 1) binary2gray[i-1] = value[i] ^ value[i-1];
    end
  endfunction

  always @(data_i) data_o = binary2gray(data_i);
endmodule
