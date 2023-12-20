`ifndef _PIN_UVC_AGENT_SV
`define _PIN_UVC_AGENT_SV

class pin_uvc_agent extends uvm_agent;
    pin_uvc_driver drv;
    pin_uvc_sequencer sqr;
    pin_uvc_monitor mon;

    pin_uvc_agent_cfg cfg;

    `uvm_component_utils(pin_uvc_agent)

    function new (string name = "pin_uvc_agent", uvm_component parent);
        super.new(name, parent);
    endfunction

    function uvm_active_passive_enum get_is_active();
        return cfg.is_active;
    endfunction

    function bit active();
        return cfg.is_active == UVM_ACTIVE;
    endfunction

    function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        `TOOLBOX_GET_OBJECT_OR_CREATE("cfg", cfg, pin_uvc_agent_cfg, this)

        if (active()) begin
            drv = pin_uvc_driver::type_id::create("drv", this);
            sqr = pin_uvc_sequencer::type_id::create("sqr", this);
        end
        mon = pin_uvc_monitor::type_id::create("mon", this);
    endfunction

    function void connect_phase (uvm_phase phase);
        super.connect_phase(phase);

        if (active()) begin
            drv.seq_item_port.connect(sqr.seq_item_export);
        end
    endfunction

endclass
`endif //_PIN_UVC_AGENT_SV
