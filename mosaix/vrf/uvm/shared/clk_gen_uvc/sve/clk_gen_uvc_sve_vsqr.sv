`ifndef _CLK_GEN_UVC_SVE_VSQR_SV
`define _CLK_GEN_UVC_SVE_VSQR_SV

class clk_gen_uvc_sve_vsqr extends uvm_sequencer_base;
    clk_gen_uvc_sequencer clk_sqr;
    pin_uvc_sequencer rst_sqr;
    pin_uvc_sequencer enable_sqr;

    `uvm_component_utils(clk_gen_uvc_sve_vsqr)

    function new (string name = "clk_gen_uvc_sve_vsqr", uvm_component parent);
        super.new(name, parent);
    endfunction
endclass

`endif //_CLK_GEN_UVC_SVE_VSQR_SV
