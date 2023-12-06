`ifndef _LEC_TB_HDL__SV
`define _LEC_TB_HDL__SV
module lec_tb_hdl(
    lec_tb_if tb_if
);
    initial begin
        force dut.gen_hsch[0].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.gen_hsch[0].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.gen_hsch[1].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.gen_hsch[1].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.gen_hsch[2].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.gen_hsch[2].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.gen_hsch[3].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.gen_hsch[3].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.gen_hsch[4].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.gen_hsch[4].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
        force dut.gen_hsch[5].hsch.gwt_psi_wrapper.gwt_psi.clk_fb_pll_w = dut.gen_hsch[5].hsch.gwt_psi_wrapper.gwt_psi.clk_ref_i;
    end

    lec_core dut (
        .HSDATATOP_p_o      (tb_if.HSDATATOP_p      ),
        .HSDATATOP_n_o      (tb_if.HSDATATOP_n      ),
        .PMWR_p_i           (tb_if.PMWR_p           ),
        .PMWR_n_i           (tb_if.PMWR_n           ),
        .PMRD_p_o           (tb_if.PMRD_p           ),
        .PMRD_n_o           (tb_if.PMRD_n           ),
        .GCLK_p_i           (tb_if.GCLK_p           ),
        .GCLK_n_i           (tb_if.GCLK_n           ),
        .GRSTB_p_i          (tb_if.GRSTB_p          ),
        .GRSTB_n_i          (tb_if.GRSTB_n          ),
        .SYNC_p_i           (tb_if.SYNC_p           ),
        .SYNC_n_i           (tb_if.SYNC_n           ),
        .SCWR_p_i           (tb_if.SCWR_p           ),
        .SCWR_n_i           (tb_if.SCWR_n           ),
        .SCRD_p_o           (tb_if.SCRD_p           ),
        .SCRD_n_o           (tb_if.SCRD_n           ),
        .HSDATABOT_p_o      (tb_if.HSDATABOT_p      ),
        .HSDATABOT_n_o      (tb_if.HSDATABOT_n      ),
        .t_sbb_addr_p_o     (tb_if.t_sbb_addr_p     ),
        .t_sbb_addr_n_o     (tb_if.t_sbb_addr_n     ),
        .t_sbb_clk_p_o      (tb_if.t_sbb_clk_p      ),
        .t_sbb_clk_n_o      (tb_if.t_sbb_clk_n      ),
        .t_sbb_rst_bar_p_o  (tb_if.t_sbb_rst_bar_p  ),
        .t_sbb_rst_bar_n_o  (tb_if.t_sbb_rst_bar_n  ),
        .t_sbb_sync_p_o     (tb_if.t_sbb_sync_p     ),
        .t_sbb_sync_n_o     (tb_if.t_sbb_sync_n     ),
        .t_sbb_scclk_p_o    (tb_if.t_sbb_scclk_p    ),
        .t_sbb_scclk_n_o    (tb_if.t_sbb_scclk_n    ),
        .t_sbb_scwr_p_o     (tb_if.t_sbb_scwr_p     ),
        .t_sbb_scwr_n_o     (tb_if.t_sbb_scwr_n     ),
        .t_sbb_scrd_p_i     (tb_if.t_sbb_scrd_p     ),
        .t_sbb_scrd_n_i     (tb_if.t_sbb_scrd_n     ),
        .t_sbb_tx_data_p_i  (tb_if.t_sbb_tx_data_p  ),
        .t_sbb_tx_data_n_i  (tb_if.t_sbb_tx_data_n  ),
        .t_sbb_pmclk_p_o    (tb_if.t_sbb_pmclk_p    ),
        .t_sbb_pmclk_n_o    (tb_if.t_sbb_pmclk_n    ),
        .t_sbb_pmrstb_p_o   (tb_if.t_sbb_pmrstb_p   ),
        .t_sbb_pmrstb_n_o   (tb_if.t_sbb_pmrstb_n   ),
        .t_sbb_pmwr_p_o     (tb_if.t_sbb_pmwr_p     ),
        .t_sbb_pmwr_n_o     (tb_if.t_sbb_pmwr_n     ),
        .t_sbb_pmrd_p_i     (tb_if.t_sbb_pmrd_p     ),
        .t_sbb_pmrd_n_i     (tb_if.t_sbb_pmrd_n     ),
        .b_sbb_addr_p_o     (tb_if.b_sbb_addr_p     ),
        .b_sbb_addr_n_o     (tb_if.b_sbb_addr_n     ),
        .b_sbb_clk_p_o      (tb_if.b_sbb_clk_p      ),
        .b_sbb_clk_n_o      (tb_if.b_sbb_clk_n      ),
        .b_sbb_rst_bar_p_o  (tb_if.b_sbb_rst_bar_p  ),
        .b_sbb_rst_bar_n_o  (tb_if.b_sbb_rst_bar_n  ),
        .b_sbb_sync_p_o     (tb_if.b_sbb_sync_p     ),
        .b_sbb_sync_n_o     (tb_if.b_sbb_sync_n     ),
        .b_sbb_scclk_p_o    (tb_if.b_sbb_scclk_p    ),
        .b_sbb_scclk_n_o    (tb_if.b_sbb_scclk_n    ),
        .b_sbb_scwr_p_o     (tb_if.b_sbb_scwr_p     ),
        .b_sbb_scwr_n_o     (tb_if.b_sbb_scwr_n     ),
        .b_sbb_scrd_p_i     (tb_if.b_sbb_scrd_p     ),
        .b_sbb_scrd_n_i     (tb_if.b_sbb_scrd_n     ),
        .b_sbb_tx_data_p_i  (tb_if.b_sbb_tx_data_p  ),
        .b_sbb_tx_data_n_i  (tb_if.b_sbb_tx_data_n  ),
        .b_sbb_pmclk_p_o    (tb_if.b_sbb_pmclk_p    ),
        .b_sbb_pmclk_n_o    (tb_if.b_sbb_pmclk_n    ),
        .b_sbb_pmrstb_p_o   (tb_if.b_sbb_pmrstb_p   ),
        .b_sbb_pmrstb_n_o   (tb_if.b_sbb_pmrstb_n   ),
        .b_sbb_pmwr_p_o     (tb_if.b_sbb_pmwr_p     ),
        .b_sbb_pmwr_n_o     (tb_if.b_sbb_pmwr_n     ),
        .b_sbb_pmrd_p_i     (tb_if.b_sbb_pmrd_p     ),
        .b_sbb_pmrd_n_i     (tb_if.b_sbb_pmrd_n     )
    );

endmodule
`endif
