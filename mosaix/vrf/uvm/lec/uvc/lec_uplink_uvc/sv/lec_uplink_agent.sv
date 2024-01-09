class lec_uplink_agent extends uvm_agent;

    `uvm_component_utils(lec_uplink_agent)

    lec_uplink_agent_cfg    cfg;
    lec_uplink_sequencer    sequencer;
    lec_uplink_driver       driver;
    lec_uplink_monitor      monitor;

    function new(string name = "lec_uplink_agent", uvm_component parent = null);
        super.new(name, parent);
    endfunction


    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db#(lec_uplink_agent_cfg)::get(this, "", "cfg", cfg)) begin
            `uvm_fatal(get_name(), "Unable to retrieve handle to config object")
        end

        `uvm_info(get_full_name(), $psprintf("\n%s", cfg.sprint()), UVM_HIGH)
        if(cfg.active == UVM_ACTIVE) begin
            driver    = lec_uplink_driver::type_id::create("driver", this);
            sequencer = lec_uplink_sequencer::type_id::create("sequencer", this);
        end
        monitor   = lec_uplink_monitor::type_id::create("monitor", this);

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
