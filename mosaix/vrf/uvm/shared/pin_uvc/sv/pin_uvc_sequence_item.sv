`ifndef _PIN_UVC_SEQUENCE_ITEM_SV
`define _PIN_UVC_SEQUENCE_ITEM_SV

class pin_uvc_sequence_item extends uvm_sequence_item;
    rand bit value;

    bit do_not_randomize;

    `uvm_object_utils_begin(pin_uvc_sequence_item)
        `uvm_field_int(value, UVM_DEFAULT | UVM_DEC)
    `uvm_object_utils_end

    function new (string name = "pin_uvc_sequence_item");
        super.new(name);
        do_not_randomize = '0;
    endfunction
endclass

`endif //_PIN_UVC_SEQUENCE_ITEM_SV
