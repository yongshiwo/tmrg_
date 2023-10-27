`ifndef _TILE_TB_HVL__SV
`define _TILE_TB_HVL__SV
module tile_tb_hvl #(
    parameter string ENV_PATH        = "*",
    parameter bit IS_ACTIVE          = 1'b0,
    parameter int SensorTileIndex    = 0,
    parameter int Top1Bottom0        = 1,
    parameter int FifoDepth          = 128,
    parameter int NumberOfCols       = 156,
    parameter int NumberOfRows       = 427,
    parameter int NumberOfDoubleCols = NumberOfCols / 2,
    parameter int DColRowAddrBitW    = $clog2(NumberOfRows) + 1,
    parameter int SColRowAddrBitW    = $clog2(NumberOfRows)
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

    //Clock generator
    clk_gen_uvc_interface clk_if();
    initial uvm_config_db#(virtual clk_gen_uvc_interface)::set(null, $psprintf("%s.clk_env.agents[0]", ENV_PATH), "vif", clk_if);

    //Reset and sync
    tile_gpio_if gpio_if();
    initial uvm_config_db#(virtual tile_gpio_if)::set(null, ENV_PATH, "gpio_if", gpio_if);

    if(IS_ACTIVE) begin:CONNECTIONS_ACTIVE
        //Differential inputs assignments
        assign tb_if.sbb_addr_n     = ~tb_if.sbb_addr_p;
        assign tb_if.sbb_clk_n      = ~tb_if.sbb_clk_p;
        assign tb_if.sbb_rst_bar_n  = ~tb_if.sbb_rst_bar_p;
        assign tb_if.sbb_sync_n     = ~tb_if.sbb_sync_p;
        assign tb_if.sbb_scclk_n    = ~tb_if.sbb_scclk_p;
        assign tb_if.sbb_scwr_n     = ~tb_if.sbb_scwr_p;
        //TODO: Add pm control

        //Slow control connections
        assign tb_if.sbb_scclk_p    = sc_if.clk;
        assign tb_if.sbb_scwr_p     = sc_if.wr;
        assign sc_if.rd             = tb_if.sbb_scrd_p;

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
