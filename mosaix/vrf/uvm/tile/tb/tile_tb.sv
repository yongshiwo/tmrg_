`ifndef _TILE_TB__SV
`define _TILE_TB__SV
module tile_tb;
    import mosaix_shared_pkg::*;

    //Interfaces
    clk_gen_if          clk_if();
    pin_uvc_interface   rst_if();
    pin_uvc_interface   sync_if();
    slow_control_if     sc_if();
    //TODO: Add readout interface

    assign sc_if.clk = clk_if.clk[CLK_SC];

    initial begin
        uvm_pkg::run_test();
    end

    tile_ti #(
        .ENV_PATH   ("uvm_test_top.env"),
        .IS_ACTIVE  (1'b1)
    ) ti (
        .clk_if     (clk_if),
        .rst_if     (rst_if),
        .sync_if    (sync_if),
        .sc_if      (sc_if)
    );

    sensor_tile dut (
        .sbb_addr_p_i       (),
        .sbb_addr_n_i       (),
        .sbb_clk_p_i        ( clk_if.clk[CLK_160M]),
        .sbb_clk_n_i        (~clk_if.clk[CLK_160M]),
        .sbb_rst_bar_p_i    ( rst_if.pin),
        .sbb_rst_bar_n_i    (~rst_if.pin),
        .sbb_sync_p_i       ( sync_if.pin),
        .sbb_sync_n_i       (~sync_if.pin),
        .sbb_scwr_p_i       ( sc_if.wr),
        .sbb_scwr_n_i       (~sc_if.wr),
        .sbb_scrd_p_o       ( sc_if.rd),
        .sbb_scrd_n_o       (),
        .sbb_tx_data_p_o    (),
        .sbb_tx_data_n_o    (),

        //These interfaces are not tested at sensor tile level and therefore not connected
        .pm_en_switch_i(),
        .ubias_mon_tile_sel_i(),
        .ubias_mon_curr_sel_i(),
        .ubias_mon_volt_sel_i(),
        .ubias_mon_volt_mon_io(),
        .ubias_mon_curr_mon_io()
    );

endmodule
`endif
