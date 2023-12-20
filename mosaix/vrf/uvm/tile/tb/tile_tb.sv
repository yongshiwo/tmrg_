`ifndef _TILE_TB__SV
`define _TILE_TB__SV
module tile_tb;
    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import tile_env_pkg::*;

    //Interfaces
    clk_gen_if          clk_if();
    pin_uvc_interface   rst_if();
    pin_uvc_interface   sync_if();
    slow_control_if     sc_if();
    //TODO: Add readout interface

    assign sc_if.clk = clk_if.clk[TILE_CLK_SC];

    initial begin
        uvm_config_db#(virtual clk_gen_if)::set(null, "uvm_test_top.env.clk_agent", "vif", clk_if);
        uvm_config_db#(virtual pin_uvc_interface)::set(null, "uvm_test_top.env.pin_env.agents[0]", "vif", rst_if);
        uvm_config_db#(virtual pin_uvc_interface)::set(null, "uvm_test_top.env.pin_env.agents[1]", "vif", sync_if);
        run_test();
    end

    tile_ti ti (
        .sc_if(sc_if)
    );

    sensor_tile dut (
        .sbb_addr_p_i       (),                             // ssb addr
        .sbb_addr_n_i       (),                             // ssb addr
        .sbb_clk_p_i        ( clk_if.clk[TILE_CLK_160M]),   // 160 MHz clock
        .sbb_clk_n_i        (~clk_if.clk[TILE_CLK_160M]),   // 160 MHz clock
        .sbb_rst_bar_p_i    ( rst_if.pin),                  // quasi-static, reset bar
        .sbb_rst_bar_n_i    (~rst_if.pin),                  // quasi-static, reset bar
        .sbb_sync_p_i       ( sync_if.pin),                 // very slow clock (>1us), async
        .sbb_sync_n_i       (~sync_if.pin),                 // very slow clock (>1us), async
        .sbb_scwr_p_i       ( sc_if.wr),                    // 2.5 Mbps slow control write line
        .sbb_scwr_n_i       (~sc_if.wr),                    // 2.5 Mbps slow control write line
        .sbb_scrd_p_o       ( sc_if.rd),                    // 2.5 Mbps slow control read line
        .sbb_scrd_n_o       (),                             // 2.5 Mbps slow control read line
        .sbb_tx_data_p_o    (),                             // 160 Mbps readout line
        .sbb_tx_data_n_o    (),                             // 160 Mbps readout line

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
