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


    //Driver
    logic drv_wr, drv_wr_enc;
    logic drv_rd, drv_rd_dec;

    slow_control_man_enc drv_wr_encoder(
        .clk_i(sc_if.clk),
        .dat_i(drv_wr),
        .dat_o(drv_wr_enc)
    );
    slow_control_man_dec drv_rd_decoder(
        .clk_i(sc_if.clk),
        .dat_i(sc_if.rd),
        .dat_o(drv_rd_dec)
    );

    slow_control_driver_bfm drv_bfm (
        .clk(sc_if.clk),
        .wr (drv_wr),
        .rd (drv_rd)
    );
    assign sc_if.wr = MANCHESTER_CODING_ENABLE ? drv_wr_enc : drv_wr;
    assign drv_rd   = MANCHESTER_CODING_ENABLE ? drv_rd_dec : sc_if.rd;

    //Monitor
    logic mon_wr, mon_wr_dec;
    logic mon_rd, mon_rd_dec;

    slow_control_man_dec mon_wr_decoder(
        .clk_i(sc_if.clk),
        .dat_i(sc_if.wr),
        .dat_o(mon_wr_dec)
    );
    slow_control_man_dec mon_rd_decoder(
        .clk_i(sc_if.clk),
        .dat_i(sc_if.rd),
        .dat_o(mon_rd_dec)
    );

    slow_control_monitor_bfm mon_bfm (
        .clk(sc_if.clk),
        .wr (mon_wr),
        .rd (mon_rd)
    );
    assign mon_wr = MANCHESTER_CODING_ENABLE ? mon_wr_dec : sc_if.wr;
    assign mon_rd = MANCHESTER_CODING_ENABLE ? mon_rd_dec : sc_if.rd;

    //Config
    initial begin
        slow_control_agent_cfg cfg;
        cfg = slow_control_agent_cfg::type_id::create("cfg");
        cfg.drv_bfm = drv_bfm;
        cfg.mon_bfm = mon_bfm;
        cfg.active = IS_ACTIVE ? UVM_ACTIVE : UVM_PASSIVE;
        cfg.has_functional_coverage = HAS_FUNCTIONAL_COVERAGE;
        cfg.has_scoreboard = HAS_SCOREBOARD;
        cfg.reg_addr_width = REG_ADDR_WIDTH;
        cfg.reg_data_width = REG_DATA_WIDTH;
        uvm_config_db #(slow_control_agent_cfg)::set(null, {PATH,"*"}, "cfg", cfg);
    end


endmodule
