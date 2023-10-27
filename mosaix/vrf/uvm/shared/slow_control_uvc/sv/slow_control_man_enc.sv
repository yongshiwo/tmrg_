module slow_control_man_enc(
    input  logic clk_i,
    input  logic dat_i,
    output logic dat_o
);
    assign dat_o = clk_i ^ dat_i;
endmodule
