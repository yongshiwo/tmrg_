`ifndef _TILE_ENV__SV
`define _TILE_ENV__SV
class tile_env extends uvm_env;

    tile_env_cfg            cfg;
    tile_vsqr               vsqr;
    slow_control_agent      sc_agent;
    clk_gen_uvc_env         clk_env;
    clk_gen_uvc_env_cfg     clk_env_cfg;
    virtual tile_gpio_if    gpio_if;

    `uvm_component_utils(tile_env)

    function new(string name="tile_env", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        if (!uvm_config_db#(tile_env_cfg)::get(this, "*", "tile_env_cfg", cfg)) begin
            `uvm_fatal("TILE_ENV", "Configuration object is not set properly")
        end
        vsqr = tile_vsqr::type_id::create("vsqr", this);
        sc_agent = slow_control_agent::type_id::create("sc_agent", this);

        clk_env_cfg = clk_gen_uvc_env_cfg::type_id::create("clk_env_cfg");
        clk_env_cfg.add_active_agent(.do_randomize(1'b0), .base_unit(1ps));
        uvm_config_db#(clk_gen_uvc_env_cfg)::set(this, "clk_env", "cfg", clk_env_cfg);
        clk_env = clk_gen_uvc_env::type_id::create("clk_env", this);

        if (!uvm_config_db#(virtual tile_gpio_if)::get(this, "", "gpio_if", gpio_if)) begin
            `uvm_fatal("TILE_ENV", "gpio_if not set properly")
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
