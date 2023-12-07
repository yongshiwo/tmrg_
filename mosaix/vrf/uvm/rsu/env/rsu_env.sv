`ifndef _RSU_ENV__SV
`define _RSU_ENV__SV
class rsu_env extends uvm_env;

    rsu_env_cfg            cfg;
    rsu_vsqr               vsqr;
    slow_control_agent      sc_agent;
    clk_gen_uvc_env         clk_env;
    clk_gen_uvc_env_cfg     clk_env_cfg;
    virtual rsu_gpio_if    gpio_if;

    `uvm_component_utils(rsu_env)

    function new(string name="rsu_env", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        if (!uvm_config_db#(rsu_env_cfg)::get(this, "*", "rsu_env_cfg", cfg)) begin
            `uvm_fatal("RSU_ENV", "Configuration object is not set properly")
        end
        vsqr = rsu_vsqr::type_id::create("vsqr", this);
        sc_agent = slow_control_agent::type_id::create("sc_agent", this);

        clk_env_cfg = clk_gen_uvc_env_cfg::type_id::create("clk_env_cfg");
        clk_env_cfg.add_active_agent(.do_randomize(1'b0), .base_unit(1ps));
        uvm_config_db#(clk_gen_uvc_env_cfg)::set(this, "clk_env", "cfg", clk_env_cfg);
        clk_env = clk_gen_uvc_env::type_id::create("clk_env", this);

        if (!uvm_config_db#(virtual rsu_gpio_if)::get(this, "", "gpio_if", gpio_if)) begin
            `uvm_fatal("RSU_ENV", "gpio_if not set properly")
        end

    endfunction

    virtual function void connect_phase(uvm_phase phase);
        vsqr.sc_sqr     = sc_agent.sequencer;
        vsqr.clk_sqr    = clk_env.agents[0].sqr;
        vsqr.gpio_if    = gpio_if;
    endfunction

    virtual task run_phase(uvm_phase phase);
    endtask

endclass
`endif
