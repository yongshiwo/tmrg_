class tile_data_gen_driver extends uvm_driver#(tile_data_gen_txn_item);
    `uvm_component_utils(tile_data_gen_driver)

    virtual tile_data_gen_if vif;
    tile_data_gen_agent_cfg cfg;
    local int pattern[NUM_TILES];
    local tile_data_gen_drive_e value[NUM_TILES];


    function new(string name = "tile_data_gen_driver", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual tile_data_gen_if)::get(get_parent(), "", "vif", vif)) begin
            `uvm_fatal(get_name(), "Unable to retrieve handle to virtual interface")
        end
        if (!uvm_config_db#(tile_data_gen_agent_cfg)::get(get_parent(), "", "cfg", cfg)) begin
            `uvm_fatal(get_name(), "Unable to retrieve tile_data_gen_agent_cfg object")
        end
    endfunction

    task drive_tile(int t);
        fork
            forever begin
                if(value[t] == TILE_DATA_GEN_DRIVE_RANDOM) begin
                    pattern[t] = $urandom();
                end
                for(int i=31 ; i>=0 ; i--) @(posedge vif.clk_drv[t]) vif.drv.dat[t] <= pattern[t][i];
            end
        join_none
    endtask

    virtual task run_phase(uvm_phase phase);
        foreach(cfg.delay_ps[t]) begin
            value[t]    = TILE_DATA_GEN_DRIVE_0;
            pattern[t]  = 32'b0;
            vif.delay_ps[t] = cfg.delay_ps[t];
            drive_tile(t);
        end

        forever begin
            tile_data_gen_txn_item txn;
            seq_item_port.get_next_item(txn);
            `uvm_info(get_name(), $psprintf("txn\n%s", txn.sprint()), UVM_HIGH)
            value[txn.tile] = txn.value;
            pattern[txn.tile] = txn.pattern;
            seq_item_port.item_done();
        end
    endtask

endclass
