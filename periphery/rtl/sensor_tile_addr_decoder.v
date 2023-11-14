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
**  2023/08/03 Pedro Leitao    : Created                                       *
**                                                                             *
********************************************************************************/


module sensor_tile_addr_decoder (
    input  wire       top1_bottom0_i,   // 0 -> bottom; 1 -> top
    input  wire [1:0] rsu_tile_addr_i,  // [1,3]'d : geographical address of tile per sbb
    input  wire [4:0] sbb_addr_i,       // [1,24]'d : address of sbb
    output wire [7:0] tile_addr_o       // {top_bottom(1b), rsu(5b), tile(2b)}
);
  // tmrg default triplicate

  assign tile_addr_o = {top1_bottom0_i, sbb_addr_i, rsu_tile_addr_i};

endmodule
