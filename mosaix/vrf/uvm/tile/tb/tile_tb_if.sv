`ifndef _TILE_TBF__SV
`define _TILE_TBF__SV
interface tile_tb_if;

    // control
    logic [4:0] sbb_addr_p;     // static addr; this is quarter rsu address
    logic [4:0] sbb_addr_n;     // static addr; this is quarter rsu address
    logic       sbb_clk_p;      // 160 MHz clock
    logic       sbb_clk_n;      // 160 MHz clock
    logic       sbb_rst_bar_p;  // quasi-static, reset bar
    logic       sbb_rst_bar_n;  // quasi-static, reset bar
    logic       sbb_sync_p;     // very slow clock (>1us); async
    logic       sbb_sync_n;     // very slow clock (>1us); async
    logic       sbb_scclk_p;    // 2.5 MHz slow control clock
    logic       sbb_scclk_n;    // 2.5 MHz slow control clock
    logic       sbb_scwr_p;     // 2.5 Mbps slow control write line
    logic       sbb_scwr_n;     // 2.5 Mbps slow control write line
    logic       sbb_scrd_p;     // 2.5 Mbps slow control read line
    logic       sbb_scrd_n;     // 2.5 Mbps slow control read line
    logic       sbb_tx_data_p;  // 160 Mbps readout line
    logic       sbb_tx_data_n;  // 160 Mbps readout line

    // power management
    logic sbb_pmclk_p;   // power mngt
    logic sbb_pmclk_n;   // power mngt
    logic sbb_pmrstb_p;  // power mngt
    logic sbb_pmrstb_n;  // power mngt
    logic sbb_pmwr_p;    // power mngt
    logic sbb_pmwr_n;    // power mngt
    logic sbb_pmrd_p;    // power mngt
    logic sbb_pmrd_n;    // power mngt

    // aux pads
    wire imon_pad;  // pad opening pin
    wire vmon_pad;  // pad opening pin
    wire vref_pad;  // pad opening pin

endinterface
`endif
