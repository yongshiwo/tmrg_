class lec_uplink_txn_item extends uvm_sequence_item;

    lec_uplink_datarate_e   uplink_datarate;
    tile_uplink_datarate_e  tile_datarate;
    int                     link;
    bit                     bypass_scrambling;
    bit                     bypass_interleaving;
    bit                     bypass_fec;
    lec_uplink_bfm_op_e     op;

    `uvm_object_utils_begin(lec_uplink_txn_item)
        `uvm_field_enum(lec_uplink_bfm_op_e, op, UVM_ALL_ON)
        `uvm_field_enum(lec_uplink_datarate_e, uplink_datarate, UVM_ALL_ON)
        `uvm_field_enum(tile_uplink_datarate_e, tile_datarate, UVM_ALL_ON)
        `uvm_field_int(link, UVM_ALL_ON)
        `uvm_field_int(bypass_scrambling, UVM_ALL_ON)
        `uvm_field_int(bypass_interleaving, UVM_ALL_ON)
        `uvm_field_int(bypass_fec, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "lec_uplink_txn_item");
        super.new(name);
    endfunction

endclass
