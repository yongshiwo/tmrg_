`include "pin_uvc_tb_params.svh"

interface pin_uvc_tb_interface;
    logic clk;

    logic rst_pin;
    logic div_clk_pin;
    logic enable_pin;

    always begin
        clk = '0;
        #(`CLK_PERIOD/2*`TIME_BASE_UNIT);
        clk = '1;
        #(`CLK_PERIOD/2*`TIME_BASE_UNIT);
    end
endinterface
