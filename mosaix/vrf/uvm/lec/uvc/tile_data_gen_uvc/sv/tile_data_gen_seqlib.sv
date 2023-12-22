class tile_data_gen_seq extends uvm_sequence #(tile_data_gen_txn_item);

    rand tile_data_gen_txn_item itm[NUM_TILES];

    constraint link_c {
        foreach(itm[t]) itm[t].tile == t;
    }

    constraint drive_all_0 {
        foreach(itm[t]) itm[t].value == TILE_DATA_GEN_DRIVE_0;
    }

    constraint drive_all_random {
        foreach(itm[t]) itm[t].value == TILE_DATA_GEN_DRIVE_RANDOM;
    }

    `uvm_object_utils(tile_data_gen_seq)

    function new(string name = "tile_data_gen_seq");
        super.new(name);
        foreach(itm[i]) begin
            itm[i] = tile_data_gen_txn_item::type_id::create($sformatf("itm[%0d]", i));
        end
        drive_all_0.constraint_mode(0);
        drive_all_random.constraint_mode(0);
    endfunction

    virtual task body();
        foreach(itm[i]) begin
            wait_for_grant();
            send_request(itm[i]);
            wait_for_item_done();
        end
    endtask

endclass
