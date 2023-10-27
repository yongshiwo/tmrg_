module slow_control_ti #(
    parameter string PATH                       = "*",
    parameter bit    IS_ACTIVE                  = 1'b1,
    parameter bit    MANCHESTER_CODING_ENABLE   = 1'b1,
    parameter bit    HAS_FUNCTIONAL_COVERAGE    = 1'b1,
    parameter bit    HAS_SCOREBOARD             = 1'b1,
    parameter int    REG_ADDR_WIDTH             = 7,
    parameter int    REG_DATA_WIDTH             = 16
)(
    slow_control_if sc_if
);

    import uvm_pkg::*;
    import slow_control_pkg::*;


    if(MANCHESTER_CODING_ENABLE&IS_ACTIVE) begin:MANCHESTER_ENCODED_DRIVER
        //Driver
        logic drv_wr_nrz, drv_wr_man;
        logic drv_rd_nrz, drv_rd_man;
        logic drv_clk_wr;
        logic drv_clk_rd;

        assign sc_if.wr = drv_wr_man;
        assign drv_rd_man = sc_if.rd;

        slow_control_man_enc drv_wr_man_enc(
            .clk_i(drv_clk_wr),
            .dat_i(drv_wr_nrz),
            .dat_o(drv_wr_man)
        );

        slow_control_man_dec drv_rd_man_dec(
            .dat_i(drv_rd_man),
            .dat_o(drv_rd_nrz),
            .clk_o(drv_clk_rd)
        );

        slow_control_driver_bfm drv_bfm (
            .clk_wr (drv_clk_wr),
            .clk_rd (drv_clk_rd),
            .wr     (drv_wr_nrz),
            .rd     (drv_rd_nrz)
        );

        initial uvm_config_db #(virtual slow_control_driver_bfm)::set(null, {PATH,"*"}, "drv_bfm", drv_bfm);
    end

    if(MANCHESTER_CODING_ENABLE) begin:MANCHESTER_ENCODED_MONITOR
        //Monitor
        logic mon_wr_nrz, mon_wr_man;
        logic mon_rd_nrz, mon_rd_man;
        logic mon_clk_wr;
        logic mon_clk_rd;

        assign mon_wr_man = sc_if.wr;
        assign mon_rd_man = sc_if.rd;

        slow_control_man_dec mon_wr_man_dec(
            .dat_i(mon_wr_man),
            .dat_o(mon_wr_nrz),
            .clk_o(mon_clk_wr)
        );

        slow_control_man_dec mon_rd_man_dec(
            .dat_i(mon_rd_man),
            .dat_o(mon_rd_nrz),
            .clk_o(mon_clk_rd)
        );

        slow_control_monitor_bfm mon_bfm (
            .clk_wr (mon_clk_wr),
            .clk_rd (mon_clk_rd),
            .wr     (mon_wr_nrz),
            .rd     (mon_rd_nrz)
        );

        initial uvm_config_db #(virtual slow_control_monitor_bfm)::set(null, {PATH,"*"}, "mon_bfm", mon_bfm);
    end

    if((!MANCHESTER_CODING_ENABLE)&IS_ACTIVE) begin:NRZ_ENCODED_DRIVER
        //Driver
        //TODO: if clock is removed then generate implement a simple CDR
        slow_control_driver_bfm drv_bfm (
            .clk_wr (sc_if.clk),
            .clk_rd (sc_if.clk),
            .wr     (sc_if.wr),
            .rd     (sc_if.rd)
        );

        initial uvm_config_db #(virtual slow_control_driver_bfm)::set(null, {PATH,"*"}, "drv_bfm", drv_bfm);
    end

    if(!MANCHESTER_CODING_ENABLE) begin:NRZ_ENCODED_MONITOR
        //Monitor
        slow_control_monitor_bfm mon_bfm (
            .clk_wr (sc_if.clk),
            .clk_rd (sc_if.clk),
            .wr     (sc_if.wr),
            .rd     (sc_if.rd)
        );

        initial uvm_config_db #(virtual slow_control_monitor_bfm)::set(null, {PATH,"*"}, "mon_bfm", mon_bfm);
    end

    //Config
    initial begin
        slow_control_agent_cfg cfg;
        cfg = slow_control_agent_cfg::type_id::create("cfg");
        cfg.active = IS_ACTIVE ? UVM_ACTIVE : UVM_PASSIVE;
        cfg.has_functional_coverage = HAS_FUNCTIONAL_COVERAGE;
        cfg.has_scoreboard = HAS_SCOREBOARD;
        cfg.reg_addr_width = REG_ADDR_WIDTH;
        cfg.reg_data_width = REG_DATA_WIDTH;
        cfg.clk_freq_mhz = 2.5;
        cfg.clk_jitter_ps = 200;
        uvm_config_db #(slow_control_agent_cfg)::set(null, {PATH,"*"}, "cfg", cfg);
    end


endmodule
