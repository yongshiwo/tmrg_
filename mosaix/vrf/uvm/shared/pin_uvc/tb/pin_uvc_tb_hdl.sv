module pin_uvc_tb_hdl(pin_uvc_tb_interface tb_if);

pin_uvc_tb_dut dut(
    .clk(tb_if.clk),
    .rst_b(tb_if.rst_pin),
    .enable(tb_if.enable_pin),
    .div_clk(tb_if.div_clk_pin)
);

endmodule
