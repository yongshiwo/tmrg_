class slow_control_agent_cfg extends uvm_object;

    virtual slow_control_monitor_bfm mon_bfm;
    virtual slow_control_driver_bfm  drv_bfm;

    uvm_active_passive_enum active = UVM_ACTIVE;
    bit has_functional_coverage = 1;
    bit has_scoreboard = 1;
    int reg_data_width = 16;
    int reg_addr_width = 7;

    `uvm_object_utils_begin(slow_control_agent_cfg)
        `uvm_field_enum(uvm_active_passive_enum,  active, UVM_ALL_ON)
        `uvm_field_int(has_functional_coverage, UVM_ALL_ON)
        `uvm_field_int(has_scoreboard, UVM_ALL_ON)
        `uvm_field_int(reg_data_width, UVM_ALL_ON)
        `uvm_field_int(reg_addr_width, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "slow_control_agent_cfg");
        super.new(name);
    endfunction

endclass
