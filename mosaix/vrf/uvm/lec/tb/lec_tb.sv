`ifndef _LEC_TB__SV
`define _LEC_TB__SV
module lec_tb;

    import uvm_pkg::*;
    import lec_env_pkg::*;
    `include "uvm_macros.svh"

    //Interfaces
    clk_gen_if      clk_if();
    lec_gpio_if     gpio_if(); //reset, sync
    slow_control_if sc_if();
    slow_control_if pm_if();
    lec_uplink_if   uplink_if();

    assign sc_if.clk = clk_if.clk[LEC_CLK_SC];
    assign pm_if.clk = clk_if.clk[LEC_CLK_PM];

    initial begin
        uvm_config_db#(virtual lec_gpio_if)::set(null, "uvm_test_top.env", "gpio_if", gpio_if);
        uvm_config_db#(virtual clk_gen_if)::set(null, "uvm_test_top.env.clk_agent", "vif", clk_if);
        run_test();
    end

    parameter int MAX_TILE_DELAY_PS = 50_000;
    logic [143:0] tile_data;
    //Serial drivers from Tile
    for(genvar i=0 ; i<144 ; ++i) begin:g_tile_driver
        bit clk;
        int phase_delay_ps;
        initial phase_delay_ps = $urandom_range(MAX_TILE_DELAY_PS, 0);
        always @(clk_if.clk[LEC_CLK_160M]) clk <= #(phase_delay_ps*1ps) clk_if.clk[LEC_CLK_160M];
        //always @(posedge clk) tile_data[i] <= $urandom_range(1,0);
        always @(posedge clk) tile_data[i] <= ((i!=0)&&(gpio_if.uplink_bfm_enable==gpio_if.uplink_bfm_ready)&&(gpio_if.uplink_bfm_enable!=8'b0)) ? 1'b0 : $urandom_range(1,0);
    end

    lec_ti ti (
        .sc_if      (sc_if),
        .pm_if      (pm_if),
        .uplink_if  (uplink_if)
    );

    initial begin
        force dut.lec_inst.lec_core_inst.gen_hsch[0].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_inst.lec_core_inst.gen_hsch[0].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_inst.lec_core_inst.gen_hsch[1].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_inst.lec_core_inst.gen_hsch[1].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_inst.lec_core_inst.gen_hsch[2].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_inst.lec_core_inst.gen_hsch[2].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_inst.lec_core_inst.gen_hsch[3].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_inst.lec_core_inst.gen_hsch[3].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_inst.lec_core_inst.gen_hsch[4].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_inst.lec_core_inst.gen_hsch[4].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_inst.lec_core_inst.gen_hsch[5].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_inst.lec_core_inst.gen_hsch[5].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
    end

    lec dut (
        .HSDATATOP_p_o                  ( uplink_if.dat_i[7:4]),
        .HSDATATOP_n_o                  (),
        .PMWR_p_i                       ( pm_if.wr),
        .PMWR_n_i                       (~pm_if.wr),
        .PMRD_p_o                       ( pm_if.rd),
        .PMRD_n_o                       (),
        .GCLK_p_i                       ( clk_if.clk[LEC_CLK_GCLK]),
        .GCLK_n_i                       (~clk_if.clk[LEC_CLK_GCLK]),
        .GRSTB_p_i                      ( gpio_if.rst_b),
        .GRSTB_n_i                      (~gpio_if.rst_b),
        .SYNC_p_i                       ( gpio_if.sync),
        .SYNC_n_i                       (~gpio_if.sync),
        .SCWR_p_i                       ( sc_if.wr),
        .SCWR_n_i                       (~sc_if.wr),
        .SCRD_p_o                       ( sc_if.rd),
        .SCRD_n_o                       (),
        .HSDATABOT_p_o                  ( uplink_if.dat_i[3:0]),
        .HSDATABOT_n_o                  (),
        .t_sbb_addr_p_o                 (),
        .t_sbb_addr_n_o                 (),
        .t_sbb_clk_p_o                  (),
        .t_sbb_clk_n_o                  (),
        .t_sbb_rst_bar_p_o              (),
        .t_sbb_rst_bar_n_o              (),
        .t_sbb_sync_p_o                 (),
        .t_sbb_sync_n_o                 (),
        .t_sbb_scwr_p_o                 (),
        .t_sbb_scwr_n_o                 (),
        .t_sbb_scrd_p_i                 (1'b0),
        .t_sbb_scrd_n_i                 (1'b1),
        .t_sbb_tx_data_p_i              ( tile_data[143:72]),
        .t_sbb_tx_data_n_i              (~tile_data[143:72]),
        .t_pm_sc_rst_o                  (),
        .t_pm_sc_clk_o                  (),
        .t_pm_sc_ctr_o                  (),
        .t_pm_sc_data_from_lec_side_o   (),
        .t_pm_sc_data_from_rec_side_i   (1'b0),
        .t_ubias_mon_volt_mon_io        (),
        .t_ubias_mon_curr_mon_io        (),
        .b_sbb_addr_p_o                 (),
        .b_sbb_addr_n_o                 (),
        .b_sbb_clk_p_o                  (),
        .b_sbb_clk_n_o                  (),
        .b_sbb_rst_bar_p_o              (),
        .b_sbb_rst_bar_n_o              (),
        .b_sbb_sync_p_o                 (),
        .b_sbb_sync_n_o                 (),
        .b_sbb_scwr_p_o                 (),
        .b_sbb_scwr_n_o                 (),
        .b_sbb_scrd_p_i                 (1'b0),
        .b_sbb_scrd_n_i                 (1'b1),
        .b_sbb_tx_data_p_i              ( tile_data[71:0]),
        .b_sbb_tx_data_n_i              (~tile_data[71:0]),
        .b_pm_sc_rst_o                  (),
        .b_pm_sc_clk_o                  (),
        .b_pm_sc_ctr_o                  (),
        .b_pm_sc_data_from_lec_side_o   (),
        .b_pm_sc_data_from_rec_side_i   (1'b0),
        .b_ubias_mon_volt_mon_io        (),
        .b_ubias_mon_curr_mon_io        ()
    );

endmodule
`endif
