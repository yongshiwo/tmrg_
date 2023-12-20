`ifndef _TILE_ENV__SV
`define _TILE_ENV__SV
class tile_env extends uvm_env;

    tile_env_cfg        cfg;
    tile_vsqr           vsqr;
    slow_control_agent  sc_agent;
    clk_gen_agent       clk_agent;
    clk_gen_agent_cfg   clk_agent_cfg;
    pin_uvc_env         pin_env;
    pin_uvc_env_cfg     pin_env_cfg;

    `uvm_component_utils(tile_env)

    function new(string name="tile_env", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_clk_agent();
        clk_agent = clk_gen_agent::type_id::create("clk_agent", this);
        clk_agent_cfg                 = clk_gen_agent_cfg::type_id::create("clk_agent_cfg");
        clk_agent_cfg.time_unit       = CLK_GEN_UVC_TIME_UNIT_PS;
        clk_agent_cfg.base_clk_period = mosaix_shared_pkg::tile_base_clk_period_ps;  //in ps
        clk_agent_cfg.max_clk_ratio   = mosaix_shared_pkg::tile_max_clk_ratio;
        clk_agent_cfg.is_active       = cfg.is_active;
        foreach(tile_clks[i]) begin
            clk_agent_cfg.register_clk(tile_clks[i].name(), int'(tile_clks[i]));
        end
        `uvm_info("TILE_ENV", {"Registered clocks:", clk_agent_cfg.sprint_registered_clocks()}, UVM_HIGH)
        uvm_config_db#(clk_gen_agent_cfg)::set(this, "clk_agent", "cfg", clk_agent_cfg);
    endfunction

    function void build_pin_env();
        pin_env_cfg = pin_uvc_env_cfg::type_id::create("pin_env_cfg");
        if(cfg.is_active == UVM_ACTIVE) begin
            pin_env_cfg.add_active_agent(.do_randomize(1'b0), .start_value(1'b0));
            pin_env_cfg.add_active_agent(.do_randomize(1'b0), .start_value(1'b0));
        end else begin
            pin_env_cfg.add_passive_agent(.do_randomize(1'b0), .start_value(1'b0));
            pin_env_cfg.add_passive_agent(.do_randomize(1'b0), .start_value(1'b0));
        end
        uvm_config_db#(pin_uvc_env_cfg)::set(this, "pin_env", "cfg", pin_env_cfg);
        pin_env = pin_uvc_env::type_id::create("pin_env", this);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        if (!uvm_config_db#(tile_env_cfg)::get(this, "*", "tile_env_cfg", cfg)) begin
            `uvm_fatal("TILE_ENV", "Configuration object is not set properly")
        end
        vsqr = tile_vsqr::type_id::create("vsqr", this);
        sc_agent = slow_control_agent::type_id::create("sc_agent", this);
        build_clk_agent();
        build_pin_env();
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        vsqr.sc_sqr     = sc_agent.sequencer;
        vsqr.clk_sqr    = clk_agent.sqr;
        vsqr.rst_sqr    = pin_env.agents[0].sqr;
        vsqr.sync_sqr   = pin_env.agents[1].sqr;
    endfunction

    virtual task run_phase(uvm_phase phase);
    endtask

endclass
`endif
