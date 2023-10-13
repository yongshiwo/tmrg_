module clk_gen_uvc_tb_top;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    import clk_gen_uvc_test_pkg::*;

    clk_gen_uvc_tb_if tb_if();
    clk_gen_uvc_hdl_tb tb_hdl(tb_if);
    clk_gen_uvc_hvl_tb tb_hvl(tb_if);

    initial begin
        run_test();
    end
endmodule
