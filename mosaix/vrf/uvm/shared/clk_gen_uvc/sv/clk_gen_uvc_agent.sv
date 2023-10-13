`ifndef _CLK_GEN_UVC_AGENT_SV
`define _CLK_GEN_UVC_AGENT_SV

class clk_gen_uvc_agent extends uvm_agent;
    clk_gen_uvc_driver drv;
    clk_gen_uvc_sequencer sqr;
    clk_gen_uvc_monitor mon;

    clk_gen_uvc_agent_cfg cfg;

    clk_gen_uvc_cov_collector cov_collector;

    `uvm_component_utils(clk_gen_uvc_agent)

    function new (string name = "clk_gen_agent", uvm_component parent);
        super.new(name, parent);
    endfunction

    function uvm_active_passive_enum get_is_active();
        return cfg.is_active;
    endfunction

    function bit active();
        return (get_is_active() == UVM_ACTIVE);
    endfunction


    function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        `uvm_info(get_name(), "Starting build phase", UVM_DEBUG)
        `TOOLBOX_GET_OBJECT_OR_FAIL("cfg", cfg, clk_gen_uvc_agent_cfg, this)

        if (active()) begin
            drv = clk_gen_uvc_driver::type_id::create("drv", this);
            sqr = clk_gen_uvc_sequencer::type_id::create("sqr", this);
        end

        if (cfg.cov_en == '1) begin
            cov_collector = clk_gen_uvc_cov_collector::type_id::create("cov_collector", this);
        end

        mon = clk_gen_uvc_monitor::type_id::create("mon", this);
        `uvm_info(get_name(), "Build phase done", UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        if (active()) begin
            drv.seq_item_port.connect(sqr.seq_item_export);
        end

        if (cfg.cov_en == '1) begin
            mon.ap.connect(cov_collector.analysis_export);
        end
    endfunction
endclass

`endif //_CLK_GEN_UVC_AGENT_SV
