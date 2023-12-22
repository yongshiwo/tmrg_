`ifndef _PIN_UVC_AGENT_CFG_SV
`define _PIN_UVC_AGENT_CFG_SV

class pin_uvc_agent_cfg extends uvm_object;
    uvm_active_passive_enum is_active;
    logic                   start_value; // initialisation value of the interface

    `uvm_object_utils_begin(pin_uvc_agent_cfg)
        `uvm_field_enum(uvm_active_passive_enum, is_active, UVM_DEFAULT)
        `uvm_field_int (                       start_value, UVM_DEFAULT)
    `uvm_object_utils_end

    function new (string name = "pin_uvc_agent_cfg");
        super.new(name);
        is_active = UVM_ACTIVE;
        start_value = 1'b0;
    endfunction
endclass

`endif //_PIN_UVC_AGENT_CFG_SV
