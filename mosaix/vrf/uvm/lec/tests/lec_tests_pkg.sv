package lec_tests_pkg;
    import uvm_pkg::* ;
    import lec_env_pkg::*;
    import slow_control_pkg::*;
    import lec_uplink_pkg::*;
    import mosaix_shared_pkg::*;
    import tile_data_gen_pkg::*;

    `include "uvm_macros.svh"

    `include "lec_base_test.sv"
    `include "lec_alive_test.sv"
    `include "lec_slow_control_alive_test.sv"
    `include "lec_readout_alive_test.sv"

endpackage
