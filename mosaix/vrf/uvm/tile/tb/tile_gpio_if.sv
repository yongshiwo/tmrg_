`ifndef _TILE_GPIO_IF__SV
`define _TILE_GPIO_IF__SV
interface tile_gpio_if;
    bit rst_b;
    bit sync;
    bit [4:0] addr;
endinterface
`endif
