`ifndef _CLK_GEN_IF_SV
`define _CLK_GEN_IF_SV
interface clk_gen_if();

    import clk_gen_pkg::*;
    timeunit 1fs;
    timeprecision 1fs;

    bit [NUM_CLKS-1:0] clk;

    //Configuration - only updated by the driver. User must not drive this!
    bit enable[NUM_CLKS];
    int ratio[NUM_CLKS];
    int jitter[NUM_CLKS]; //in fs
    int phase[NUM_CLKS];

    //Status - only used by the driver
    bit running[NUM_CLKS];

    bit fast_clk;
    int fast_clk_period; //in fs
    initial begin
        wait(fast_clk_period != 0);
        forever begin
            fast_clk = 1'b1;
            #((fast_clk_period/2)*1fs);
            fast_clk = 1'b0;
            #((fast_clk_period/2)*1fs);
        end
    end

    bit slow_clk;
    int slow_clk_period; //in fs
    initial begin
        wait(slow_clk_period != 0);
        forever begin
            slow_clk = 1'b1;
            #((slow_clk_period/2)*1fs);
            slow_clk = 1'b0;
            #((slow_clk_period/2)*1fs);
        end
    end

    for(genvar c=0 ; c<NUM_CLKS ; ++c) begin:CLK_DIV
        bit divided_clk;
        int delay;
        int period;
        int phase_delay;
        int jl, jh;
        initial begin
            forever begin
                running[c] = 1'b0;
                jl = 0;
                jh = 0;
                period = 0;
                phase_delay = 0;
                delay = 0;

                wait(enable[c] == 1'b1);

                period = fast_clk_period*ratio[c];
                phase_delay = (period*phase[c])/360;
                @(posedge slow_clk);
                running[c] = 1'b1;

                while(enable[c]) begin
                    //Rising edge of the clock
                    void'(std::randomize(jh) with {jh inside {[-jitter[c]:jitter[c]]};});
                    delay = period + jh - jl + phase_delay;
                    divided_clk = 1'b1;
                    repeat(ratio[c]) @(fast_clk);

                    //Falling edge of the clock
                    void'(std::randomize(jl) with {jl inside {[-jitter[c]:jitter[c]]};});
                    delay = period - jh + jl + phase_delay;
                    divided_clk = 1'b0;
                    repeat(ratio[c]) @(fast_clk);

                end
            end
        end
        always @(divided_clk) clk[c] <= #(delay*1fs) divided_clk;
    end

endinterface
`endif //_CLK_GEN_IF_SV
