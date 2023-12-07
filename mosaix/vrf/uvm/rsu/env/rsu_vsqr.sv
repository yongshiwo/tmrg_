`ifndef _RSU_VSQR__SV
`define _RSU_VSQR__SV
class rsu_vsqr extends uvm_sequencer;

    slow_control_sequencer sc_sqr;
    clk_gen_uvc_sequencer  clk_sqr;
    virtual rsu_gpio_if   gpio_if;

    `uvm_sequencer_utils(rsu_vsqr)

    function new (string name="rsu_vsqr", uvm_component parent);
        super.new(name, parent);
    endfunction

endclass
`endif
