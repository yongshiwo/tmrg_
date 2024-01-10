`include "pin_uvc_tb_params.svh"
`include "pin_uvc_interface.sv"

module pin_uvc_tb_hvl (pin_uvc_tb_interface tb_if);
    import uvm_pkg::*;
    import pin_uvc_hw_config_pkg::*;

    pin_uvc_interface rst_if();
    assign tb_if.rst_pin = rst_if.pin;

    pin_uvc_interface en_if();
    assign tb_if.enable_pin = en_if.pin;

    pin_uvc_interface div_clk_if();
    assign div_clk_if.pin = tb_if.div_clk_pin;

    initial begin
        pin_uvc_hw_config hw_cfg;

        hw_cfg = pin_uvc_hw_config::type_id::create("hw_cfg");
        hw_cfg.period = `CLK_PERIOD;
        hw_cfg.time_base = `TIME_BASE_UNIT;
        uvm_config_db#(pin_uvc_hw_config)::set(null, "", "hw_cfg", hw_cfg);

        uvm_config_db#(virtual pin_uvc_interface)::set(null, "*pin_env.agents[0]*", "vif", rst_if);
        uvm_config_db#(virtual pin_uvc_interface)::set(null, "*pin_env.agents[1]*", "vif", en_if);
        uvm_config_db#(virtual pin_uvc_interface)::set(null, "*pin_env.agents[2]*", "vif", div_clk_if);
    end

endmodule
