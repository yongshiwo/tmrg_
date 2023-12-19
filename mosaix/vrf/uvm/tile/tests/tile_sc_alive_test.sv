`ifndef _TILE_SC_ALIVE_TEST__SV
`define _TILE_SC_ALIVE_TEST__SV

class tile_sc_alive_test_seq extends tile_base_test_seq;
    `uvm_object_utils(tile_sc_alive_test_seq)

    function new(string name = "tile_sc_alive_test_seq");
        super.new(name);
    endfunction

    task slow_control_alive();
        slow_control_reg_rw_seq seq;
        slow_control_data_t w_data, r_data;
        seq = slow_control_reg_rw_seq::type_id::create("seq");

        `uvm_info("SC_ALIVE_TEST_SEQ", "Running slow_control alive check", UVM_LOW)

        if(!seq.randomize() with {
            rw == SLOW_CONTROL_WR;
            dev_addr == {4'd13, 1'b0, 3'b000, 1'b1};
            reg_addr == 2;
        }) `uvm_fatal("RAND_ERR", "Randomization of slow control sequence failed!")
        seq.start(p_sequencer.sc_sqr);
        w_data = seq.w_data;
        `uvm_info("SC_ALIVE_TEST_SEQ", $psprintf("txn\n%s", seq.req.sprint()), UVM_LOW)

        #1us;

        if(!seq.randomize() with {
            rw == SLOW_CONTROL_RD;
            dev_addr == {4'd13, 1'b0, 3'b000, 1'b1};
            reg_addr == 2;
        }) `uvm_fatal("RAND_ERR", "Randomization of slow control sequence failed!")
        seq.start(p_sequencer.sc_sqr);
        r_data = seq.r_data;
        `uvm_info("SC_ALIVE_TEST_SEQ", $psprintf("txn\n%s", seq.req.sprint()), UVM_LOW)

        `uvm_info("SC_ALIVE_TEST_SEQ", $psprintf("w_data = 'h%4x r_data = 'h%4x", w_data, r_data), UVM_LOW)

    endtask

    task body();
        `uvm_info("SC_ALIVE_TEST_SEQ", "Clean Elaboration", UVM_LOW)
        boot();
        slow_control_alive();
    endtask

endclass

class tile_sc_alive_test extends tile_base_test;
    `uvm_component_utils(tile_sc_alive_test)

    function new(string name="tile_sc_alive_test", uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual task run_phase(uvm_phase phase);
        phase.raise_objection(this, "test");
        begin
            tile_sc_alive_test_seq seq = tile_sc_alive_test_seq::type_id::create("seq");
            assert(seq.randomize());
            seq.start(env.vsqr);
        end
        phase.drop_objection(this, "test");
    endtask

endclass
`endif
