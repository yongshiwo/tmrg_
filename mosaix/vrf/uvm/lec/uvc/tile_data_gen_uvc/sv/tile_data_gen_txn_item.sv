class tile_data_gen_txn_item extends uvm_sequence_item;

    rand int                    tile;
    rand tile_data_gen_drive_e  value;
    rand int                    pattern;

    constraint ranges_c {
        tile inside {[0:NUM_TILES-1]};
        value == TILE_DATA_GEN_DRIVE_0 -> pattern == 32'b0;
        value == TILE_DATA_GEN_DRIVE_1 -> pattern == {32{1'b1}};
    }

    `uvm_object_utils_begin(tile_data_gen_txn_item)
        `uvm_field_int(tile, UVM_ALL_ON)
        `uvm_field_enum(tile_data_gen_drive_e, value, UVM_ALL_ON)
        `uvm_field_int(pattern, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "tile_data_gen_txn_item");
        super.new(name);
    endfunction

endclass
