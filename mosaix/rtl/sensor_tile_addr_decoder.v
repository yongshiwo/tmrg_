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

`timescale 1ps / 1ps
module sensor_tile_addr_decoder #(
    parameter Top1Bottom0     = 1,
    parameter SensorTileIndex = 0   // 0'd - 11'd (4 bits)
) (
    input  wire [4:0] qrsu_addr_i,  // 0'd - 23'd
    output wire [6:0] tile_addr_o   // {rsu(4b), top_bottom(1b), tile(2b)}
);
  // tmrg default triplicate

  // top-bottom logic
  wire top_bottom;
  assign top_bottom = Top1Bottom0;

  // tile addr
  reg [1:0] tile_addr;
  assign tile_addr =
                      (SensorTileIndex == 0 | SensorTileIndex == 3 | SensorTileIndex == 6 | SensorTileIndex == 9) ? 2'd0 :
                      (SensorTileIndex == 1 | SensorTileIndex == 4 | SensorTileIndex == 7 | SensorTileIndex == 10) ? 2'd1 :
                      (SensorTileIndex == 2 | SensorTileIndex == 5 | SensorTileIndex == 8 | SensorTileIndex == 11) ? 2'd2 :
                      2'd3;

  assign tile_addr_o = {qrsu_addr_i, top_bottom, tile_addr};

endmodule
