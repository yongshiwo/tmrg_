module lpgbt_rx_cdr (
    input  logic enable,
    output logic ready,
    input  logic clkIn,
    input  logic dataIn,
    output logic dataOut,
    output logic clkOut
);

    timeunit 1fs;
    timeprecision 1fs;

    longint clk_edge;
    longint clk_phase_delay;

    longint clk_period;

    always @(clkIn) clkOut <= #clk_phase_delay clkIn;

    logic dataIn_filtered;

    assign #5ps dataIn_filtered = dataIn; //removes glitches less than 5ps

    initial begin
        forever begin
            ready = 1'b0;
            wait(enable == 1'b1);
            @(posedge clkIn);
            clk_edge = $time;
            @(posedge clkIn);
            clk_period = $time - clk_edge;
            @(posedge dataIn_filtered);
            clk_phase_delay = ($time - clk_edge)%clk_period + (clk_period/2);
            repeat(2) @(posedge clkOut);
            ready = 1'b1;
            wait(enable == 1'b0);
        end
    end

    assign dataOut = dataIn_filtered;

endmodule
