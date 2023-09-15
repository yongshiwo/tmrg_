class slow_control_agent_cfg extends uvm_object;

    `uvm_object_utils(slow_control_agent_cfg)

    virtual slow_control_monitor_bfm mon_bfm;
    virtual slow_control_driver_bfm  drv_bfm;

    uvm_active_passive_enum active = UVM_ACTIVE;
    bit has_functional_coverage = 1;
    bit has_scoreboard = 1;
    int reg_data_width = 16;
    int reg_addr_width = 7;

    function new(string name = "slow_control_agent_cfg");
        super.new(name);
    endfunction

endclass
