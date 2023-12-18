package lec_env_pkg;
    import uvm_pkg::* ;
    import slow_control_pkg::* ;
    import clk_gen_pkg::* ;
    import sc_lec_regs_pkg::*;

    `include "uvm_macros.svh"

    `include "lec_types.sv"

    `include "lec_vsqr.sv"
    `include "lec_env_cfg.sv"
    `include "lec_env.sv"

    `include "lec_base_seq.sv"
    `include "lec_boot_seq.sv"

endpackage
