`ifndef _LEC_GPIO_IF__SV
`define _LEC_GPIO_IF__SV
interface lec_gpio_if;
    import lec_env_pkg::*;

    bit rst_b;
    bit sync;

    bit lpgbt_rx_en;
    lpgbt_rx_datarate_e lpgbt_rx_datarate;
    tile_datarate_e top_tile_datarate[72];
    tile_datarate_e bot_tile_datarate[72];
endinterface
`endif
