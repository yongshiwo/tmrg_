`ifndef _CLK_GEN_SEQUENCER_SV
`define _CLK_GEN_SEQUENCER_SV

class clk_gen_sequencer extends uvm_sequencer#(clk_gen_sequence_item);
    `uvm_component_utils(clk_gen_sequencer)
    clk_gen_agent_cfg cfg;

    function new (string name = "clk_gen_sequencer", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(clk_gen_agent_cfg)::get(get_parent(), "", "cfg", cfg)) begin
            `uvm_fatal(get_name(), "Unable to retrieve agent configuration")
        end
    endfunction

endclass

`endif //_CLK_GEN_SEQUENCER_SV
