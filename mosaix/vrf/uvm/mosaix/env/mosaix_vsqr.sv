`ifndef _MOSAIX_VSQR__SV
`define _MOSAIX_VSQR__SV
class mosaix_vsqr extends uvm_sequencer;

    lec_vsqr    lec_sqr;
    tile_vsqr   tile_sqr[144];

    `uvm_sequencer_utils(mosaix_vsqr)

    function new (string name="mosaix_vsqr", uvm_component parent);
        super.new(name, parent);
    endfunction

endclass
`endif
