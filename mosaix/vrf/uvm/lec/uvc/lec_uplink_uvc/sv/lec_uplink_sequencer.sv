class lec_uplink_sequencer extends uvm_sequencer #(lec_uplink_txn_item);

    `uvm_sequencer_utils(lec_uplink_sequencer)

    function new (string name="lec_uplink_sequencer", uvm_component parent);
        super.new(name, parent);
    endfunction


    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
    endfunction

endclass
