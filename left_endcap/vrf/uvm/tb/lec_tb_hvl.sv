`ifndef _LEC_TB_HVL__SV
`define _LEC_TB_HVL__SV
module lec_tb_hvl #(
    parameter string ENV_PATH = "*",
    parameter bit IS_ACTIVE = 1'b0
)(
    lec_tb_if tb_if
);
    import uvm_pkg::*;
    import lec_env_pkg::*;
    `include "uvm_macros.svh"

    //Differential inputs assignments
    assign tb_if.SCWR_n = ~tb_if.SCWR_p;
    assign tb_if.PMWR_n = ~tb_if.PMWR_p;
    assign tb_if.GCLK_n = ~tb_if.GCLK_p;
    assign tb_if.SYNC_n = ~tb_if.SYNC_p;
    assign tb_if.GRSTB_n = ~tb_if.GRSTB_p;

    slow_control_if sc_if();
    slow_control_ti sc_ti(sc_if);

    slow_control_if pm_if();
    slow_control_ti pm_ti(pm_if);
endmodule
`endif
