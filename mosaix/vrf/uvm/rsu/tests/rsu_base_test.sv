`ifndef _RSU_BASE_TEST__SV
`define _RSU_BASE_TEST__SV

class rsu_base_test_seq extends rsu_base_seq;
    `uvm_object_utils(rsu_base_test_seq)

    function new(string name = "rsu_base_test_seq");
        super.new(name);
    endfunction

    task boot();
        rsu_boot_seq boot_seq;
        boot_seq = rsu_boot_seq::type_id::create("boot_seq");
        if(!boot_seq.randomize()) `uvm_fatal("RAND_ERR", "Randomization of boot sequence failed!")
        boot_seq.start(p_sequencer);
    endtask

    task body();
    endtask

endclass

class rsu_base_test extends uvm_test;
    rsu_env env;
    rsu_env_cfg cfg;
    `uvm_component_utils(rsu_base_test)

    function new(string name="rsu_base_test", uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        env = rsu_env::type_id::create("env", this);
        cfg = rsu_env_cfg::type_id::create("cfg");
        uvm_config_db#(rsu_env_cfg)::set(env, "*", "rsu_env_cfg", cfg);
    endfunction

endclass
`endif
