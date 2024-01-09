class tile_data_gen_agent extends uvm_agent;

    `uvm_component_utils(tile_data_gen_agent)

    tile_data_gen_agent_cfg    cfg;
    tile_data_gen_sequencer    sequencer;
    tile_data_gen_driver       driver;

    function new(string name = "tile_data_gen_agent", uvm_component parent = null);
        super.new(name, parent);
    endfunction


    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db#(tile_data_gen_agent_cfg)::get(this, "", "cfg", cfg)) begin
            `uvm_fatal(get_name(), "Unable to retrieve handle to config object")
        end

        `uvm_info(get_full_name(), $psprintf("\n%s", cfg.sprint()), UVM_HIGH)
        if(cfg.is_active == UVM_ACTIVE) begin
            driver    = tile_data_gen_driver::type_id::create("driver", this);
            sequencer = tile_data_gen_sequencer::type_id::create("sequencer", this);
        end

    endfunction

    virtual function void connect();
        super.connect();
        if(cfg.is_active == UVM_ACTIVE) begin
            driver.seq_item_port.connect(sequencer.seq_item_export);
        end
    endfunction

    virtual task run_phase(uvm_phase phase);
    endtask

endclass
