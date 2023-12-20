package tile_env_pkg;
    import uvm_pkg::* ;
    import slow_control_pkg::* ;
    import clk_gen_pkg::* ;
    import pin_uvc_pkg::* ;

    `include "uvm_macros.svh"

    typedef enum {
        TILE_CLK_160M,
        TILE_CLK_SC
    } tile_clk_idx_e;

    `include "tile_vsqr.sv"
    `include "tile_env_cfg.sv"
    `include "tile_env.sv"

    `include "tile_base_seq.sv"
    `include "tile_boot_seq.sv"

endpackage
