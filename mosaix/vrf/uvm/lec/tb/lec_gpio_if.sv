`ifndef _LEC_GPIO_IF__SV
`define _LEC_GPIO_IF__SV
interface lec_gpio_if;
    import lec_env_pkg::*;

    bit rst_b;
    bit sync;

    bit [7:0] uplink_bfm_enable;
    bit [7:0] uplink_bfm_ready;
    bit       uplink_bfm_cfg_uplink_datarate;
    bit       uplink_bfm_cfg_tile_datarate;
    bit [7:0] uplink_bfm_cfg_bypass_scrambler;
    bit [7:0] uplink_bfm_cfg_bypass_fec;
    bit [7:0] uplink_bfm_cfg_bypass_interleaver;
endinterface
`endif
