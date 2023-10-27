`ifndef _TILE_TB_HDL__SV
`define _TILE_TB_HDL__SV
module tile_tb_hdl #(
    parameter SensorTileIndex    = 0,
    parameter Top1Bottom0        = 1,
    parameter FifoDepth          = 128,
    parameter NumberOfCols       = 156,
    parameter NumberOfRows       = 427,
    parameter NumberOfDoubleCols = NumberOfCols / 2,
    parameter DColRowAddrBitW    = $clog2(NumberOfRows) + 1,
    parameter SColRowAddrBitW    = $clog2(NumberOfRows)
) (
    tile_tb_if tb_if
);
sensor_tile #(
    .SensorTileIndex    (SensorTileIndex    ),
    .Top1Bottom0        (Top1Bottom0        ),
    .FifoDepth          (FifoDepth          ),
    .NumberOfCols       (NumberOfCols       ),
    .NumberOfRows       (NumberOfRows       ),
    .NumberOfDoubleCols (NumberOfDoubleCols ),
    .DColRowAddrBitW    (DColRowAddrBitW    ),
    .SColRowAddrBitW    (SColRowAddrBitW    )
) dut (
    // control
    .sbb_addr_p_i       (tb_if.sbb_addr_p       ), // static addr; this is quarter rsu address
    .sbb_addr_n_i       (tb_if.sbb_addr_n       ), // static addr; this is quarter rsu address
    .sbb_clk_p_i        (tb_if.sbb_clk_p        ), // 160 MHz clock
    .sbb_clk_n_i        (tb_if.sbb_clk_n        ), // 160 MHz clock
    .sbb_rst_bar_p_i    (tb_if.sbb_rst_bar_p    ), // quasi-static, reset bar
    .sbb_rst_bar_n_i    (tb_if.sbb_rst_bar_n    ), // quasi-static, reset bar
    .sbb_sync_p_i       (tb_if.sbb_sync_p       ), // very slow clock (>1us), async
    .sbb_sync_n_i       (tb_if.sbb_sync_n       ), // very slow clock (>1us), async
    .sbb_scclk_p_i      (tb_if.sbb_scclk_p      ), // 2.5 MHz slow control clock
    .sbb_scclk_n_i      (tb_if.sbb_scclk_n      ), // 2.5 MHz slow control clock
    .sbb_scwr_p_i       (tb_if.sbb_scwr_p       ), // 2.5 Mbps slow control write line
    .sbb_scwr_n_i       (tb_if.sbb_scwr_n       ), // 2.5 Mbps slow control write line
    .sbb_scrd_p_o       (tb_if.sbb_scrd_p       ), // 2.5 Mbps slow control read line
    .sbb_scrd_n_o       (tb_if.sbb_scrd_n       ), // 2.5 Mbps slow control read line
    .sbb_tx_data_p_o    (tb_if.sbb_tx_data_p    ), // 160 Mbps readout line
    .sbb_tx_data_n_o    (tb_if.sbb_tx_data_n    ), // 160 Mbps readout line
    .sbb_pmclk_p_i      (tb_if.sbb_pmclk_p      ), // power mngt
    .sbb_pmclk_n_i      (tb_if.sbb_pmclk_n      ), // power mngt
    .sbb_pmrstb_p_i     (tb_if.sbb_pmrstb_p     ), // power mngt
    .sbb_pmrstb_n_i     (tb_if.sbb_pmrstb_n     ), // power mngt
    .sbb_pmwr_p_i       (tb_if.sbb_pmwr_p       ), // power mngt
    .sbb_pmwr_n_i       (tb_if.sbb_pmwr_n       ), // power mngt
    .sbb_pmrd_p_o       (tb_if.sbb_pmrd_p       ), // power mngt
    .sbb_pmrd_n_o       (tb_if.sbb_pmrd_n       ), // power mngt
    .imon_pad_io        (tb_if.imon_pad         ), // pad opening pin
    .vmon_pad_io        (tb_if.vmon_pad         ), // pad opening pin
    .vref_pad_io        (tb_if.vref_pad         )  // pad opening pin
);

endmodule
`endif
