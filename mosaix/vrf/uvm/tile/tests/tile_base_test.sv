`ifndef _TILE_BASE_TEST__SV
`define _TILE_BASE_TEST__SV

class tile_base_test_seq extends tile_base_seq;
    `uvm_object_utils(tile_base_test_seq)

    function new(string name = "tile_base_test_seq");
        super.new(name);
    endfunction

    task boot();
        tile_boot_seq boot_seq;
        boot_seq = tile_boot_seq::type_id::create("boot_seq");
        if(!boot_seq.randomize()) `uvm_fatal("RAND_ERR", "Randomization of boot sequence failed!")
        boot_seq.start(p_sequencer);
    endtask

    task body();
    endtask

endclass

class tile_base_test extends uvm_test;
    tile_env env;
    tile_env_cfg cfg;
    `uvm_component_utils(tile_base_test)

    function new(string name="tile_base_test", uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        env = tile_env::type_id::create("env", this);
        cfg = tile_env_cfg::type_id::create("cfg");
        uvm_config_db#(tile_env_cfg)::set(env, "*", "tile_env_cfg", cfg);
    endfunction

endclass
`endif
