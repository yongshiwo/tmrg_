`ifndef _PIN_UVC_MONITOR_SV
`define _PIN_UVC_MONITOR_SV

class pin_uvc_monitor extends uvm_monitor;
    uvm_analysis_port#(pin_uvc_sequence_item) ap;
    pin_uvc_sequence_item itm;

    virtual pin_uvc_interface vif;

    pin_uvc_agent_cfg cfg;

    `uvm_component_utils(pin_uvc_monitor)

    function new (string name = "pin_uvc_monitor", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        `TOOLBOX_GET_VIF(virtual pin_uvc_interface, get_parent())
        `TOOLBOX_GET_OBJECT_OR_FAIL("cfg", cfg, pin_uvc_agent_cfg, get_parent())

        ap = new("ap", this);
        itm = pin_uvc_sequence_item::type_id::create("itm");
    endfunction

    task run_phase (uvm_phase phase);
        forever begin
            @(vif.pin);
            itm.value = vif.pin;
            `uvm_info(get_name(), {"Got item\n", itm.sprint()}, UVM_DEBUG)
            ap.write(itm);
        end
    endtask
endclass

`endif //_PIN_UVC_MONITOR_SV
