interface lec_uplink_if;

    import mosaix_shared_pkg::*;

    bit                     clk_10240;
    lec_uplink_datarate_e   cfg_uplink_datarate;
    tile_uplink_datarate_e  cfg_tile_datarate;
    bit[NUM_HS_LINKS-1:0]   cfg_bypass_scrambling;
    bit[NUM_HS_LINKS-1:0]   cfg_bypass_interleaving;
    bit[NUM_HS_LINKS-1:0]   cfg_bypass_fec;
    bit[NUM_HS_LINKS-1:0]   enable;                 //Must be asserted after PLL is locked and data is valid
    bit[NUM_HS_LINKS-1:0]   ready;                  //Will be asserted by the module when the data is locked and correctly deserialized
    logic[NUM_HS_LINKS-1:0] dat_i;
    bit[NUM_TILES-1:0]      dat_o;

    modport drv (
        output cfg_uplink_datarate,
        output cfg_tile_datarate,
        output cfg_bypass_scrambling,
        output cfg_bypass_interleaving,
        output cfg_bypass_fec,
        output enable,
        input  ready
    );

    modport mon (
        input cfg_uplink_datarate,
        input cfg_tile_datarate,
        input cfg_bypass_scrambling,
        input cfg_bypass_interleaving,
        input cfg_bypass_fec,
        input enable,
        input ready
    );

    modport bfm (
        input  cfg_uplink_datarate,
        input  cfg_tile_datarate,
        input  cfg_bypass_scrambling,
        input  cfg_bypass_interleaving,
        input  cfg_bypass_fec,
        input  enable,
        output ready,
        input  clk_10240,
        input  dat_i,
        output dat_o
    );

endinterface
