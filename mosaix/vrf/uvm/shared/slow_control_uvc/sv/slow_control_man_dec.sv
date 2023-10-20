module slow_control_man_dec(
    input  logic dat_i,
    output logic dat_o,
    output logic clk_o
);

    int clk_period_ns;

    //Clock recovery assuming period doesn't change during simulation
    initial begin
        clk_o = 1'b0;
        @(posedge dat_i);
        @(posedge dat_i);
        clk_period_ns = int'($time/1ns);
        @(posedge dat_i);
        clk_period_ns = int'($time/1ns) - clk_period_ns;
        #(((3*clk_period_ns)/4)*1ns);
        forever begin
            clk_o = 1'b1;
            #((clk_period_ns/2)*1ns);
            clk_o = 1'b0;
            #((clk_period_ns/2)*1ns);
        end
    end

    always @(posedge clk_o) begin
        dat_o <= dat_i;
    end

endmodule
