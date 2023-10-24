`include "clk_gen_uvc_interface.sv"
`include "pin_uvc_interface.sv"

module clk_gen_uvc_hvl_tb (clk_gen_uvc_tb_if tb_if);
    import uvm_pkg::*;

    clk_gen_uvc_interface clk_gen_if();
    assign tb_if.clk = clk_gen_if.clk;

    pin_uvc_interface rst_b_if();
    assign tb_if.rst_b = rst_b_if.pin;

    pin_uvc_interface enable_if();
    assign tb_if.enable = enable_if.pin;

    pin_uvc_interface div_if();
    assign div_if.pin = tb_if.div;

    initial begin
        uvm_config_db#(virtual clk_gen_uvc_interface)::set(null, "*sve_env.clk_env.agents[0]", "vif", clk_gen_if);
        uvm_config_db#(virtual pin_uvc_interface)::set(null, "*sve_env.pin_env.agents[0]", "vif", rst_b_if);
        uvm_config_db#(virtual pin_uvc_interface)::set(null, "*sve_env.pin_env.agents[1]", "vif", enable_if);
        uvm_config_db#(virtual pin_uvc_interface)::set(null, "*sve_env.pin_env.agents[2]", "vif", div_if);
    end
endmodule
