package lec_env_pkg;
    import uvm_pkg::* ;
    import slow_control_pkg::* ;
    import clk_gen_pkg::* ;
    import sc_lec_regs_pkg::*;

    `include "uvm_macros.svh"

    typedef enum bit {
        LPGBT_RX_DATARATE_5G  = 1'b0,
        LPGBT_RX_DATARATE_10G = 1'b1
    } lpgbt_rx_datarate_e;

    typedef enum bit[1:0] {
        TILE_DATARATE_0MBPS   = 2'b00,
        TILE_DATARATE_40MBPS  = 2'b01,
        TILE_DATARATE_80MBPS  = 2'b10,
        TILE_DATARATE_160MBPS = 2'b11
    } tile_datarate_e;

    `include "lec_vsqr.sv"
    `include "lec_env_cfg.sv"
    `include "lec_env.sv"

    `include "lec_base_seq.sv"
    `include "lec_boot_seq.sv"

endpackage
