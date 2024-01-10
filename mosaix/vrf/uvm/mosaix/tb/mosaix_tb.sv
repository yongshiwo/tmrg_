`ifndef _MOSAIX_TB__SV
`define _MOSAIX_TB__SV
module mosaix_tb;

    //Interfaces
    clk_gen_if          clk_if();
    pin_uvc_interface   rst_if();
    pin_uvc_interface   sync_if();
    slow_control_if     sc_if();
    slow_control_if     pm_if();
    lec_uplink_if       uplink_if();
    tile_data_gen_if    tile_if();

    initial begin
        uvm_pkg::run_test();
    end

    lec_ti #(
        .ENV_PATH   ("uvm_test_top.env.lec_env")
    ) ti (
        .sc_if      (sc_if),
        .pm_if      (pm_if),
        .uplink_if  (uplink_if),
        .rst_if     (rst_if),
        .sync_if    (sync_if),
        .clk_if     (clk_if),
        .tile_if    (tile_if)
    );

    for(genvar t=0 ; t<144 ; ++t) begin : g_tile
        localparam string ENV_PATH = $sformatf("uvm_test_top.env.tile_env[%0d]", t);
        tile_ti #(
            .ENV_PATH   (ENV_PATH),
            .IS_ACTIVE  (1'b0)
        ) ti (
            .clk_if     (clk_if),
            .rst_if     (rst_if),
            .sync_if    (sync_if),
            .sc_if      (sc_if)
        );
    end

    initial begin
        force dut.lec_inst.lec_core_inst.gen_hsch[0].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_inst.lec_core_inst.gen_hsch[0].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_inst.lec_core_inst.gen_hsch[1].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_inst.lec_core_inst.gen_hsch[1].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_inst.lec_core_inst.gen_hsch[2].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_inst.lec_core_inst.gen_hsch[2].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_inst.lec_core_inst.gen_hsch[3].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_inst.lec_core_inst.gen_hsch[3].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_inst.lec_core_inst.gen_hsch[4].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_inst.lec_core_inst.gen_hsch[4].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.lec_inst.lec_core_inst.gen_hsch[5].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.lec_inst.lec_core_inst.gen_hsch[5].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
    end

    mosaix dut (
        .HSDATATOP_p_o                  ( uplink_if.dat_i[7:4]),
        .HSDATATOP_n_o                  (),
        .PMWR_p_i                       ( pm_if.wr),
        .PMWR_n_i                       (~pm_if.wr),
        .PMRD_p_o                       ( pm_if.rd),
        .PMRD_n_o                       (),
        .GCLK_p_i                       ( clk_if.clk[CLK_GCLK]),
        .GCLK_n_i                       (~clk_if.clk[CLK_GCLK]),
        .GRSTB_p_i                      ( rst_if.pin),
        .GRSTB_n_i                      (~rst_if.pin),
        .SYNC_p_i                       ( sync_if.pin),
        .SYNC_n_i                       (~sync_if.pin),
        .SCWR_p_i                       ( sc_if.wr),
        .SCWR_n_i                       (~sc_if.wr),
        .SCRD_p_o                       ( sc_if.rd),
        .SCRD_n_o                       (),
        .HSDATABOT_p_o                  ( uplink_if.dat_i[3:0]),
        .HSDATABOT_n_o                  ()
    );

endmodule
`endif
