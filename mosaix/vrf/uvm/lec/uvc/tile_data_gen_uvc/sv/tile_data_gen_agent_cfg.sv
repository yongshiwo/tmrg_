class tile_data_gen_agent_cfg extends uvm_object;

    uvm_active_passive_enum is_active = UVM_ACTIVE;
    rand int delay_ps[NUM_TILES];

    constraint delay_c {
        foreach(delay_ps[i]) delay_ps[i] inside {[0:50_000]};
    }

    `uvm_object_utils_begin(tile_data_gen_agent_cfg)
        `uvm_field_enum(uvm_active_passive_enum, is_active, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "tile_data_gen_agent_cfg");
        super.new(name);
    endfunction

endclass
