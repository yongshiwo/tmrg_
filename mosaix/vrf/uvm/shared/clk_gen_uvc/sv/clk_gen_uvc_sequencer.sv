`ifndef _CLK_GEN_UVC_SEQUENCER_SV
`define _CLK_GEN_UVC_SEQUENCER_SV

class clk_gen_uvc_sequencer extends uvm_sequencer#(clk_gen_uvc_sequence_item);
    `uvm_component_utils(clk_gen_uvc_sequencer)

    function new (string name = "clk_gen_sequencer", uvm_component parent);
        super.new(name, parent);
    endfunction
endclass

`endif //_CLK_GEN_UVC_SEQUENCER_SV
