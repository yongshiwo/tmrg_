`ifndef _MOSAIX_BASE_SEQ__SV
`define _MOSAIX_BASE_SEQ__SV
class mosaix_base_seq extends uvm_sequence;
    `uvm_object_utils(mosaix_base_seq)
    `uvm_declare_p_sequencer(mosaix_vsqr)

    function new(string name = "mosaix_base_seq");
        super.new(name);
    endfunction
endclass
`endif
