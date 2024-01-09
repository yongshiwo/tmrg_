`ifndef _CLK_GEN_DRIVER_SV
`define _CLK_GEN_DRIVER_SV

class clk_gen_driver extends uvm_driver#(clk_gen_sequence_item);
    virtual clk_gen_if vif;
    clk_gen_agent_cfg cfg;

    `uvm_component_utils(clk_gen_driver)

    function new (string name = "clk_gen_driver", uvm_component parent);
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
    endfunction

    task run_phase(uvm_phase phase);
        vif.fast_clk_period = cfg.convert_to_fs(cfg.base_clk_period);
        vif.slow_clk_period = vif.fast_clk_period*cfg.max_clk_ratio;
        forever begin
            seq_item_port.get_next_item(req);
            `uvm_info(get_name(), {"Driving item\n", req.sprint()}, UVM_HIGH)

            vif.enable[req.index] = 1'b0;
            wait(vif.running[req.index] == 1'b0);

            if(req.enable) begin
              int unsigned jitter_fs = cfg.convert_to_fs(req.jitter);
                if(!(req.phase inside {[0:360]})) begin
                    `uvm_fatal(get_name(), $sformatf("Ivalid clock phase %0d. Clock phase must be specified in degrees. Txn:\n%s", req.phase, req.sprint()))
                end
                if(!(req.ratio inside {[1:cfg.max_clk_ratio]})) begin
                    `uvm_fatal(get_name(), $sformatf("Clock ratio cannot be %0d. It must be specified in the range [1:%0d]. Txn:\n%s", req.ratio, cfg.max_clk_ratio, req.sprint()))
                end
                if(jitter_fs > 500_000) begin
                    `uvm_warning(get_name(), $sformatf("Very high jitter (%0d fs)! Are you sure this is what you need? Txn:\n%s", jitter_fs, req.sprint()))
                end
                vif.ratio[req.index]  = req.ratio;
                vif.jitter[req.index] = jitter_fs;
                vif.phase[req.index]  = req.phase;
                vif.enable[req.index] = 1'b1;
                wait(vif.running[req.index] == 1'b1);
            end

            seq_item_port.item_done();
        end
    endtask
endclass

`endif //_CLK_GEN_DRIVER_SV
