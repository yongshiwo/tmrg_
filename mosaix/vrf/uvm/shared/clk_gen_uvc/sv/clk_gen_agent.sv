`ifndef _CLK_GEN_AGENT_SV
`define _CLK_GEN_AGENT_SV

class clk_gen_agent extends uvm_agent;
    clk_gen_driver      drv;
    clk_gen_sequencer   sqr;
    clk_gen_monitor     mon;

    clk_gen_agent_cfg   cfg;

    `uvm_component_utils(clk_gen_agent)

    function new (string name = "clk_gen_agent", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase (uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db #(clk_gen_agent_cfg)::get(this, "", "cfg", cfg)) begin
            `uvm_fatal(get_name(), "Could not retrieve clk_gen_agent_cfg from config db")
        end

        if (cfg.is_active) begin
            drv = clk_gen_driver::type_id::create("drv", this);
            sqr = clk_gen_sequencer::type_id::create("sqr", this);
        end
        mon = clk_gen_monitor::type_id::create("mon", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        if (cfg.is_active) begin
            drv.seq_item_port.connect(sqr.seq_item_export);
        end
    endfunction
endclass

`endif //_CLK_GEN_AGENT_SV
