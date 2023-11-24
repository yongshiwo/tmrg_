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

    //slow_control SC-bus
    clk_gen_uvc_interface sc_clk_if();
    slow_control_if sc_if();
    slow_control_ti #(
        .PATH({ENV_PATH,".sc_agent"}),
        .REG_ADDR_WIDTH(7),
        .REG_DATA_WIDTH(16),
        .IS_ACTIVE(IS_ACTIVE)
    ) sc_ti (sc_if);
    assign tb_if.SCWR_p = sc_if.wr;
    assign sc_if.rd = tb_if.SCRD_p;
    assign sc_if.clk = sc_clk_if.clk;
    initial uvm_config_db#(virtual clk_gen_uvc_interface)::set(null, $psprintf("%s.clk_env.agents[1]", ENV_PATH), "vif", sc_clk_if);

    //slow_control PM-bus
    clk_gen_uvc_interface pm_clk_if();
    slow_control_if pm_if();
    slow_control_ti #(
        .PATH({ENV_PATH,".pm_agent"}),
        .REG_ADDR_WIDTH(7),
        .REG_DATA_WIDTH(16),
        .IS_ACTIVE(IS_ACTIVE)
    ) pm_ti (pm_if);
    assign tb_if.PMWR_p = pm_if.wr;
    assign pm_if.rd = tb_if.PMRD_p;
    assign pm_if.clk = pm_clk_if.clk;
    initial uvm_config_db#(virtual clk_gen_uvc_interface)::set(null, $psprintf("%s.clk_env.agents[2]", ENV_PATH), "vif", pm_clk_if);

    //Clock generator
    clk_gen_uvc_interface gclk_if();
    assign tb_if.GCLK_p = gclk_if.clk;
    initial uvm_config_db#(virtual clk_gen_uvc_interface)::set(null, $psprintf("%s.clk_env.agents[0]", ENV_PATH), "vif", gclk_if);

    //Reset and sync
    lec_gpio_if gpio_if();
    assign tb_if.GRSTB_p = gpio_if.rst_b;
    assign tb_if.SYNC_p  = gpio_if.sync;
    initial uvm_config_db#(virtual lec_gpio_if)::set(null, ENV_PATH, "gpio_if", gpio_if);

    ////////////////////////////////////////////////////////////////////////////
    //Tile side connections

    if(IS_ACTIVE) begin: TILE_SIDE_DRIVERS
        //Differential assignments
        assign tb_if.t_sbb_scrd_n = ~tb_if.t_sbb_scrd_p;
        //assign tb_if.t_sbb_pmrd_n = ~tb_if.t_sbb_pmrd_p;
        assign tb_if.t_sbb_tx_data_n = ~tb_if.t_sbb_tx_data_p;
        assign tb_if.b_sbb_scrd_n = ~tb_if.b_sbb_scrd_p;
        //assign tb_if.b_sbb_pmrd_n = ~tb_if.b_sbb_pmrd_p;
        assign tb_if.b_sbb_tx_data_n = ~tb_if.b_sbb_tx_data_p;

        //Default drivers
        assign tb_if.t_sbb_scrd_p = 1'b0;
        //assign tb_if.t_sbb_pmrd_p = 1'b0;
        assign tb_if.b_sbb_scrd_p = 1'b0;
        //assign tb_if.b_sbb_pmrd_p = 1'b0;

        //Serial drivers from Tile
        for(genvar i=0 ; i<72 ; ++i) begin:SERIAL
            lec_serial_driver t_ser_drv (
                .bit_rate_mbps(320),
                .data(tb_if.t_sbb_tx_data_p[i])
            );
            lec_serial_driver b_ser_drv (
                .bit_rate_mbps(320),
                .data(tb_if.b_sbb_tx_data_p[i])
            );
        end
    end
endmodule
`endif
