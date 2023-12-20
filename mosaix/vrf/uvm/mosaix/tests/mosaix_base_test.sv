`ifndef _MOSAIX_BASE_TEST__SV
`define _MOSAIX_BASE_TEST__SV

class mosaix_base_test_seq extends mosaix_base_seq;
    `uvm_object_utils(mosaix_base_test_seq)
    rand lec_boot_seq boot_seq;

    function new(string name = "mosaix_base_test_seq");
        super.new(name);
        boot_seq = lec_boot_seq::type_id::create("boot_seq");
    endfunction

    task boot();
        boot_seq.start(p_sequencer.lec_sqr);
    endtask

    task body();
    endtask

endclass

class mosaix_base_test extends uvm_test;
    mosaix_env env;
    mosaix_env_cfg cfg;
    `uvm_component_utils(mosaix_base_test)

    function new(string name="mosaix_base_test", uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        env = mosaix_env::type_id::create("env", this);
        cfg = mosaix_env_cfg::type_id::create("cfg");
        uvm_config_db#(mosaix_env_cfg)::set(env, "*", "mosaix_env_cfg", cfg);
    endfunction

endclass
`endif
