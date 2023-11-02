`ifndef _CLK_GEN_UVC_SVE_ENV_SV
`define _CLK_GEN_UVC_SVE_ENV_SV

class clk_gen_uvc_sve_env extends uvm_env;
    clk_gen_uvc_env clk_env;
    pin_uvc_env pin_env;

    clk_gen_uvc_env_cfg clk_env_cfg;
    pin_uvc_env_cfg pin_env_cfg;

    clk_gen_uvc_sve_scb scb;

    clk_gen_uvc_sve_vsqr vsqr;

    bit randomize_agents;

    `uvm_component_utils(clk_gen_uvc_sve_env)

    function new (string name = "clk_gen_uvc_sve_env", uvm_component parent);
        super.new(name, parent);
        randomize_agents = '0;
    endfunction

    function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        `uvm_info(get_name(), "Starting build phase", UVM_HIGH)
        clk_env_cfg = clk_gen_uvc_env_cfg::type_id::create("clk_env_cfg");
        clk_env_cfg.add_active_agent(randomize_agents);
        uvm_config_db#(clk_gen_uvc_env_cfg)::set(this, "clk_env", "cfg", clk_env_cfg);

        pin_env_cfg = pin_uvc_env_cfg::type_id::create("pin_env_cfg");
        pin_env_cfg.add_active_agent(randomize_agents);
        pin_env_cfg.add_active_agent(randomize_agents);
        pin_env_cfg.add_passive_agent(randomize_agents);
        uvm_config_db#(pin_uvc_env_cfg)::set(this, "pin_env", "cfg", pin_env_cfg);

        clk_env = clk_gen_uvc_env::type_id::create("clk_env", this);
        pin_env = pin_uvc_env::type_id::create("pin_env", this);

        scb = clk_gen_uvc_sve_scb::type_id::create("scb", this);

        vsqr = clk_gen_uvc_sve_vsqr::type_id::create("vsqr", this);
        `uvm_info(get_name(), "Build phase done", UVM_HIGH)
    endfunction

    function void connect_phase (uvm_phase phase);
        vsqr.clk_sqr = clk_env.agents[0].sqr;
        vsqr.rst_sqr = pin_env.agents[0].sqr;
        vsqr.enable_sqr = pin_env.agents[1].sqr;

        clk_env.agents[0].mon.ap.connect(scb.analysis_export);
    endfunction
endclass

`endif //_CLK_GEN_UVC_SVE_ENV_SV
