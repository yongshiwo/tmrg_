`ifndef _CLK_GEN_UVC_DRIVER_SV
`define _CLK_GEN_UVC_DRIVER_SV

class clk_gen_uvc_driver extends uvm_driver#(clk_gen_uvc_sequence_item);
    virtual clk_gen_uvc_interface vif;
    clk_gen_uvc_agent_cfg   agent_cfg;

    int unsigned current_period;
    bit enable_jitter;
    bit enable;
    string randstate;

    `uvm_component_utils(clk_gen_uvc_driver)

    function new (string name = "clk_gen_driver", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db#(virtual clk_gen_uvc_interface)::get(get_parent(), "", "vif", vif)) begin
            `uvm_fatal(get_name(), "Unable to retrieve virtual interface")
        end

        if (!uvm_config_db#(clk_gen_uvc_agent_cfg)::get(get_parent(), "", "cfg", agent_cfg)) begin
            `uvm_fatal(get_name(), "Unable to retrieve agent configuration")
        end
    endfunction

    task run_phase(uvm_phase phase);
        forever begin
            seq_item_port.get_next_item(req);
            `uvm_info(get_name(), {"Driving item\n", req.sprint()}, UVM_HIGH)
            vif.enable = 1'b0;
            #(vif.period_ps*1ps);
            vif.period_ps = int'(agent_cfg.base_units_to_ps(req.period));
            vif.max_jitter_ps = int'(agent_cfg.base_units_to_ps(req.max_jitter));
            vif.phase_delay_ps = (vif.period_ps*req.phase)/360;
            vif.enable = 1'b1;
            seq_item_port.item_done();
        end
    endtask
endclass

`endif //_CLK_GEN_UVC_DRIVER_SV
