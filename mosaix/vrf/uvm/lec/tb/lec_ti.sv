`ifndef _LEC_TI__SV
`define _LEC_TI__SV
// This module contain all parts of LEC tb which are reused at mosaix level
module lec_ti #(
    parameter string ENV_PATH = "uvm_test_top.env"
)(
    slow_control_if     sc_if,
    slow_control_if     pm_if,
    lec_uplink_if       uplink_if,
    pin_uvc_interface   rst_if,
    pin_uvc_interface   sync_if,
    tile_data_gen_if    tile_if,
    clk_gen_if          clk_if
);
    import mosaix_shared_pkg::*;
    import uvm_pkg::*;

    //slow_control SC-bus
    slow_control_ti #(
        .PATH({ENV_PATH,".sc_agent"}),
        .REG_ADDR_WIDTH(7),
        .REG_DATA_WIDTH(16),
        .IS_ACTIVE(1'b1)
    ) sc_ti (sc_if);
    assign sc_if.clk = clk_if.clk[CLK_SC];

    //slow_control PM-bus
    slow_control_ti #(
        .PATH({ENV_PATH,".pm_agent"}),
        .REG_ADDR_WIDTH(7),
        .REG_DATA_WIDTH(16),
        .IS_ACTIVE(1'b1)
    ) pm_ti (pm_if);
    assign pm_if.clk = clk_if.clk[CLK_PM];

    //Uplink data decoder (includes lpgbt datapath)
    lec_uplink_bfm uplink_bfm (uplink_if);
    assign uplink_if.clk_10240 = clk_if.clk[CLK_10G];

    assign tile_if.clk = clk_if.clk[CLK_160M];

    initial begin
        uvm_config_db#(virtual clk_gen_if)::set(null, {ENV_PATH, ".clk_agent"}, "vif", clk_if);
        uvm_config_db#(virtual pin_uvc_interface)::set(null, {ENV_PATH, ".pin_env.agents[0]"}, "vif", rst_if);
        uvm_config_db#(virtual pin_uvc_interface)::set(null, {ENV_PATH, ".pin_env.agents[1]"}, "vif", sync_if);
        uvm_config_db#(virtual lec_uplink_if)::set(null, {ENV_PATH, ".uplink_agent"}, "vif", uplink_if);
        uvm_config_db#(virtual tile_data_gen_if)::set(null, {ENV_PATH, ".tile_agent"}, "vif", tile_if);
    end

endmodule
`endif
