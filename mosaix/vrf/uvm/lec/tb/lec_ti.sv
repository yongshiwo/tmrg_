`ifndef _LEC_TI__SV
`define _LEC_TI__SV
module lec_ti #(
    parameter string ENV_PATH = "uvm_test_top.env"
)(
    slow_control_if sc_if,
    slow_control_if pm_if,
    lec_uplink_if   uplink_if
);
    //slow_control SC-bus
    slow_control_ti #(
        .PATH({ENV_PATH,".sc_agent"}),
        .REG_ADDR_WIDTH(7),
        .REG_DATA_WIDTH(16),
        .IS_ACTIVE(1'b1)
    ) sc_ti (sc_if);

    //slow_control PM-bus
    slow_control_ti #(
        .PATH({ENV_PATH,".pm_agent"}),
        .REG_ADDR_WIDTH(7),
        .REG_DATA_WIDTH(16),
        .IS_ACTIVE(1'b1)
    ) pm_ti (pm_if);

    //Uplink data decoder (includes lpgbt datapath)
    lec_uplink_bfm uplink_bfm (uplink_if);

endmodule
`endif
