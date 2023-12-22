package tile_data_gen_pkg;

    import uvm_pkg::*;
    import mosaix_shared_pkg::*;
    `include "uvm_macros.svh"

    typedef enum {
        TILE_DATA_GEN_DRIVE_0,
        TILE_DATA_GEN_DRIVE_1,
        TILE_DATA_GEN_DRIVE_RANDOM,
        TILE_DATA_GEN_DRIVE_PATTERN
    } tile_data_gen_drive_e;

    `include "tile_data_gen_txn_item.sv"
    `include "tile_data_gen_agent_cfg.sv"
    `include "tile_data_gen_driver.sv"
    `include "tile_data_gen_sequencer.sv"
    `include "tile_data_gen_agent.sv"
    `include "tile_data_gen_seqlib.sv"

endpackage
