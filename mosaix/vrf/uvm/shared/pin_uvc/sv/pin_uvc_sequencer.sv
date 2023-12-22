`ifndef _PIN_UVC_SEQUENCER_SV
`define _PIN_UVC_SEQUENCER_SV

class pin_uvc_sequencer extends uvm_sequencer#(pin_uvc_sequence_item);
    `uvm_component_utils(pin_uvc_sequencer)

    function new (string name = "pin_uvc_sequencer", uvm_component parent);
        super.new(name, parent);
    endfunction
endclass

`endif //_PIN_UVC_SEQUENCER_SV
