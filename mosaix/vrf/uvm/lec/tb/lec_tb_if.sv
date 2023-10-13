`ifndef _LEC_TB_IF__SV
`define _LEC_TB_IF__SV
interface lec_tb_if;

    logic [ 2:0] HSDATATOP_p;
    logic [ 2:0] HSDATATOP_n;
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
    logic [ 2:0] HSDATABOT_p;
    logic [ 2:0] HSDATABOT_n;

    // top mosaix connections
    logic [ 4:0] t_sbb_addr_p;     // static address; all tie-lows
    logic [ 4:0] t_sbb_addr_n;     // static address; all tie-lows
    logic        t_sbb_clk_p;      // 160 MHz clock; differential
    logic        t_sbb_clk_n;      // 160 MHz clock; differential
    logic        t_sbb_rst_bar_p;  // quasi-static; reset bar
    logic        t_sbb_rst_bar_n;  // quasi-static; reset bar
    logic        t_sbb_sync_p;     // very slow clock (>1us); async
    logic        t_sbb_sync_n;     // very slow clock (>1us); async
    logic        t_sbb_scclk_p;    // slow control clock; 2.5 MHz
    logic        t_sbb_scclk_n;    // slow control clock; 2.5 MHz
    logic        t_sbb_scwr_p;     // slow control write; 2.5 Mbps
    logic        t_sbb_scwr_n;     // slow control write; 2.5 Mbps
    logic        t_sbb_scrd_p;     // slow control write
    logic        t_sbb_scrd_n;     // slow control write
    logic [71:0] t_sbb_tx_data_p;  // 72 160Mbps link
    logic [71:0] t_sbb_tx_data_n;  // 72 160Mbps link
    logic        t_sbb_pmclk_p;    // 2.5 MHz clock
    logic        t_sbb_pmclk_n;    // 2.5 MHz clock
    logic        t_sbb_pmrstb_p;   // quasi-static; reset bar
    logic        t_sbb_pmrstb_n;   // quasi-static; reset bar
    logic        t_sbb_pmwr_p;     // slow control write; 2.5 Mbps
    logic        t_sbb_pmwr_n;     // slow control write; 2.5 Mbps
    logic        t_sbb_pmrd_p;     // slow control read; 2.5 Mbps
    logic        t_sbb_pmrd_n;     // slow control read; 2.5 Mbps

    // bottom mosaix connections
    logic [ 4:0] b_sbb_addr_p;     // static address; all tie-lows
    logic [ 4:0] b_sbb_addr_n;     // static address; all tie-lows
    logic        b_sbb_clk_p;      // 160 MHz clock; differential
    logic        b_sbb_clk_n;      // 160 MHz clock; differential
    logic        b_sbb_rst_bar_p;  // quasi-static; reset bar
    logic        b_sbb_rst_bar_n;  // quasi-static; reset bar
    logic        b_sbb_sync_p;     // very slow clock (>1us); async
    logic        b_sbb_sync_n;     // very slow clock (>1us); async
    logic        b_sbb_scclk_p;    // slow control clock; 2.5 MHz
    logic        b_sbb_scclk_n;    // slow control clock; 2.5 MHz
    logic        b_sbb_scwr_p;     // slow control write; 2.5 Mbps
    logic        b_sbb_scwr_n;     // slow control write; 2.5 Mbps
    logic        b_sbb_scrd_p;     // slow control write
    logic        b_sbb_scrd_n;     // slow control write
    logic [71:0] b_sbb_tx_data_p;  // 72 160Mbps link
    logic [71:0] b_sbb_tx_data_n;  // 72 160Mbps link
    logic        b_sbb_pmclk_p;    // 2.5 MHz clock
    logic        b_sbb_pmclk_n;    // 2.5 MHz clock
    logic        b_sbb_pmrstb_p;   // quasi-static; reset bar
    logic        b_sbb_pmrstb_n;   // quasi-static; reset bar
    logic        b_sbb_pmwr_p;     // slow control write; 2.5 Mbps
    logic        b_sbb_pmwr_n;     // slow control write; 2.5 Mbps
    logic        b_sbb_pmrd_p;     // slow control read; 2.5 Mbps
    logic        b_sbb_pmrd_n;     // slow control read; 2.5 Mbps

endinterface
`endif
