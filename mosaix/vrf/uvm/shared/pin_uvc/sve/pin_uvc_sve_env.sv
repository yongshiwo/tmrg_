`ifndef _PIN_UVC_SVE_ENV_SV
`define _PIN_UVC_SVE_ENV_SV

class pin_uvc_sve_env extends uvm_env;
    pin_uvc_sve_virtual_sequencer   vsqr;

    pin_uvc_env_cfg                 pin_env_cfg;
    pin_uvc_env                     pin_env;
    pin_uvc_sve_scb                 pin_scb;

    `uvm_component_utils(pin_uvc_sve_env)

    function new (string name = "pin_uvc_sve_env", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        vsqr = pin_uvc_sve_virtual_sequencer::type_id::create("vsqr", this);
        pin_env_cfg = pin_uvc_env_cfg::type_id::create("pin_env_cfg");

        pin_env_cfg.add_active_agent();
        pin_env_cfg.add_active_agent();
        pin_env_cfg.add_passive_agent();
        uvm_config_db#(pin_uvc_env_cfg)::set(this, "pin_env", "cfg", pin_env_cfg);

        pin_env  = pin_uvc_env::type_id::create("pin_env", this);

        pin_scb  = pin_uvc_sve_scb::type_id::create("pin_scb", this);
    endfunction

    function void connect_phase (uvm_phase phase);
        super.connect_phase(phase);

        vsqr.rst_pin_sqr = pin_env.agents[0].sqr;
        vsqr.en_pin_sqr = pin_env.agents[0].sqr;

        pin_env.agents[0].mon.ap.connect(pin_scb.rst_imp);
        pin_env.agents[1].mon.ap.connect(pin_scb.en_imp);
        pin_env.agents[2].mon.ap.connect(pin_scb.div_clk_imp);
    endfunction
endclass


`endif //_PIN_UVC_SVE_ENV_SV
