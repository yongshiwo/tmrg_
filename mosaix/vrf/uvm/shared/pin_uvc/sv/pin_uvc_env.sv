`ifndef _PIN_UVC_ENV_SV
`define _PIN_UVC_ENV_SV

class pin_uvc_env extends uvm_env;
    pin_uvc_env_cfg env_cfg;
    pin_uvc_agent agents[];

    `uvm_component_utils(pin_uvc_env)

    function new (string name = "pin_uvc_env", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void register_agent_cfg (int unsigned num);
        uvm_config_db#(pin_uvc_agent_cfg)::set(
            this,
            $sformatf("agents[%0d]", num),
            "cfg",
            env_cfg.agents_cfg[num]
        );
    endfunction


    function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        `TOOLBOX_GET_OBJECT_OR_FAIL("cfg", env_cfg, pin_uvc_env_cfg, this)

        agents = new[env_cfg.agents_cfg.size()];
        foreach (env_cfg.agents_cfg[n]) begin
            register_agent_cfg(n);
            agents[n] = pin_uvc_agent::type_id::create(
                $sformatf("agents[%0d]", n),
                this
            );
        end
    endfunction
endclass
`endif //_PIN_UVC_ENV_SV
