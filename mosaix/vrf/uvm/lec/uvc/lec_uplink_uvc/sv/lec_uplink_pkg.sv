package lec_uplink_pkg;

    import uvm_pkg::*;
    import mosaix_shared_pkg::*;
    `include "uvm_macros.svh"

    typedef enum {
        LEC_UPLINK_BFM_CONFIGURE_DATARATES,
        LEC_UPLINK_BFM_CONFIGURE_LINK,
        LEC_UPLINK_BFM_ENABLE,
        LEC_UPLINK_BFM_WAIT_FOR_READY
    } lec_uplink_bfm_op_e;

    `include "lec_uplink_txn_item.sv"
    `include "lec_uplink_agent_cfg.sv"
    `include "lec_uplink_driver.sv"
    `include "lec_uplink_monitor.sv"
    `include "lec_uplink_sequencer.sv"
    `include "lec_uplink_agent.sv"
    `include "lec_uplink_seqlib.sv"

endpackage
