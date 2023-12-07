`ifndef _RSU_GPIO_IF__SV
`define _RSU_GPIO_IF__SV
interface rsu_gpio_if;
    bit rst_b;
    bit sync;
    bit [4:0] addr;
endinterface
`endif
