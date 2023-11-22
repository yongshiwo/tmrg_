module clk_gen #(
    parameter int CLK_PERIOS_PS = 25_000,
    parameter int MIN_START_DELAY_PS = 0,
    parameter int MAX_START_DELAY_PS = CLK_PERIOS_PS,
    parameter int MAX_JITTER_PS = 200
) (
    output bit clk_ideal,
    output bit clk_jitter
);

    bit start_clk;

    initial begin
        int random_delay;
        #(random_delay*1ps);
        start_clk = 1'b1;
    end

    initial begin //ideal clock
        wait(start_clk);
        //clk_ideal = 0;
        forever #(0.5*CLK_PERIOS_PS*1ps) clk_ideal = ~clk_ideal;
    end

    int jitter, jitter_last; //jitter in ps
    initial begin //ideal clock
        wait(start_clk);
        //clk_jitter = 0;
        if(MAX_JITTER_PS != 0) begin
            forever begin
                jitter = $urandom_range(2*MAX_JITTER_PS) - MAX_JITTER_PS;
                #(((0.5*CLK_PERIOS_PS) + jitter - jitter_last)*1ps) clk_jitter = ~clk_jitter;
                jitter_last = jitter;
            end
        end
    end

endmodule
