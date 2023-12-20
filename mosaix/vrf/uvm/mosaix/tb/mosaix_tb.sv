`ifndef _MOSAIX_TB__SV
`define _MOSAIX_TB__SV
module mosaix_tb;

    import uvm_pkg::*;
    import mosaix_env_pkg::*;
    `include "uvm_macros.svh"

    //Interfaces
    clk_gen_if      clk_if();
    slow_control_if sc_if();
    slow_control_if pm_if();
    lec_uplink_if   uplink_if();

    assign sc_if.clk = clk_if.clk[MOSAIX_CLK_SC];
    assign pm_if.clk = clk_if.clk[MOSAIX_CLK_PM];

    initial begin
        uvm_config_db#(virtual mosaix_gpio_if)::set(null, "uvm_test_top.env", "gpio_if", gpio_if);
        uvm_config_db#(virtual clk_gen_if)::set(null, "uvm_test_top.env.clk_agent", "vif", clk_if);
        run_test();
    end

    lec_ti ti (
        .sc_if      (sc_if),
        .pm_if      (pm_if),
        .uplink_if  (uplink_if)
    );

    initial begin
        force dut.lec_core_inst.gen_hsch[0].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_core_inst.gen_hsch[0].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_core_inst.gen_hsch[1].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_core_inst.gen_hsch[1].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_core_inst.gen_hsch[2].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_core_inst.gen_hsch[2].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_core_inst.gen_hsch[3].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_core_inst.gen_hsch[3].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_core_inst.gen_hsch[4].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_core_inst.gen_hsch[4].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_core_inst.gen_hsch[5].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_core_inst.gen_hsch[5].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
    end

    mosaix dut (
        .HSDATATOP_p_o                  ( uplink_if.dat_i[7:4]),
        .HSDATATOP_n_o                  (),
        .PMWR_p_i                       ( pm_if.wr),
        .PMWR_n_i                       (~pm_if.wr),
        .PMRD_p_o                       ( pm_if.rd),
        .PMRD_n_o                       (),
        .GCLK_p_i                       ( clk_if.clk[MOSAIX_CLK_GCLK]),
        .GCLK_n_i                       (~clk_if.clk[MOSAIX_CLK_GCLK]),
        .GRSTB_p_i                      ( gpio_if.rst_b),
        .GRSTB_n_i                      (~gpio_if.rst_b),
        .SYNC_p_i                       ( gpio_if.sync),
        .SYNC_n_i                       (~gpio_if.sync),
        .SCWR_p_i                       ( sc_if.wr),
        .SCWR_n_i                       (~sc_if.wr),
        .SCRD_p_o                       ( sc_if.rd),
        .SCRD_n_o                       (),
        .HSDATABOT_p_o                  ( uplink_if.dat_i[3:0]),
        .HSDATABOT_n_o                  ()
    );

endmodule
`endif
