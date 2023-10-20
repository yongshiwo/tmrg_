`ifndef _CLK_GEN_UVC_ENV_CFG_SV
`define _CLK_GEN_UVC_ENV_CFG_SV

class clk_gen_uvc_env_cfg extends uvm_object;
    clk_gen_uvc_agent_cfg agents_cfg[$];
    bit cov_en;

    `uvm_object_utils_begin(clk_gen_uvc_env_cfg)
    `uvm_object_utils_end

    function new (string name = "clk_gen_env_cfg");
        super.new(name);
        if ($test$plusargs("CLK_GEN_UVC_COV_DIS")) begin
            cov_en = '0;
        end
        else begin
            cov_en = '1;
        end
    endfunction

    function void add_agent (uvm_active_passive_enum is_active, time base_unit);
        clk_gen_uvc_agent_cfg tmp;

        int unsigned agent_num;
        agent_num = agents_cfg.size();

        tmp = clk_gen_uvc_agent_cfg::type_id::create($sformatf("agents_cfg[%0d]", agent_num));
		tmp.base_unit = base_unit;
        tmp.is_active = is_active;
        tmp.cov_en = cov_en;

        agents_cfg.push_back(tmp);
    endfunction

    function void add_random_agent (uvm_active_passive_enum is_active);
        clk_gen_uvc_agent_cfg tmp;

        int unsigned agent_num;
        agent_num = agents_cfg.size();

        tmp = clk_gen_uvc_agent_cfg::type_id::create($sformatf("agents_cfg[%0d]", agent_num));
        if (!tmp.randomize())
            `uvm_warning("RND_FAIL", "Agent config randomization failed")

        tmp.is_active = is_active;
        tmp.cov_en = cov_en;

        agents_cfg.push_back(tmp);
    endfunction

    function void add_active_agent(bit do_randomize = '0, time base_unit = 1ns);
        if (do_randomize) begin
            add_random_agent(UVM_ACTIVE);
        end
        else begin
            add_agent(UVM_ACTIVE, base_unit);
        end
    endfunction

    function void add_passive_agent(bit do_randomize = '0, time base_unit = 1ns);
        if (do_randomize) begin
            add_random_agent(UVM_PASSIVE);
        end
        else begin
            add_agent(UVM_PASSIVE, base_unit);
        end
    endfunction
endclass

`endif //_CLK_GEN_UVC_ENV_CFG_SV
