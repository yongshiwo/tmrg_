`ifndef _LEC_ENV__SV
`define _LEC_ENV__SV
class lec_env extends uvm_env;

    lec_env_cfg             cfg;
    lec_vsqr                vsqr;
    slow_control_agent      sc_agent;
    slow_control_agent      pm_agent;
    clk_gen_agent           clk_agent;
    clk_gen_agent_cfg       clk_agent_cfg;
    pin_uvc_env             pin_env;
    pin_uvc_env_cfg         pin_env_cfg;
    lec_uplink_agent        uplink_agent;
    lec_uplink_agent_cfg    uplink_agent_cfg;
    tile_data_gen_agent     tile_agent;
    tile_data_gen_agent_cfg tile_agent_cfg;

    `uvm_component_utils(lec_env)

    function new(string name="lec_env", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_clk_agent();
        clk_agent = clk_gen_agent::type_id::create("clk_agent", this);
        clk_agent_cfg                 = clk_gen_agent_cfg::type_id::create("clk_agent_cfg");
        clk_agent_cfg.time_unit       = CLK_GEN_UVC_TIME_UNIT_FS;
        clk_agent_cfg.base_clk_period = mosaix_shared_pkg::lec_base_clk_period_fs;
        clk_agent_cfg.max_clk_ratio   = mosaix_shared_pkg::lec_max_clk_ratio;
        clk_agent_cfg.is_active       = UVM_ACTIVE;
        foreach(lec_clks[i]) begin
            clk_agent_cfg.register_clk(lec_clks[i].name(), int'(lec_clks[i]));
        end
        `uvm_info("LEC_ENV", {"Registered clocks:", clk_agent_cfg.sprint_registered_clocks()}, UVM_MEDIUM)
        uvm_config_db#(clk_gen_agent_cfg)::set(this, "clk_agent", "cfg", clk_agent_cfg);
    endfunction

    function void build_pin_env();
        pin_env_cfg = pin_uvc_env_cfg::type_id::create("pin_env_cfg");
        pin_env_cfg.add_active_agent(1'b0);
        pin_env_cfg.add_active_agent(1'b0);
        uvm_config_db#(pin_uvc_env_cfg)::set(this, "pin_env", "cfg", pin_env_cfg);
        pin_env = pin_uvc_env::type_id::create("pin_env", this);
    endfunction

    function void build_uplink_agent();
        uplink_agent = lec_uplink_agent::type_id::create("uplink_agent", this);
        uplink_agent_cfg = lec_uplink_agent_cfg::type_id::create("uplink_agent_cfg");
        uvm_config_db#(lec_uplink_agent_cfg)::set(this, "uplink_agent", "cfg", uplink_agent_cfg);
    endfunction

    function void build_tile_agent();
        tile_agent = tile_data_gen_agent::type_id::create("tile_agent", this);
        tile_agent_cfg = tile_data_gen_agent_cfg::type_id::create("tile_agent_cfg");
        if(!std::randomize(tile_agent_cfg)) `uvm_fatal("RAND_ERROR", "Randomization failed")
        tile_agent_cfg.is_active = cfg.is_active;
        uvm_config_db#(tile_data_gen_agent_cfg)::set(this, "tile_agent", "cfg", tile_agent_cfg);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        if (!uvm_config_db#(lec_env_cfg)::get(this, "*", "lec_env_cfg", cfg)) begin
            `uvm_fatal("LEC_ENV", "Configuration object is not set properly")
        end
        vsqr      = lec_vsqr::type_id::create("vsqr", this);
        sc_agent  = slow_control_agent::type_id::create("sc_agent", this);
        pm_agent  = slow_control_agent::type_id::create("pm_agent", this);
        build_clk_agent();
        build_pin_env();
        build_uplink_agent();
        build_tile_agent();
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        vsqr.sc_sqr         = sc_agent.sequencer;
        vsqr.pm_sqr         = pm_agent.sequencer;
        vsqr.clk_sqr        = clk_agent.sqr;
        vsqr.rst_sqr        = pin_env.agents[0].sqr;
        vsqr.sync_sqr       = pin_env.agents[1].sqr;
        vsqr.uplink_bfm_sqr = uplink_agent.sequencer;
        if(cfg.is_active == UVM_ACTIVE) begin
            vsqr.tile_sqr      = tile_agent.sequencer;
        end
    endfunction

    virtual task run_phase(uvm_phase phase);
    endtask

endclass
`endif
