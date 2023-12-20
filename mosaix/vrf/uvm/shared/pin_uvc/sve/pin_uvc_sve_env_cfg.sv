`ifndef _PIN_UVC_SVE_ENV_CFG_SV
`define _PIN_UVC_SVE_ENV_CFG_SV

class pin_uvc_sve_env_cfg extends uvm_object;
    rand int unsigned num_pin_agents;
    rand uvm_active_passive_enum          pin_agent_is_active[];

    `uvm_object_utils_begin(pin_uvc_sve_env_cfg)
        `uvm_field_int(num_pin_agents, UVM_DEFAULT | UVM_DEC)
        `uvm_field_array_enum(uvm_active_passive_enum, pin_agent_is_active, UVM_DEFAULT)
    `uvm_object_utils_end
    
    constraint c_num_pin_agents {
        soft num_pin_agents inside {[1:10]};
    }

    constraint c_pin_agent_is_active {
        pin_agent_is_active.size() == num_pin_agents;
    }

    function new (string name = "pin_uvc_sve_env_cfg");
        super.new(name);

        `TOOLBOX_PLUSARG_INT_NORAND("NUM_PIN_AGENTS", num_pin_agents);
    endfunction
endclass

`endif //_PIN_UVC_SVE_ENV_CFG_SV
