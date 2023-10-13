`ifndef _LEC_TB_TOP__SV
`define _LEC_TB_TOP__SV
module lec_tb_top;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    lec_tb_if  tb_if();
    lec_tb_hdl tb_hdl(tb_if);
    lec_tb_hvl #(
        .IS_ACTIVE(1'b1),
        .ENV_PATH("uvm_test_top.env")
    )tb_hvl(tb_if);

    initial run_test();
endmodule
`endif
