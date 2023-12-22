package lec_env_pkg;
    import uvm_pkg::* ;
    import slow_control_pkg::* ;
    import clk_gen_pkg::* ;
    import pin_uvc_pkg::*;
    import mosaix_shared_pkg::*;
    import lec_uplink_pkg::*;
    import tile_data_gen_pkg::*;

    `include "uvm_macros.svh"

    `include "lec_vsqr.sv"
    `include "lec_env_cfg.sv"
    `include "lec_env.sv"

    `include "lec_base_seq.sv"
    `include "lec_boot_seq.sv"
    `include "lec_uplink_init_seq.sv"

endpackage
