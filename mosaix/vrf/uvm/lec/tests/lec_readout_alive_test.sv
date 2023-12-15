`ifndef _LEC_READOUT_ALIVE_TEST__SV
`define _LEC_READOUT_ALIVE_TEST__SV

class lec_readout_alive_test_seq extends lec_base_test_seq;
    `uvm_object_utils(lec_readout_alive_test_seq)

    function new(string name = "lec_readout_alive_test_seq");
        super.new(name);
    endfunction

    task enable_rx();
        p_sequencer.gpio_if.uplink_bfm_cfg_uplink_datarate = LEC_UPLINK_DATARATE_5G;
        p_sequencer.gpio_if.uplink_bfm_cfg_tile_datarate = TILE_UPLINK_DATARATE_160M;
        foreach(p_sequencer.gpio_if.uplink_bfm_enable[i]) begin
            p_sequencer.gpio_if.uplink_bfm_enable[i] = 1'b0;
            p_sequencer.gpio_if.uplink_bfm_cfg_bypass_interleaver[i] = 1'b1; //TODO: get this from register value
            p_sequencer.gpio_if.uplink_bfm_cfg_bypass_scrambler[i] = 1'b1;
            p_sequencer.gpio_if.uplink_bfm_cfg_bypass_fec[i] = 1'b1;
            p_sequencer.gpio_if.uplink_bfm_enable[i] = (i<6) ? 1'b1 : 1'b0; //TODO: this has to be re-enabled based on scrambling configuration
        end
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
