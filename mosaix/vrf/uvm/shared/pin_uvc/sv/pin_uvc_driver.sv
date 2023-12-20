`ifndef _PIN_UVC_DRIVER_SV
`define _PIN_UVC_DRIVER_SV

class pin_uvc_driver extends uvm_driver#(pin_uvc_sequence_item);
    virtual pin_uvc_interface vif;
    pin_uvc_agent_cfg cfg;

    `uvm_component_utils(pin_uvc_driver)

    function new (string name = "pin_uvc_driver", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        `TOOLBOX_GET_VIF(virtual pin_uvc_interface, get_parent())
        `TOOLBOX_GET_OBJECT_OR_FAIL("cfg", cfg, pin_uvc_agent_cfg, get_parent())
    endfunction

    task run_phase(uvm_phase phase);
        vif.pin = cfg.start_value;
        forever begin
            seq_item_port.get_next_item(req);
            `uvm_info(get_name(), {"Got item\n", req.sprint()}, UVM_DEBUG)
            vif.pin = req.value;
            seq_item_port.item_done();
        end
    endtask
endclass

`endif //_PIN_UVC_DRIVER_SV
