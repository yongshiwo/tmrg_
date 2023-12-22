`ifndef _LEC_BASE_TEST__SV
`define _LEC_BASE_TEST__SV

class lec_base_test_seq extends lec_base_seq;
    `uvm_object_utils(lec_base_test_seq)
    rand lec_boot_seq boot_seq;
    rand lec_uplink_init_seq uplink_init_seq;

    function new(string name = "lec_base_test_seq");
        super.new(name);
        boot_seq = lec_boot_seq::type_id::create("boot_seq");
        uplink_init_seq = lec_uplink_init_seq::type_id::create("uplink_init_seq");
    endfunction

    task boot();
        boot_seq.start(p_sequencer);
    endtask

    task init_uplink();
        uplink_init_seq.start(p_sequencer);
    endtask

    task send_rand_tile_data();
        tile_data_gen_seq tile_data_seq;
        tile_data_seq = tile_data_gen_seq::type_id::create("tile_data_seq");
        //TODO: change after https://gitlab.cern.ch/mosaix/mosaix_rtl/-/issues/161 is fixed
        //tile_data_seq.drive_all_random.constraint_mode(1);
        tile_data_seq.drive_all_0.constraint_mode(1);
        if(!tile_data_seq.randomize()) `uvm_fatal("RAND_ERROR", "Randomization failed")
        tile_data_seq.start(p_sequencer.tile_sqr);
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
