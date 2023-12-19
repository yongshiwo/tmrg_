interface lec_uplink_if;

    import lec_uplink_pkg::*;

    bit                      clk_10240;
    bit                      cfg_uplink_datarate;    //1'b0: 5.12Gbps, 1'b1: 10.24Gbps
    bit[1:0]                 cfg_tile_datarate;
    bit[NUM_HS_LINKS-1:0]    cfg_bypass_scrambling;
    bit[NUM_HS_LINKS-1:0]    cfg_bypass_interleaving;
    bit[NUM_HS_LINKS-1:0]    cfg_bypass_fec;
    bit[NUM_HS_LINKS-1:0]    enable;                 //Must be asserted after PLL is locked and data is valid
    bit[NUM_HS_LINKS-1:0]    ready;                  //Will be asserted by the module when the data is locked and correctly deserialized
    logic[NUM_HS_LINKS-1:0]  dat_i;
    bit[NUM_TILE_INPUTS-1:0] dat_o;
endinterface
