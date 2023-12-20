`ifndef _LEC_ENV__SV
`define _LEC_ENV__SV
class lec_env extends uvm_env;

    lec_env_cfg                                 cfg;
    lec_vsqr                                    vsqr;
    slow_control_agent                          sc_agent;
    slow_control_agent                          pm_agent;
    clk_gen_agent                               clk_agent;
    clk_gen_agent_cfg                           clk_agent_cfg;
    virtual lec_gpio_if                         gpio_if;

    `uvm_component_utils(lec_env)

    function new(string name="lec_env", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    function void build_clk_agent();
        lec_clk_idx_e clk_idx;
        clk_agent = clk_gen_agent::type_id::create("clk_agent", this);
        clk_agent_cfg                 = clk_gen_agent_cfg::type_id::create("clk_agent_cfg");
        clk_agent_cfg.time_unit       = CLK_GEN_UVC_TIME_UNIT_FS;
        clk_agent_cfg.base_clk_period = 97_656;  //in fs
        clk_agent_cfg.max_clk_ratio   = 2048;
        clk_agent_cfg.is_active       = UVM_ACTIVE;
        do begin
            clk_agent_cfg.register_clk(clk_idx.name(), int'(clk_idx));
            clk_idx = clk_idx.next;
        end while(clk_idx != clk_idx.first);
        `uvm_info("LEC_ENV", {"Registered clocks:", clk_agent_cfg.sprint_registered_clocks()}, UVM_MEDIUM)
        uvm_config_db#(clk_gen_agent_cfg)::set(this, "clk_agent", "cfg", clk_agent_cfg);

    endfunction

    virtual function void build_phase(uvm_phase phase);
        if (!uvm_config_db#(lec_env_cfg)::get(this, "*", "lec_env_cfg", cfg)) begin
            `uvm_fatal("LEC_ENV", "Configuration object is not set properly")
        end
        vsqr      = lec_vsqr::type_id::create("vsqr", this);
        sc_agent  = slow_control_agent::type_id::create("sc_agent", this);
        pm_agent  = slow_control_agent::type_id::create("pm_agent", this);
        build_clk_agent();

        if (!uvm_config_db#(virtual lec_gpio_if)::get(this, "", "gpio_if", gpio_if)) begin
            `uvm_fatal("LEC_ENV", "gpio_if not set properly")
        end

    endfunction

    virtual function void connect_phase(uvm_phase phase);
        vsqr.sc_sqr     = sc_agent.sequencer;
        vsqr.pm_sqr     = pm_agent.sequencer;
        vsqr.clk_sqr    = clk_agent.sqr;
        vsqr.gpio_if    = gpio_if;
    endfunction

    virtual task run_phase(uvm_phase phase);
    endtask

endclass
`endif
