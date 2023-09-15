module slow_control_ti #(
    parameter string PATH                       = "*",
    parameter bit    IS_ACTIVE                  = 1'b1,
    parameter bit    MANCHESTER_CODING_ENABLE   = 1'b1
)(
    slow_control_if sc_if
);

    import uvm_pkg::uvm_config_db;

    if(IS_ACTIVE) begin: GEN_DRV

        logic wr, wr_enc;
        logic rd, rd_dec;

        if(MANCHESTER_CODING_ENABLE) begin: GEN_MAN_ENC
            slow_control_man_enc wr_encoder(
                .clk_i(sc_if.clk),
                .dat_i(wr),
                .dat_o(wr_enc)
            );
            slow_control_man_dec rd_decoder(
                .clk_i(sc_if.clk),
                .dat_i(sc_if.rd),
                .dat_o(rd_dec)
            );
        end
        slow_control_driver_bfm driver_bfm (
            .clk(sc_if.clk),
            .wr (wr),
            .rd (rd)
        );
        assign sc_if.wr = MANCHESTER_CODING_ENABLE ? wr_enc : wr;
        assign rd       = MANCHESTER_CODING_ENABLE ? rd_dec : sc_if.rd;

        initial uvm_config_db #(virtual slow_control_driver_bfm)::set(null, PATH, "driver_bfm", driver_bfm);
    end

    if(1) begin: GEN_MON

        logic wr, wr_dec;
        logic rd, rd_dec;

        if(MANCHESTER_CODING_ENABLE) begin: GEN_MAN_ENC
            slow_control_man_dec wr_decoder(
                .clk_i(sc_if.clk),
                .dat_i(sc_if.wr),
                .dat_o(wr_dec)
            );
            slow_control_man_dec rd_decoder(
                .clk_i(sc_if.clk),
                .dat_i(sc_if.rd),
                .dat_o(rd_dec)
            );
        end
        slow_control_monitor_bfm monitor_bfm (
            .clk(sc_if.clk),
            .wr (wr),
            .rd (rd)
        );
        assign wr = MANCHESTER_CODING_ENABLE ? wr_dec : sc_if.wr;
        assign rd = MANCHESTER_CODING_ENABLE ? rd_dec : sc_if.rd;

        initial uvm_config_db #(virtual slow_control_monitor_bfm)::set(null, PATH, "monitor_bfm", monitor_bfm);
    end

endmodule
