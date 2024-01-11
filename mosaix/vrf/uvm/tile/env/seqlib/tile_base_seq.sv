`ifndef _TILE_BASE_SEQ__SV
`define _TILE_BASE_SEQ__SV
class tile_base_seq extends uvm_sequence;
    `uvm_object_utils(tile_base_seq)
    `uvm_declare_p_sequencer(tile_vsqr)

    function new(string name = "tile_base_seq");
        super.new(name);
    endfunction
endclass
`endif
