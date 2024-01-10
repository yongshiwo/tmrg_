`ifndef _PIN_UVC_HW_CONFIG_SV
`define _PIN_UVC_HW_CONFIG_SV

class pin_uvc_hw_config extends uvm_object;
    int unsigned period;
    time         time_base;

    `uvm_object_utils_begin(pin_uvc_hw_config)
        `uvm_field_int(period, UVM_DEFAULT | UVM_DEC)
        `uvm_field_int(time_base, UVM_DEFAULT)
    `uvm_object_utils_end

    function new (string name = "pin_uvc_hw_config");
        super.new(name);
    endfunction
endclass

`endif //_PIN_UVC_HW_CONFIG_SV

