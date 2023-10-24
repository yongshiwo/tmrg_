`ifndef _LEC_BASE_TEST__SV
`define _LEC_BASE_TEST__SV

class lec_base_test_seq extends lec_base_seq;
    `uvm_object_utils(lec_base_test_seq)

    function new(string name = "lec_base_test_seq");
        super.new(name);
    endfunction

    task boot();
        lec_boot_seq boot_seq;
        boot_seq = lec_boot_seq::type_id::create("boot_seq");
        if(!boot_seq.randomize()) `uvm_fatal("RAND_ERR", "Randomization of boot sequence failed!")
        boot_seq.start(p_sequencer);
    endtask

    task body();
    endtask

endclass

class lec_base_test extends uvm_test;
    lec_env env;
    lec_env_cfg cfg;
    `uvm_component_utils(lec_base_test)

    function new(string name="lec_base_test", uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        env = lec_env::type_id::create("env", this);
        cfg = lec_env_cfg::type_id::create("cfg");
        uvm_config_db#(lec_env_cfg)::set(env, "*", "lec_env_cfg", cfg);
    endfunction

endclass
`endif
