`ifndef _LEC_TB_IF__SV
`define _LEC_TB_IF__SV
interface lec_tb_if;

    logic [ 3:0] HSDATATOP_p;
    logic [ 3:0] HSDATATOP_n;
    logic        PMWR_p;
    logic        PMWR_n;
    logic        PMRD_p;
    logic        PMRD_n;
    logic        GCLK_p;
    logic        GCLK_n;
    logic        GRSTB_p;
    logic        GRSTB_n;
    logic        SYNC_p;
    logic        SYNC_n;
    logic        SCWR_p;
    logic        SCWR_n;
    logic        SCRD_p;
    logic        SCRD_n;
    logic [ 3:0] HSDATABOT_p;
    logic [ 3:0] HSDATABOT_n;

    // top mosaix connections
    logic [ 4:0] t_sbb_addr_p;                // static address; all tie-lows
    logic [ 4:0] t_sbb_addr_n;                // static address; all tie-lows
    logic        t_sbb_clk_p;                 // 160 MHz clock; differential
    logic        t_sbb_clk_n;                 // 160 MHz clock; differential
    logic        t_sbb_rst_bar_p;             // quasi-static; reset bar
    logic        t_sbb_rst_bar_n;             // quasi-static; reset bar
    logic        t_sbb_sync_p;                // very slow clock (>1us); async
    logic        t_sbb_sync_n;                // very slow clock (>1us); async
    logic        t_sbb_scwr_p;                // slow control write; 2.5 Mbps
    logic        t_sbb_scwr_n;                // slow control write; 2.5 Mbps
    logic        t_sbb_scrd_p;                // slow control write
    logic        t_sbb_scrd_n;                // slow control write
    logic [71:0] t_sbb_tx_data_p;             // 72 160Mbps link
    logic [71:0] t_sbb_tx_data_n;             // 72 160Mbps link
    logic        t_pm_sc_rst;                 // power management slow control
    logic        t_pm_sc_clk;                 // power management slow control
    logic [ 1:0] t_pm_sc_ctr;                 // power management slow control
    logic        t_pm_sc_data_from_lec_side;  // power management slow control
    logic        t_pm_sc_data_from_rec_side;  // power management slow control

    // bottom mosaix connections
    logic [ 4:0] b_sbb_addr_p;                // static address; all tie-lows
    logic [ 4:0] b_sbb_addr_n;                // static address; all tie-lows
    logic        b_sbb_clk_p;                 // 160 MHz clock; differential
    logic        b_sbb_clk_n;                 // 160 MHz clock; differential
    logic        b_sbb_rst_bar_p;             // quasi-static; reset bar
    logic        b_sbb_rst_bar_n;             // quasi-static; reset bar
    logic        b_sbb_sync_p;                // very slow clock (>1us); async
    logic        b_sbb_sync_n;                // very slow clock (>1us); async
    logic        b_sbb_scwr_p;                // slow control write; 2.5 Mbps
    logic        b_sbb_scwr_n;                // slow control write; 2.5 Mbps
    logic        b_sbb_scrd_p;                // slow control write
    logic        b_sbb_scrd_n;                // slow control write
    logic [71:0] b_sbb_tx_data_p;             // 72 160Mbps link
    logic [71:0] b_sbb_tx_data_n;             // 72 160Mbps link
    logic        b_pm_sc_rst;                 // power management slow control
    logic        b_pm_sc_clk;                 // power management slow control
    logic [ 1:0] b_pm_sc_ctr;                 // power management slow control
    logic        b_pm_sc_data_from_lec_side;  // power management slow control
    logic        b_pm_sc_data_from_rec_side;  // power management slow control

endinterface
`endif
