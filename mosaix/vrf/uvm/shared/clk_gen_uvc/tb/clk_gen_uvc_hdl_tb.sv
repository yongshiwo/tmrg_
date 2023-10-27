module clk_gen_uvc_hdl_tb (clk_gen_uvc_tb_if tb_if);
    dummy_counter dut (
        .clk(tb_if.clk),
        .rst_b(tb_if.rst_b),
        .enable(tb_if.enable),
        .div(tb_if.div)
    );
endmodule
