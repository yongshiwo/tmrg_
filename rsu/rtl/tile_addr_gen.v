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
**  2023/11/14 Pedro Leitao    : Created                                       *
**                                                                             *
********************************************************************************/

module tile_addr_gen #(
    parameter Top1Bottom0     = 1,
    parameter SensorTileIndex = 0
) (
    output wire top1_bottom0_o,
    output wire [1:0] rsu_tile_addr_o
);

  assign top1_bottom0_o = Top1Bottom0;

  assign rsu_tile_addr_o =
                      (SensorTileIndex == 0 | SensorTileIndex == 3 | SensorTileIndex == 6 | SensorTileIndex == 9) ? 2'd0 :
                      (SensorTileIndex == 1 | SensorTileIndex == 4 | SensorTileIndex == 7 | SensorTileIndex == 10) ? 2'd1 :
                      (SensorTileIndex == 2 | SensorTileIndex == 5 | SensorTileIndex == 8 | SensorTileIndex == 11) ? 2'd2 :
                      2'd3;
endmodule
