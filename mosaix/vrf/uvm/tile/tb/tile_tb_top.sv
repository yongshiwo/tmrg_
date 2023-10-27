`ifndef _TILE_TB_TOP__SV
`define _TILE_TB_TOP__SV
module tile_tb_top;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    parameter int SensorTileIndex    = 0;
    parameter int Top1Bottom0        = 1;
    parameter int FifoDepth          = 128;
    parameter int NumberOfCols       = 156;
    parameter int NumberOfRows       = 427;
    parameter int NumberOfDoubleCols = NumberOfCols / 2;
    parameter int DColRowAddrBitW    = $clog2(NumberOfRows) + 1;
    parameter int SColRowAddrBitW    = $clog2(NumberOfRows);

    tile_tb_if  tb_if();

    tile_tb_hdl #(
        .SensorTileIndex    (SensorTileIndex    ),
        .Top1Bottom0        (Top1Bottom0        ),
        .FifoDepth          (FifoDepth          ),
        .NumberOfCols       (NumberOfCols       ),
        .NumberOfRows       (NumberOfRows       ),
        .NumberOfDoubleCols (NumberOfDoubleCols ),
        .DColRowAddrBitW    (DColRowAddrBitW    ),
        .SColRowAddrBitW    (SColRowAddrBitW    )
    )tb_hdl(tb_if);

    tile_tb_hvl #(
        .SensorTileIndex    (SensorTileIndex    ),
        .Top1Bottom0        (Top1Bottom0        ),
        .FifoDepth          (FifoDepth          ),
        .NumberOfCols       (NumberOfCols       ),
        .NumberOfRows       (NumberOfRows       ),
        .NumberOfDoubleCols (NumberOfDoubleCols ),
        .DColRowAddrBitW    (DColRowAddrBitW    ),
        .SColRowAddrBitW    (SColRowAddrBitW    ),
        .IS_ACTIVE          (1'b1               ),
        .ENV_PATH           ("uvm_test_top.env" )
    )tb_hvl(tb_if);

    initial run_test();
endmodule
`endif
