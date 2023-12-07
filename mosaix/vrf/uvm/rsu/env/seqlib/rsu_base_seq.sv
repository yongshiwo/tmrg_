`ifndef _RSU_BASE_SEQ__SV
`define _RSU_BASE_SEQ__SV
class rsu_base_seq extends uvm_sequence;
    `uvm_object_utils(rsu_base_seq)
    `uvm_declare_p_sequencer(rsu_vsqr)

    function new(string name = "rsu_base_seq");
        super.new(name);
    endfunction
endclass
`endif
