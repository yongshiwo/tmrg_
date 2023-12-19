`ifndef _TILE_TI__SV
`define _TILE_TI__SV
module tile_ti #(
    parameter string ENV_PATH = "uvm_test_top.env",
    parameter bit IS_ACTIVE = 1'b1
)(
    slow_control_if sc_if
);
    import uvm_pkg::*;
    import tile_env_pkg::*;
    `include "uvm_macros.svh"

    slow_control_ti #(
        .PATH({ENV_PATH,".sc_agent"}),
        .REG_ADDR_WIDTH(7),
        .REG_DATA_WIDTH(16),
        .MANCHESTER_CODING_ENABLE(1'b0),
        .IS_ACTIVE(IS_ACTIVE)
    ) sc_ti (sc_if);

endmodule
`endif
