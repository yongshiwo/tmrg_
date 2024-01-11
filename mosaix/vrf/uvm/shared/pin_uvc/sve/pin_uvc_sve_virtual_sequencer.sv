`ifndef _PIN_UVC_SVE_VIRTUAL_SEQUENCER_SV
`define _PIN_UVC_SVE_VIRTUAL_SEQUENCER_SV

class pin_uvc_sve_virtual_sequencer extends uvm_sequencer_base;
    pin_uvc_sequencer rst_pin_sqr;
    pin_uvc_sequencer en_pin_sqr;

    `uvm_component_utils(pin_uvc_sve_virtual_sequencer)

    function new (string name = "pin_uvc_sve_virtual_sequencer", uvm_component parent);
        super.new(name, parent);
    endfunction
endclass

`endif //_PIN_UVC_SVE_VIRTUAL_SEQUENCER_SV
