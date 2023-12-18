`ifndef _CLK_GEN_MONITOR_SV
`define _CLK_GEN_MONITOR_SV

class clk_gen_monitor extends uvm_monitor;
    uvm_analysis_port#(clk_gen_sequence_item) ap;
    virtual clk_gen_if vif;
    clk_gen_agent_cfg cfg;

    `uvm_component_utils(clk_gen_monitor)

    function new (string name = "clk_gen_monitor", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual clk_gen_if)::get(get_parent(), "", "vif", vif)) begin
            `uvm_fatal(get_name(), "Unable to retrieve virtual interface from config db")
        end
        if (!uvm_config_db#(clk_gen_agent_cfg)::get(get_parent(), "", "cfg", cfg)) begin
            `uvm_fatal(get_name(), "Unable to retrieve agent configuration")
        end
        ap = new("ap", this);
    endfunction

    task monitor_clk(int idx);
        clk_gen_sequence_item itm;

        @(vif.enable[idx]);
        itm = clk_gen_sequence_item::type_id::create("itm");
        itm.index           = idx;
        itm.name            = cfg.get_clk_name(idx);
        itm.ratio           = vif.ratio[idx];
        itm.jitter          = vif.jitter[idx];
        itm.phase           = vif.phase[idx];
        itm.enable          = ~vif.enable[idx];
        `uvm_info(get_name(), {"Monitored clk gen uvc txn:\n", itm.sprint()}, UVM_HIGH)
        ap.write(itm);
    endtask

    task run_phase(uvm_phase phase);
        fork begin //isolation_thread
            for(int i=0; i<NUM_CLKS; ++i) begin
              fork
                 automatic int idx = i;
                 begin
                    forever monitor_clk(idx);
                 end
              join_none
            end
            wait fork;
        end join //isolation_thread
    endtask

endclass

`endif //_CLK_GEN_MONITOR_SV
