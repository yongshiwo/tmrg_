package lec_uplink_pkg;

    parameter int NUM_HS_LINKS      = 8;
    parameter int NUM_TILE_INPUTS   = 144;
    parameter bit[1:0] TILE_DATARATE_160M = 2'b00;
    parameter bit[1:0] TILE_DATARATE_80M  = 2'b01;
    parameter bit[1:0] TILE_DATARATE_40M  = 2'b10;

endpackage
