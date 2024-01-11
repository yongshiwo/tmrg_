`ifndef _PIN_UVC_ENV_CFG_SV
`define _PIN_UVC_ENV_CFG_SV

class pin_uvc_env_cfg extends uvm_object;
    pin_uvc_agent_cfg agents_cfg[$];

    `uvm_object_utils_begin(pin_uvc_env_cfg)
    `uvm_object_utils_end

    function new (string name = "pin_uvc_env_cfg");
        super.new(name);
    endfunction

    function void add_agent(uvm_active_passive_enum is_active, logic start_value=1'b0);
        pin_uvc_agent_cfg tmp;
        int unsigned agent_num;

        agent_num = agents_cfg.size();

        tmp = pin_uvc_agent_cfg::type_id::create($sformatf("agents_cfg[%0d]", agent_num));
        tmp.is_active = is_active;
        tmp.start_value = start_value;

        agents_cfg.push_back(tmp);
    endfunction

    function void add_active_agent(bit do_randomize = '0, logic start_value=1'b0);
        add_agent(UVM_ACTIVE, start_value);
    endfunction

    function void add_passive_agent(bit do_randomize = '0, logic start_value=1'b0);
        add_agent(UVM_PASSIVE, start_value);
    endfunction
endclass

`endif //_PIN_UVC_ENV_CFG_SV
