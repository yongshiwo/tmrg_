`ifndef _TILE_TB_HVL__SV
`define _TILE_TB_HVL__SV
module tile_tb_hvl #(
    parameter string ENV_PATH = "*",
    parameter bit IS_ACTIVE = 1'b0
)(
    tile_tb_if tb_if
);
    import uvm_pkg::*;
    import tile_env_pkg::*;
    `include "uvm_macros.svh"


    //slow_control SC-bus
    slow_control_if sc_if();
    slow_control_ti #(
        .PATH({ENV_PATH,".sc_agent"}),
        .REG_ADDR_WIDTH(7),
        .REG_DATA_WIDTH(16),
        .MANCHESTER_CODING_ENABLE(1'b0),
        .IS_ACTIVE(IS_ACTIVE)
    ) sc_ti (sc_if);

    //Reset and sync
    tile_gpio_if gpio_if();
    initial uvm_config_db#(virtual tile_gpio_if)::set(null, ENV_PATH, "gpio_if", gpio_if);

    if(IS_ACTIVE) begin:CONNECTIONS_ACTIVE
        assign tb_if.t_sbb_addr_n_i       = ~tb_if.t_sbb_addr_p_i;
        assign tb_if.t_sbb_clk_n_i        = ~tb_if.t_sbb_clk_p_i;
        assign tb_if.t_sbb_rst_bar_n_i    = ~tb_if.t_sbb_rst_bar_p_i;
        assign tb_if.t_sbb_sync_n_i       = ~tb_if.t_sbb_sync_p_i;
        assign tb_if.t_sbb_scwr_n_i       = ~tb_if.t_sbb_scwr_p_i;
        assign tb_if.t_sbb_scrd_n_i       = ~tb_if.t_sbb_scrd_p_i;
        assign tb_if.t_sbb_tx_data_n_i    = ~tb_if.t_sbb_tx_data_p_i;

        assign tb_if.b_sbb_addr_n_i       = ~tb_if.b_sbb_addr_p_i;
        assign tb_if.b_sbb_clk_n_i        = ~tb_if.b_sbb_clk_p_i;
        assign tb_if.b_sbb_rst_bar_n_i    = ~tb_if.b_sbb_rst_bar_p_i;
        assign tb_if.b_sbb_sync_n_i       = ~tb_if.b_sbb_sync_p_i;
        assign tb_if.b_sbb_scwr_n_i       = ~tb_if.b_sbb_scwr_p_i;
        assign tb_if.b_sbb_scrd_n_i       = ~tb_if.b_sbb_scrd_p_i;
        assign tb_if.b_sbb_tx_data_n_i    = ~tb_if.b_sbb_tx_data_p_i;

        //Slow control SC connections
        assign tb_if.t_sbb_scwr_p_i = sc_if.wr;
        assign sc_if.rd = tb_if.t_sbb_scrd_p_o;
        assign sc_if.clk = clk_sc_top;

        assign tb_if.b_sbb_scwr_p_i = sc_if.wr;
        assign sc_if.rd = tb_if.b_sbb_scrd_p_o;
        assign sc_if.clk = clk_sc_bot;


        //Clock and reset connections
        assign tb_if.sbb_clk_p      = clk_if.clk;
        assign tb_if.sbb_rst_bar_p  = gpio_if.rst_b;
        assign tb_if.sbb_sync_p     = gpio_if.sync;
        assign tb_if.sbb_addr_p     = gpio_if.addr;
    end

    if(!IS_ACTIVE) begin:CONNECTIONS_PASSIVE
        //Slow control connections
        assign sc_if.clk = tb_if.sbb_scclk_p;
        assign sc_if.wr = tb_if.sbb_scwr_p;
        assign sc_if.rd = tb_if.sbb_scrd_p;

        //Clock and reset connections
        assign clk_if.clk           = tb_if.sbb_clk_p;
        assign gpio_if.rst_b        = tb_if.sbb_rst_bar_p;
        assign gpio_if.sync         = tb_if.sbb_sync_p;
        assign gpio_if.addr         = tb_if.sbb_addr_p;
    end

endmodule
`endif
