`ifndef _TILE_TB_IF__SV
`define _TILE_TB_IF__SV
interface tile_tb_if;
    logic [4:0]     t_sbb_addr_p_i;                 // static addr;     from the sbb on the left
    logic [4:0]     t_sbb_addr_n_i;                 // static addr;     from the sbb on the left
    logic [4:0]     t_sbb_addr_p_o;                 // static addr + 1; to the sbb on the right
    logic [4:0]     t_sbb_addr_n_o;                 // static addr + 1; to the sbb on the right
    logic           t_sbb_clk_p_i;                  // 160 MHz clock; from the sbb on the left
    logic           t_sbb_clk_n_i;                  // 160 MHz clock; from the sbb on the left
    logic           t_sbb_clk_p_o;                  // 160 MHz clock; to the sbb on the right
    logic           t_sbb_clk_n_o;                  // 160 MHz clock; to the sbb on the right
    logic           t_sbb_rst_bar_p_i;              // quasi-static; reset bar; from the sbb on the left
    logic           t_sbb_rst_bar_n_i;              // quasi-static; reset bar; from the sbb on the left
    logic           t_sbb_rst_bar_p_o;              // quasi-static; reset bar; to the sbb on the right
    logic           t_sbb_rst_bar_n_o;              // quasi-static; reset bar; to the sbb on the right
    logic           t_sbb_sync_p_i;                 // very slow clock (>1us); async; from the sbb on the left
    logic           t_sbb_sync_n_i;                 // very slow clock (>1us); async; from the sbb on the left
    logic           t_sbb_sync_p_o;                 // very slow clock (>1us); async; to the sbb on the right
    logic           t_sbb_sync_n_o;                 // very slow clock (>1us); async; to the sbb on the right
    logic           t_sbb_scwr_p_i;                 // slow control write; 2.5 Mbps; from the sbb on the left
    logic           t_sbb_scwr_n_i;                 // slow control write; 2.5 Mbps; from the sbb on the left
    logic           t_sbb_scwr_p_o;                 // slow control write; 2.5 Mbps; to the sbb on the right
    logic           t_sbb_scwr_n_o;                 // slow control write; 2.5 Mbps; to the sbb on the right
    logic           t_sbb_scrd_p_o;                 // slow control write; to the sbb on the left
    logic           t_sbb_scrd_n_o;                 // slow control write; to the sbb on the left
    logic           t_sbb_scrd_p_i;                 // slow control write; from the sbb on the right
    logic           t_sbb_scrd_n_i;                 // slow control write; from the sbb on the right
    logic [72-1:0]  t_sbb_tx_data_p_o;              // 72x 160Mbps link; to the sbb on the left
    logic [72-1:0]  t_sbb_tx_data_n_o;              // 72x 160Mbps link; to the sbb on the left
    logic [72-1:0]  t_sbb_tx_data_p_i;              // 72x -3 160Mbps link; from the sbb on the right
    logic [72-1:0]  t_sbb_tx_data_n_i;              // 72x -3 160Mbps link; from the sbb on the right
    logic           t_pm_sc_rst_i;                  // power management slow control
    logic           t_pm_sc_rst_o;                  // power management slow control
    logic           t_pm_sc_clk_i;                  // power management slow control
    logic           t_pm_sc_clk_o;                  // power management slow control
    logic [1:0]     t_pm_sc_ctr_i;                  // power management slow control
    logic [1:0]     t_pm_sc_ctr_o;                  // power management slow control
    logic           t_pm_sc_data_from_lec_side_i;   // power management slow control
    logic           t_pm_sc_data_from_lec_side_o;   // power management slow control
    logic           t_pm_sc_data_from_rec_side_i;   // power management slow control
    logic           t_pm_sc_data_from_rec_side_o;   // power management slow control
    logic           t_ubias_mon_volt_mon_io;        // global monitoring for ubias
    logic           t_ubias_mon_curr_mon_io;        // global monitoring for ubias

    logic [4:0]     b_sbb_addr_p_i;                 // static addr;     from the sbb on the left
    logic [4:0]     b_sbb_addr_n_i;                 // static addr;     from the sbb on the left
    logic [4:0]     b_sbb_addr_p_o;                 // static addr + 1; to the sbb on the right
    logic [4:0]     b_sbb_addr_n_o;                 // static addr + 1; to the sbb on the right
    logic           b_sbb_clk_p_i;                  // 160 MHz clock; from the sbb on the left
    logic           b_sbb_clk_n_i;                  // 160 MHz clock; from the sbb on the left
    logic           b_sbb_clk_p_o;                  // 160 MHz clock; to the sbb on the right
    logic           b_sbb_clk_n_o;                  // 160 MHz clock; to the sbb on the right
    logic           b_sbb_rst_bar_p_i;              // quasi-static; reset bar; from the sbb on the left
    logic           b_sbb_rst_bar_n_i;              // quasi-static; reset bar; from the sbb on the left
    logic           b_sbb_rst_bar_p_o;              // quasi-static; reset bar; to the sbb on the right
    logic           b_sbb_rst_bar_n_o;              // quasi-static; reset bar; to the sbb on the right
    logic           b_sbb_sync_p_i;                 // very slow clock (>1us); async; from the sbb on the left
    logic           b_sbb_sync_n_i;                 // very slow clock (>1us); async; from the sbb on the left
    logic           b_sbb_sync_p_o;                 // very slow clock (>1us); async; to the sbb on the right
    logic           b_sbb_sync_n_o;                 // very slow clock (>1us); async; to the sbb on the right
    logic           b_sbb_scwr_p_i;                 // slow control write; 2.5 Mbps; from the sbb on the left
    logic           b_sbb_scwr_n_i;                 // slow control write; 2.5 Mbps; from the sbb on the left
    logic           b_sbb_scwr_p_o;                 // slow control write; 2.5 Mbps; to the sbb on the right
    logic           b_sbb_scwr_n_o;                 // slow control write; 2.5 Mbps; to the sbb on the right
    logic           b_sbb_scrd_p_o;                 // slow control write; to the sbb on the left
    logic           b_sbb_scrd_n_o;                 // slow control write; to the sbb on the left
    logic           b_sbb_scrd_p_i;                 // slow control write; from the sbb on the right
    logic           b_sbb_scrd_n_i;                 // slow control write; from the sbb on the right
    logic [72-1:0]  b_sbb_tx_data_p_o;              // 72x 160Mbps link; to the sbb on the left
    logic [72-1:0]  b_sbb_tx_data_n_o;              // 72x 160Mbps link; to the sbb on the left
    logic [72-1:0]  b_sbb_tx_data_p_i;              // 72x -3 160Mbps link; from the sbb on the right
    logic [72-1:0]  b_sbb_tx_data_n_i;              // 72x -3 160Mbps link; from the sbb on the right
    logic           b_pm_sc_rst_i;                  // power management slow control
    logic           b_pm_sc_rst_o;                  // power management slow control
    logic           b_pm_sc_clk_i;                  // power management slow control
    logic           b_pm_sc_clk_o;                  // power management slow control
    logic [1:0]     b_pm_sc_ctr_i;                  // power management slow control
    logic [1:0]     b_pm_sc_ctr_o;                  // power management slow control
    logic           b_pm_sc_data_from_lec_side_i;   // power management slow control
    logic           b_pm_sc_data_from_lec_side_o;   // power management slow control
    logic           b_pm_sc_data_from_rec_side_i;   // power management slow control
    logic           b_pm_sc_data_from_rec_side_o;   // power management slow control
    logic           b_ubias_mon_volt_mon_io;        // global monitoring for ubias
    logic           b_ubias_mon_curr_mon_io;        // global monitoring for ubias

endinterface
`endif
