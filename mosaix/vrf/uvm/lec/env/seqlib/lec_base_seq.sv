`ifndef _LEC_BASE_SEQ__SV
`define _LEC_BASE_SEQ__SV
class lec_base_seq extends uvm_sequence;
    `uvm_object_utils(lec_base_seq)
    `uvm_declare_p_sequencer(lec_vsqr)

    function new(string name = "lec_base_seq");
        super.new(name);
    endfunction
endclass
`endif
