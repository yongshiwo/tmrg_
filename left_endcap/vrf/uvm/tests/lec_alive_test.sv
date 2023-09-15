`ifndef _LEC_ALIVE_TEST__SV
`define _LEC_ALIVE_TEST__SV

class lec_alive_test_seq extends lec_base_seq;
    `uvm_object_utils(lec_alive_test_seq)
    `uvm_declare_p_sequencer(lec_vsqr)

    function new(string name = "lec_alive_test_seq");
        super.new(name);
    endfunction

    task slow_control_alive();
        slow_control_reg_rw_seq seq;
        seq = slow_control_reg_rw_seq::type_id::create("seq");
        if(!seq.randomize() with {
        }) `uvm_fatal("RAND_ERR", "Randomization of slow control sequence failed!")
        `uvm_info("ALIVE_TEST_SEQ", "Running slow_control alive check", UVM_LOW)
        seq.start(p_sequencer.sc_sqr);
    endtask

    task body();
        `uvm_info("ALIVE_TEST_SEQ", "Clean Elaboration", UVM_LOW)
        slow_control_alive();
    endtask

endclass

class lec_alive_test extends lec_base_test;
    `uvm_component_utils(lec_alive_test)

    function new(string name="lec_alive_test", uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual task run_phase(uvm_phase phase);
        phase.raise_objection(this, "test");
        begin
            lec_alive_test_seq seq = lec_alive_test_seq::type_id::create("seq");
            assert(seq.randomize());
            seq.start(env.vsqr);
        end
        phase.drop_objection(this, "test");
    endtask

endclass
`endif
