module lpgbt_rx_cdr (
    input  logic enable,
    input  logic clkIn,
    input  logic dataIn,
    output logic dataOut,
    output logic clkOut
);

    longint clk_edge;
    longint clk_phase_delay;

    int clk_period;

    always @(clkIn) clkOut <= #(clk_phase_delay*1ps) clkIn;

    initial begin
        forever begin
            wait(enable == 1'b1);
            @(posedge clkIn);
            clk_edge = longint'($time/1ps);
            @(posedge clkIn);
            clk_period = longint'($time/1ps) - clk_edge;
            @(posedge dataIn);
            clk_phase_delay = (longint'($time/1ps) - clk_edge)%clk_period + (clk_period/2);
            wait(enable == 1'b0);
        end
    end

    assign dataOut = dataIn;

endmodule
