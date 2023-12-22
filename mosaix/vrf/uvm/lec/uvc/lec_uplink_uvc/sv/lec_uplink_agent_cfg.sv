class lec_uplink_agent_cfg extends uvm_object;

    uvm_active_passive_enum active = UVM_ACTIVE;
    bit has_functional_coverage = 1;

    `uvm_object_utils_begin(lec_uplink_agent_cfg)
        `uvm_field_enum(uvm_active_passive_enum,  active, UVM_ALL_ON)
        `uvm_field_int(has_functional_coverage, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "lec_uplink_agent_cfg");
        super.new(name);
    endfunction

endclass
