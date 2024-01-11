`ifndef _LEC_VSQR__SV
`define _LEC_VSQR__SV
class lec_vsqr extends uvm_sequencer;

    slow_control_sequencer  sc_sqr;
    slow_control_sequencer  pm_sqr;
    clk_gen_sequencer       clk_sqr;
    pin_uvc_sequencer       rst_sqr;
    pin_uvc_sequencer       sync_sqr;
    lec_uplink_sequencer    uplink_bfm_sqr;
    tile_data_gen_sequencer tile_sqr;

    `uvm_sequencer_utils(lec_vsqr)

    function new (string name="lec_vsqr", uvm_component parent);
        super.new(name, parent);
    endfunction

endclass
`endif
