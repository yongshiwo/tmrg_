package mosaix_shared_pkg;

    parameter int NUM_RSUS          = 12;
    parameter int NUM_TILES_PER_RSU = 12;
    parameter int NUM_HS_LINKS      = 8;
    parameter int NUM_TILES         = 144;

    typedef enum bit {
        MOSAIX_TOP = 1'b0,
        MOSAIX_BOT = 1'b1
    } mosaix_top_bot_e;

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
        CLK_GCLK = 0, //320MHz
        CLK_SC,
        CLK_PM,
        CLK_10G,
        CLK_160M
    } clk_idx_e;

    clk_idx_e tile_clks[2] = '{
        CLK_160M,
        CLK_SC
    };

    clk_idx_e lec_clks[5] = '{
        CLK_GCLK,
        CLK_SC,
        CLK_PM,
        CLK_10G,
        CLK_160M
    };

    int lec_base_clk_period_fs = 97_656;
    int lec_clk_ratio[clk_idx_e] = '{
        CLK_10G     : 1,    //  10 GHz
        CLK_GCLK    : 32,   // 320 MHz
        CLK_160M    : 64,   // 160 MHz
        CLK_SC      : 512,  //  20 MHz (for 10Mbps slow control with manchester encoding)
        CLK_PM      : 512,  //  20 MHz (for 10Mbps slow control with manchester encoding)
        default     : 0
    };
    int lec_max_clk_ratio = 512;

    int tile_base_clk_period_ps = 6250;
    int tile_clk_ratio[clk_idx_e] = '{
        CLK_160M    : 1,   // 160 MHz
        CLK_SC      : 16,  //  10 MHz
        default     : 0
    };
    int tile_max_clk_ratio = 16;

endpackage
