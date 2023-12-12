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
    import clk_gen_pkg::*;
    `include "uvm_macros.svh"

    //Differential inputs assignments
    assign tb_if.SCWR_n = ~tb_if.SCWR_p;
    assign tb_if.PMWR_n = ~tb_if.PMWR_p;
    assign tb_if.GCLK_n = ~tb_if.GCLK_p;
    assign tb_if.SYNC_n = ~tb_if.SYNC_p;
    assign tb_if.GRSTB_n = ~tb_if.GRSTB_p;

    // Clock interface
    clk_gen_if clk_if ();
    initial begin
        uvm_config_db#(virtual clk_gen_if)::set(null, {ENV_PATH, ".clk_agent"}, "vif", clk_if);
    end

    //slow_control SC-bus
    slow_control_if sc_if();
    slow_control_ti #(
        .PATH({ENV_PATH,".sc_agent"}),
        .REG_ADDR_WIDTH(7),
        .REG_DATA_WIDTH(16),
        .IS_ACTIVE(IS_ACTIVE)
    ) sc_ti (sc_if);
    assign tb_if.SCWR_p = sc_if.wr;
    assign sc_if.rd = tb_if.SCRD_p;
    assign sc_if.clk = clk_if.clk[LEC_CLK_SC];

    //slow_control PM-bus
    slow_control_if pm_if();
    slow_control_ti #(
        .PATH({ENV_PATH,".pm_agent"}),
        .REG_ADDR_WIDTH(7),
        .REG_DATA_WIDTH(16),
        .IS_ACTIVE(IS_ACTIVE)
    ) pm_ti (pm_if);
    assign tb_if.PMWR_p = pm_if.wr;
    assign pm_if.rd = tb_if.PMRD_p;
    assign pm_if.clk = clk_if.clk[LEC_CLK_PM];

    //Clock generator
    assign tb_if.GCLK_p = clk_if.clk[LEC_CLK_GCLK];

    //Reset and sync
    lec_gpio_if gpio_if();
    assign tb_if.GRSTB_p = gpio_if.rst_b;
    assign tb_if.SYNC_p  = gpio_if.sync;
    initial uvm_config_db#(virtual lec_gpio_if)::set(null, ENV_PATH, "gpio_if", gpio_if);

    //Uplink data decoder (includes lpgbt datapath)
    bit [71:0] top_lec_uplink_bfm_dat_o;
    bit [71:0] bot_lec_uplink_bfm_dat_o;
    bit top_lec_uplink_bfm_dat_o_valid;
    bit bot_lec_uplink_bfm_dat_o_valid;
    lec_uplink_bfm bot_lec_uplink_bfm (
        .clk_10240                  (clk_if.clk[LEC_CLK_10G]),
        .cfg_datarate               (gpio_if.uplink_datarate),
        .cfg_bypass_scrambling      (1'b1),
        .cfg_bypass_interleaving    (1'b1),
        .cfg_bypass_fec             (1'b1),
        .dat_i                      (tb_if.HSDATABOT_p),
        .dat_i_valid                (gpio_if.uplink_rx_en),
        .dat_o                      (bot_lec_uplink_bfm_dat_o),
        .dat_o_valid                (bot_lec_uplink_bfm_dat_o_valid)
    );

    lec_uplink_bfm top_lec_uplink_bfm (
        .clk_10240                  (clk_if.clk[LEC_CLK_10G]),
        .cfg_datarate               (gpio_if.uplink_datarate),
        .cfg_bypass_scrambling      (1'b1),
        .cfg_bypass_interleaving    (1'b1),
        .cfg_bypass_fec             (1'b1),
        .dat_i                      (tb_if.HSDATATOP_p),
        .dat_i_valid                (gpio_if.uplink_rx_en),
        .dat_o                      (top_lec_uplink_bfm_dat_o),
        .dat_o_valid                (top_lec_uplink_bfm_dat_o_valid)
    );

    ////////////////////////////////////////////////////////////////////////////
    //Tile side connections

    if(IS_ACTIVE) begin: TILE_SIDE_DRIVERS

        parameter int MAX_TILE_DELAY_PS = 50_000;
        //Differential assignments
        assign tb_if.t_sbb_scrd_n = ~tb_if.t_sbb_scrd_p;
        assign tb_if.t_sbb_pmrd_n = ~tb_if.t_sbb_pmrd_p;
        assign tb_if.b_sbb_scrd_n = ~tb_if.b_sbb_scrd_p;
        assign tb_if.b_sbb_pmrd_n = ~tb_if.b_sbb_pmrd_p;
        assign tb_if.t_sbb_tx_data_n = ~tb_if.t_sbb_tx_data_p;
        assign tb_if.b_sbb_tx_data_n = ~tb_if.b_sbb_tx_data_p;

        //Default drivers
        assign tb_if.t_sbb_scrd_p = 1'b0;
        assign tb_if.t_sbb_pmrd_p = 1'b0;
        assign tb_if.b_sbb_scrd_p = 1'b0;
        assign tb_if.b_sbb_pmrd_p = 1'b0;

        //Serial drivers from Tile
        for(genvar i=0 ; i<72 ; ++i) begin:SERIAL_TOP
            bit clk;
            int phase_delay_ps;
            initial phase_delay_ps = $urandom_range(MAX_TILE_DELAY_PS, 0);
            always @(clk_if.clk[LEC_CLK_160M]) clk <= #(phase_delay_ps*1ps) clk_if.clk[LEC_CLK_160M];
            //always @(posedge clk) tb_if.t_sbb_tx_data_p[i] <= $urandom_range(1,0);
            always @(posedge clk) tb_if.t_sbb_tx_data_p[i] <= top_lec_uplink_bfm_dat_o_valid ? 1'b0 : $urandom_range(1,0);
        end

        for(genvar i=0 ; i<72 ; ++i) begin:SERIAL_BOT
            bit clk;
            int phase_delay_ps;
            initial phase_delay_ps = $urandom_range(MAX_TILE_DELAY_PS, 0);
            always @(clk_if.clk[LEC_CLK_160M]) clk <= #(phase_delay_ps*1ps) clk_if.clk[LEC_CLK_160M];
            //always @(posedge clk) tb_if.b_sbb_tx_data_p[i] <= $urandom_range(1,0);
            always @(posedge clk) tb_if.b_sbb_tx_data_p[i] <= bot_lec_uplink_bfm_dat_o_valid&(i!=0) ? 1'b0 : $urandom_range(1,0);
        end
    end
endmodule
`endif
