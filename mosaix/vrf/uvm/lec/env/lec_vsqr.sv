`ifndef _LEC_VSQR__SV
`define _LEC_VSQR__SV
class lec_vsqr extends uvm_sequencer;

    slow_control_sequencer sc_sqr;
    slow_control_sequencer pm_sqr;
    clk_gen_uvc_sequencer  gclk_sqr;
    clk_gen_uvc_sequencer  sc_clk_sqr;
    clk_gen_uvc_sequencer  pm_clk_sqr;
    virtual lec_gpio_if    gpio_if;
    sc_lec                 lec_top_regs;

    `uvm_sequencer_utils(lec_vsqr)

    function new (string name="lec_vsqr", uvm_component parent);
        super.new(name, parent);
    endfunction

endclass
`endif
