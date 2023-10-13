class slow_control_monitor extends uvm_monitor;

    virtual slow_control_driver_bfm mon_bfm;
    slow_control_agent_cfg cfg;

    `uvm_component_utils(slow_control_monitor)

    function new (string name = "slow_control_monitor", uvm_component parent);
        super.new(name, parent);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
    endfunction

    virtual task run_phase(uvm_phase phase);
    endtask

endclass
