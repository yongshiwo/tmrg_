`ifndef _LEC_ENV__SV
`define _LEC_ENV__SV
class lec_env extends uvm_env;

    lec_env_cfg         cfg;
    lec_vsqr            vsqr;
    slow_control_agent  sc_agent;
    slow_control_agent  pm_agent;

    `uvm_component_utils(lec_env)

    function new(string name="lec_env", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        if (!uvm_config_db#(lec_env_cfg)::get(this, "*", "lec_env_cfg", cfg)) begin
            `uvm_fatal("LEC_ENV", "Configuration object is not set properly")
        end
        vsqr = lec_vsqr::type_id::create("vsqr", this);
        sc_agent = slow_control_agent::type_id::create("sc_agent", this);
        pm_agent = slow_control_agent::type_id::create("pm_agent", this);
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        vsqr.sc_sqr = sc_agent.sequencer;
        vsqr.pm_sqr = pm_agent.sequencer;
    endfunction

    virtual task run_phase(uvm_phase phase);
    endtask

endclass
`endif
