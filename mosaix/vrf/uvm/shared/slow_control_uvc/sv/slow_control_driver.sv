class slow_control_driver extends uvm_driver#(slow_control_txn_item);
    `uvm_component_utils(slow_control_driver)

    virtual slow_control_driver_bfm drv_bfm;
    slow_control_agent_cfg cfg;

    function new(string name = "slow_control_driver", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(slow_control_agent_cfg)::get(this, "", "cfg", cfg)) begin
            `uvm_fatal(get_name(), "Unable to retrieve handle to config object")
        end
        if (!uvm_config_db#(virtual slow_control_driver_bfm)::get(this, "", "drv_bfm", drv_bfm)) begin
            `uvm_fatal(get_name(), "Unable to retrieve handle to driver bfm")
        end
    endfunction

    virtual task run_phase(uvm_phase phase);
        slow_control_txn_item txn;
        drv_bfm.configure_clk(cfg.clk_freq_mhz, cfg.clk_jitter_ps);
        drv_bfm.configure_widths(cfg.reg_data_width, cfg.reg_addr_width);
        drv_bfm.start_clk();
        forever begin
            seq_item_port.get_next_item(txn);
            `uvm_info("SLOW_CONTROL_DRIVER", $psprintf("txn\n%s", txn.sprint()), UVM_HIGH)
            drv_bfm.drive_txn(txn);
            seq_item_port.item_done();
        end
    endtask

endclass
