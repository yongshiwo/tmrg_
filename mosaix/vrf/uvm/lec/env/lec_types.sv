`ifndef _LEC_TYPES__SV
`define _LEC_TYPES__SV

typedef enum bit {
    LEC_UPLINK_DATARATE_5G  = 1'b0,
    LEC_UPLINK_DATARATE_10G = 1'b1
} lec_uplink_datarate_e;

typedef enum bit[1:0] {
    TILE_UPLINK_DATARATE_160M = 2'b00,
    TILE_UPLINK_DATARATE_80M  = 2'b01,
    TILE_UPLINK_DATARATE_40M  = 2'b10
} tile_uplink_datarate_e;

typedef enum int {
    LEC_CLK_GCLK = 0,
    LEC_CLK_SC,
    LEC_CLK_PM,
    LEC_CLK_10G,
    LEC_CLK_160M
} lec_clk_idx_e;

`endif
