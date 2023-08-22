`ifndef _LEC_ENV__SV
`define _LEC_ENV__SV
class lec_env extends uvm_env;

    lec_env_cfg cfg;
    lec_vsqr    vsqr;

    `uvm_component_utils(lec_env)

    function new(string name="lec_env", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        if (!uvm_config_db#(lec_env_cfg)::get(this, "*", "lec_env_cfg", cfg)) begin
            `uvm_fatal("LEC_ENV", "Configuration object is not set properly")
        end
        vsqr = lec_vsqr::type_id::create("vsqr", this);
    endfunction

    virtual function void connect_phase(uvm_phase phase);
    endfunction

    virtual task run_phase(uvm_phase phase);
    endtask

endclass
`endif
