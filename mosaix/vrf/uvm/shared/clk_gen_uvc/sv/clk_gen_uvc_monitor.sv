`ifndef _CLK_GEN_UVC_MONITOR_SV
`define _CLK_GEN_UVC_MONITOR_SV

class clk_gen_uvc_monitor extends uvm_monitor;
    uvm_analysis_port#(clk_gen_uvc_sequence_item) ap;
    clk_gen_uvc_sequence_item itm;
    clk_gen_uvc_agent_cfg agent_cfg;

    virtual clk_gen_uvc_interface vif;

    `uvm_component_utils(clk_gen_uvc_monitor)

    function new (string name = "clk_gen_monitor", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        `TOOLBOX_GET_VIF(virtual clk_gen_uvc_interface, get_parent())
        `TOOLBOX_GET_OBJECT_OR_FAIL("cfg", agent_cfg, clk_gen_uvc_agent_cfg, get_parent())

        ap = new("ap", this);
    endfunction

    task run_phase(uvm_phase phase);
        itm = clk_gen_uvc_sequence_item::type_id::create("itm");
        itm.period = 0;

        forever begin
            @(posedge vif.enable);
            itm.period = agent_cfg.ps_to_base_units(vif.period_ps);
            itm.max_jitter = agent_cfg.ps_to_base_units(vif.max_jitter_ps);
            itm.phase = (vif.phase_delay_ps*360)/vif.period_ps;
            ap.write(itm);
        end
    endtask
endclass

`endif //_CLK_GEN_UVC_MONITOR_SV
