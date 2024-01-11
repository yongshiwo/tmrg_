module pin_uvc_tb_top;
    import uvm_pkg::*;
    import pin_uvc_test_pkg::*;

    pin_uvc_tb_interface tb_if();

    pin_uvc_tb_hdl tb_hdl(tb_if);
    pin_uvc_tb_hvl tb_hvl(tb_if);

    initial begin
        run_test();
    end
endmodule
