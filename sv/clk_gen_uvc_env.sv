`ifndef _CLK_GEN_UVC_ENV_SV
`define _CLK_GEN_UVC_ENV_SV

class clk_gen_uvc_env extends uvm_env;
    clk_gen_uvc_env_cfg cfg;
    clk_gen_uvc_agent agents[];

    `uvm_component_utils(clk_gen_uvc_env)

    function new (string name = "clk_gen_env", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        `TOOLBOX_GET_OBJECT_OR_CREATE("cfg", cfg, clk_gen_uvc_env_cfg, this)

        agents = new[cfg.agents_cfg.size()];
        foreach (cfg.agents_cfg[n]) begin
            uvm_config_db#(clk_gen_uvc_agent_cfg)::set(this, $sformatf("agents[%0d]", n), "cfg", cfg.agents_cfg[n]);
            agents[n] = clk_gen_uvc_agent::type_id::create($sformatf("agents[%0d]", n), this);
        end
    endfunction
endclass

`endif //_CLK_GEN_UVC_ENV_SV
