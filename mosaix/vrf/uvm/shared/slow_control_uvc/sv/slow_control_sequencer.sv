class slow_control_sequencer extends uvm_sequencer #(slow_control_txn_item);

    `uvm_sequencer_utils(slow_control_sequencer)

    function new (string name="slow_control_sequencer", uvm_component parent);
        super.new(name, parent);
    endfunction


    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
    endfunction

endclass
