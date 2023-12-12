`ifndef _LEC_READOUT_ALIVE_TEST__SV
`define _LEC_READOUT_ALIVE_TEST__SV

class lec_readout_alive_test_seq extends lec_base_test_seq;
    `uvm_object_utils(lec_readout_alive_test_seq)

    function new(string name = "lec_readout_alive_test_seq");
        super.new(name);
    endfunction

    task enable_rx();
        p_sequencer.gpio_if.uplink_rx_en = 1'b0;
        p_sequencer.gpio_if.uplink_datarate = LEC_UPLINK_DATARATE_5G;
        p_sequencer.gpio_if.uplink_rx_en = 1'b1;
    endtask

    task body();
        `uvm_info("ALIVE_TEST_SEQ", "Clean Elaboration", UVM_LOW)
        boot();
        enable_rx();
        #10us;
    endtask

endclass

class lec_readout_alive_test extends lec_base_test;
    `uvm_component_utils(lec_readout_alive_test)

    function new(string name="lec_readout_alive_test", uvm_component parent);
        super.new(name, parent);
    endfunction

    virtual task run_phase(uvm_phase phase);
        phase.raise_objection(this, "test");
        begin
            lec_readout_alive_test_seq seq = lec_readout_alive_test_seq::type_id::create("seq");
            assert(seq.randomize());
            seq.start(env.vsqr);
        end
        phase.drop_objection(this, "test");
    endtask

endclass
`endif
