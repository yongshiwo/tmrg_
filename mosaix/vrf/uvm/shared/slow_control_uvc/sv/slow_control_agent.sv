class slow_control_agent extends uvm_agent;

    `uvm_component_utils(slow_control_agent)

    slow_control_agent_cfg cfg;
    slow_control_sequencer sequencer;
    slow_control_driver    driver;
    slow_control_monitor   monitor;

    function new(string name = "slow_control_agent", uvm_component parent = null);
        super.new(name, parent);
    endfunction


    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db#(slow_control_agent_cfg)::get(this, "", "cfg", cfg)) begin
            `uvm_fatal(get_name(), "Unable to retrieve handle to config object")
        end

        `uvm_info(get_full_name(), $psprintf("\n%s", cfg.sprint()), UVM_MEDIUM)
        if(cfg.active == UVM_ACTIVE) begin
            driver    = slow_control_driver::type_id::create("driver", this);
            sequencer = slow_control_sequencer::type_id::create("sequencer", this);
        end
        monitor   = slow_control_monitor::type_id::create("monitor", this);

    endfunction

    virtual function void connect();
        super.connect();
        if(cfg.active == UVM_ACTIVE) begin
            driver.seq_item_port.connect(sequencer.seq_item_export);
        end
    endfunction

    virtual task run_phase(uvm_phase phase);
    endtask

endclass
