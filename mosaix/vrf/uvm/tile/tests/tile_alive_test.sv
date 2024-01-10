`ifndef _TILE_ALIVE_TEST__SV
`define _TILE_ALIVE_TEST__SV

class tile_alive_test_seq extends tile_base_test_seq;
    `uvm_object_utils(tile_alive_test_seq)

    function new(string name = "tile_alive_test_seq");
        super.new(name);
    endfunction

    task body();
        `uvm_info("ALIVE_TEST_SEQ", "Clean Elaboration", UVM_LOW)
        boot();
    endtask

endclass

class tile_alive_test extends tile_base_test;
    `uvm_component_utils(tile_alive_test)

    function new(string name="tile_alive_test", uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual task run_phase(uvm_phase phase);
        phase.raise_objection(this, "test");
        begin
            tile_alive_test_seq seq = tile_alive_test_seq::type_id::create("seq");
            assert(seq.randomize());
            seq.start(env.vsqr);
        end
        phase.drop_objection(this, "test");
    endtask

endclass
`endif
