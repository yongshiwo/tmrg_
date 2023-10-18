class slow_control_monitor extends uvm_monitor;

    virtual slow_control_monitor_bfm mon_bfm;
    slow_control_agent_cfg cfg;
    uvm_analysis_port #(slow_control_txn_item) aport;

    `uvm_component_utils(slow_control_monitor)

    function new (string name = "slow_control_monitor", uvm_component parent);
        super.new(name, parent);
        aport = new("aport", this);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(slow_control_agent_cfg)::get(this, "", "cfg", cfg)) begin
            `uvm_fatal(get_name(), "Unable to retrieve handle to config object")
        end
        if (!uvm_config_db#(virtual slow_control_monitor_bfm)::get(this, "", "mon_bfm", mon_bfm)) begin
            `uvm_fatal(get_name(), "Unable to retrieve handle to driver bfm")
        end
    endfunction

    function void notify_transaction(slow_control_txn_item item);
        `uvm_info("SLOW_CONTROL_MONITOR", $psprintf("txn\n%s", item.sprint()), UVM_HIGH)
        aport.write(item);
    endfunction

    virtual task run_phase(uvm_phase phase);
        mon_bfm.proxy = this;
        mon_bfm.configure_widths(cfg.reg_data_width, cfg.reg_addr_width);
        mon_bfm.run();
    endtask

endclass
