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
    logic [7:0] uplink_bfm_dat_i;
    bit [143:0] uplink_bfm_dat_o;
    assign uplink_bfm_dat_i = {tb_if.HSDATATOP_p, tb_if.HSDATABOT_p};
    lec_uplink_bfm uplink_bfm (
        .clk_10240                  (clk_if.clk[LEC_CLK_10G]),
        .cfg_uplink_datarate        (gpio_if.uplink_bfm_cfg_uplink_datarate),
        .cfg_tile_datarate          (gpio_if.uplink_bfm_cfg_tile_datarate),
        .cfg_bypass_scrambling      (gpio_if.uplink_bfm_cfg_bypass_scrambler),
        .cfg_bypass_interleaving    (gpio_if.uplink_bfm_cfg_bypass_interleaver),
        .cfg_bypass_fec             (gpio_if.uplink_bfm_cfg_bypass_fec),
        .enable                     (gpio_if.uplink_bfm_enable),
        .ready                      (gpio_if.uplink_bfm_ready),
        .dat_i                      (uplink_bfm_dat_i),
        .dat_o                      (uplink_bfm_dat_o)
    );

    //Data checker
    logic [143:0] tile_data_o;

    ////////////////////////////////////////////////////////////////////////////
    //Tile side connections

    if(IS_ACTIVE) begin: TILE_SIDE_DRIVERS

        parameter int MAX_TILE_DELAY_PS = 50_000;
        //Differential assignments
        assign tb_if.t_sbb_scrd_n = ~tb_if.t_sbb_scrd_p;
        assign tb_if.t_sbb_tx_data_n = ~tb_if.t_sbb_tx_data_p;
        assign tb_if.b_sbb_scrd_n = ~tb_if.b_sbb_scrd_p;
        assign tb_if.b_sbb_tx_data_n = ~tb_if.b_sbb_tx_data_p;

        //Default drivers
        assign tb_if.t_sbb_scrd_p = 1'b0;
        assign tb_if.b_sbb_scrd_p = 1'b0;

        //Serial drivers from Tile
        for(genvar i=0 ; i<144 ; ++i) begin:SERIAL
            bit clk;
            int phase_delay_ps;
            initial phase_delay_ps = $urandom_range(MAX_TILE_DELAY_PS, 0);
            always @(clk_if.clk[LEC_CLK_160M]) clk <= #(phase_delay_ps*1ps) clk_if.clk[LEC_CLK_160M];
            //always @(posedge clk) tile_data_o[i] <= $urandom_range(1,0);
            always @(posedge clk) tile_data_o[i] <= ((i!=0)&&(gpio_if.uplink_bfm_enable==gpio_if.uplink_bfm_ready)&&(gpio_if.uplink_bfm_enable!=8'b0)) ? 1'b0 : $urandom_range(1,0);
        end
        assign {tb_if.t_sbb_tx_data_p, tb_if.b_sbb_tx_data_p} = tile_data_o;
    end
endmodule
`endif
