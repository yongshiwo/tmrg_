`ifndef _TILE_VSQR__SV
`define _TILE_VSQR__SV
class tile_vsqr extends uvm_sequencer;

    slow_control_sequencer  sc_sqr;
    clk_gen_sequencer       clk_sqr;
    pin_uvc_sequencer       rst_sqr;
    pin_uvc_sequencer       sync_sqr;

    `uvm_sequencer_utils(tile_vsqr)

    function new (string name="tile_vsqr", uvm_component parent);
        super.new(name, parent);
    endfunction

endclass
`endif
