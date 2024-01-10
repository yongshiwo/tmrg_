class tile_data_gen_sequencer extends uvm_sequencer #(tile_data_gen_txn_item);

    `uvm_sequencer_utils(tile_data_gen_sequencer)

    function new (string name="tile_data_gen_sequencer", uvm_component parent);
        super.new(name, parent);
    endfunction


    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
    endfunction

endclass
