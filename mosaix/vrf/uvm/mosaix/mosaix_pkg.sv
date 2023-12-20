package mosaix_pkg;
    import uvm_pkg::* ;
    import slow_control_pkg::* ;
    import clk_gen_pkg::* ;
    import tile_env_pkg::* ;
    import lec_env_pkg::* ;

    `include "uvm_macros.svh"

    `include "mosaix_vsqr.sv"
    `include "mosaix_env_cfg.sv"
    `include "mosaix_env.sv"

    `include "mosaix_base_seq.sv"
    `include "mosaix_boot_seq.sv"

    `include "mosaix_base_test.sv"
    `include "mosaix_alive_test.sv"
endpackage
