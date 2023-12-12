`ifndef _LEC_GPIO_IF__SV
`define _LEC_GPIO_IF__SV
interface lec_gpio_if;
    import lec_env_pkg::*;

    bit rst_b;
    bit sync;

    bit uplink_rx_en;
    lec_uplink_datarate_e uplink_datarate;
endinterface
`endif
