`ifndef _TILE_TB_TOP__SV
`define _TILE_TB_TOP__SV
module tile_tb_top;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    tile_tb_if  tb_if();
    tile_tb_hdl tb_hdl(tb_if);
    tile_tb_hvl #(
        .IS_ACTIVE(1'b1),
        .ENV_PATH("uvm_test_top.env")
    )tb_hvl(tb_if);

    initial run_test();
endmodule
`endif
