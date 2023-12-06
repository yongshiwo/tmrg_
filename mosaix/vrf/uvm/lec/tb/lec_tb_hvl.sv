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
        clk_gen_agent_cfg clk_agent_cfg;
        clk_agent_cfg                 = clk_gen_agent_cfg::type_id::create("clk_agent_cfg");
        clk_agent_cfg.time_unit       = CLK_GEN_UVC_TIME_UNIT_FS;
        clk_agent_cfg.base_clk_period = 97_656;  //in fs
        clk_agent_cfg.max_clk_ratio   = 2048;
        clk_agent_cfg.is_active       = UVM_ACTIVE;
        clk_agent_cfg.register_clk("clk_gclk", 0);  //160MHz reference clock
        clk_agent_cfg.register_clk("clk_dser", 1);  //De-serializer clock 1.28GHz
        clk_agent_cfg.register_clk("clk_scsc", 2);  //Slow control SC clock
        clk_agent_cfg.register_clk("clk_scpm", 3);  //Slow control PM clock
        clk_agent_cfg.register_clk("clk_bx", 4);  //BX clock
        `uvm_info("LEC_TB", {"Registered clocks:", clk_agent_cfg.sprint_registered_clocks()}, UVM_MEDIUM)
        uvm_config_db#(clk_gen_agent_cfg)::set(null, {ENV_PATH, ".clk_agent"}, "cfg", clk_agent_cfg);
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
    assign sc_if.clk = clk_if.clk[2];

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
    assign pm_if.clk = clk_if.clk[3];

    //Clock generator
    assign tb_if.GCLK_p = clk_if.clk[0];

    //Reset and sync
    lec_gpio_if gpio_if();
    assign tb_if.GRSTB_p = gpio_if.rst_b;
    assign tb_if.SYNC_p  = gpio_if.sync;
    initial uvm_config_db#(virtual lec_gpio_if)::set(null, ENV_PATH, "gpio_if", gpio_if);

    //lpGBT datapath
    for(genvar i=0 ; i<3 ; ++i) begin:LPGBT_RX_BOT
        bit [1:0] tile_datarate[3][24];
        always_comb begin
            for(int l=0 ; l<3 ; ++l) begin
                for(int t=0 ; t<24; ++t) begin
                    tile_datarate[l][t] = gpio_if.bot_tile_datarate[(l*24)+t];
                end
            end
        end
        lpgbt_rx_ti #(
            .ENV_PATH({ENV_PATH, "*"})
        )lpgbt_rx(
            .enable(gpio_if.lpgbt_rx_en),
            .rx_datarate(gpio_if.lpgbt_rx_datarate),
            .tile_datarate(tile_datarate[i]),
            .clk_i(clk_if.clk[1]),
            .dat_i(tb_if.HSDATABOT_p[i]),
            .clk_o(),
            .dat_o()
        );
    end
    for(genvar i=0 ; i<3 ; ++i) begin:LPGBT_RX_TOP
        bit [1:0] tile_datarate[3][24];
        always_comb begin
            for(int l=0 ; l<3 ; ++l) begin
                for(int t=0 ; t<24; ++t) begin
                    tile_datarate[l][t] = gpio_if.top_tile_datarate[(l*24)+t];
                end
            end
        end
        lpgbt_rx_ti #(
            .ENV_PATH({ENV_PATH, "*"})
        )lpgbt_rx(
            .enable(gpio_if.lpgbt_rx_en),
            .rx_datarate(gpio_if.lpgbt_rx_datarate),
            .tile_datarate(tile_datarate[i]),
            .clk_i(clk_if.clk[1]),
            .dat_i(tb_if.HSDATATOP_p[i]),
            .clk_o(),
            .dat_o()
        );
    end

    ////////////////////////////////////////////////////////////////////////////
    //Tile side connections

    if(IS_ACTIVE) begin: TILE_SIDE_DRIVERS

        parameter int MAX_TILE_DELAY_PS = 50_000;
        //Differential assignments
        assign tb_if.t_sbb_scrd_n = ~tb_if.t_sbb_scrd_p;
        assign tb_if.t_sbb_pmrd_n = ~tb_if.t_sbb_pmrd_p;
        assign tb_if.t_sbb_tx_data_n = ~tb_if.t_sbb_tx_data_p;
        assign tb_if.b_sbb_scrd_n = ~tb_if.b_sbb_scrd_p;
        assign tb_if.b_sbb_pmrd_n = ~tb_if.b_sbb_pmrd_p;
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
            always @(tb_if.GCLK_p) clk <= #(phase_delay_ps*1ps) tb_if.GCLK_p;
            always @(posedge clk) tb_if.t_sbb_tx_data_p[i] <= $urandom_range(1,0);
        end

        for(genvar i=0 ; i<72 ; ++i) begin:SERIAL_BOT
            bit clk;
            int phase_delay_ps;
            initial phase_delay_ps = $urandom_range(MAX_TILE_DELAY_PS, 0);
            always @(tb_if.GCLK_p) clk <= #(phase_delay_ps*1ps) tb_if.GCLK_p;
            always @(posedge clk) tb_if.b_sbb_tx_data_p[i] <= $urandom_range(1,0);
        end
    end
endmodule
`endif
