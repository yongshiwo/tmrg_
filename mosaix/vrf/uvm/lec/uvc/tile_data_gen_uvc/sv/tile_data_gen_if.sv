interface tile_data_gen_if;

    import mosaix_shared_pkg::*;

    bit                     clk;
    logic [NUM_TILES-1:0]   dat;

    bit clk_drv[NUM_TILES];
    int delay_ps[NUM_TILES];

    for(genvar i=0 ; i<NUM_TILES ; ++i) begin:g_drv_clk
        always @(clk) clk_drv[i] <= #(delay_ps[i]*1ps) clk;
    end

    modport drv (
        input  clk,
        output dat
    );

endinterface
