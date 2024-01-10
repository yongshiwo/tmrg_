`ifndef _TILE_TI__SV
`define _TILE_TI__SV
module tile_ti #(
    parameter string ENV_PATH = "uvm_test_top.env",
    parameter bit IS_ACTIVE = 1'b1
)(
    clk_gen_if          clk_if,
    pin_uvc_interface   rst_if,
    pin_uvc_interface   sync_if,
    slow_control_if     sc_if
);
    import uvm_pkg::*;

    slow_control_ti #(
        .PATH({ENV_PATH,".sc_agent"}),
        .REG_ADDR_WIDTH(7),
        .REG_DATA_WIDTH(16),
        .MANCHESTER_CODING_ENABLE(~IS_ACTIVE), //Enable this only at MOSAIX level
        .IS_ACTIVE(IS_ACTIVE)
    ) sc_ti (sc_if);

    initial begin
        uvm_config_db#(virtual clk_gen_if)::set(null, {ENV_PATH, ".clk_agent"}, "vif", clk_if);
        uvm_config_db#(virtual pin_uvc_interface)::set(null, {ENV_PATH, ".pin_env.agents[0]"}, "vif", rst_if);
        uvm_config_db#(virtual pin_uvc_interface)::set(null, {ENV_PATH, ".pin_env.agents[1]"}, "vif", sync_if);
    end

endmodule
`endif
