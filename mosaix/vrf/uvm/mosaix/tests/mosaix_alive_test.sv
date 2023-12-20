`ifndef _MOSAIX_ALIVE_TEST__SV
`define _MOSAIX_ALIVE_TEST__SV

class mosaix_alive_test_seq extends mosaix_base_test_seq;
    `uvm_object_utils(mosaix_alive_test_seq)

    function new(string name = "mosaix_alive_test_seq");
        super.new(name);
    endfunction

    task body();
        `uvm_info("ALIVE_TEST_SEQ", "Clean Elaboration", UVM_LOW)
    endtask

endclass

class mosaix_alive_test extends mosaix_base_test;
    `uvm_component_utils(mosaix_alive_test)

    function new(string name="mosaix_alive_test", uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual task run_phase(uvm_phase phase);
        phase.raise_objection(this, "test");
        begin
            mosaix_alive_test_seq seq = mosaix_alive_test_seq::type_id::create("seq");
            assert(seq.randomize());
            seq.start(env.m_vsqr);
        end
        phase.drop_objection(this, "test");
    endtask

endclass
`endif
