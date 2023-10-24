module lec_serial_driver(
    input  int bit_rate_mbps,
    output bit data
);

    bit clk, clk_ideal; //Only used for debug
    int clk_period_ps;
    bit clk_enabled;
    int clk_jitter_ps = 50;
    int clk_delay_ps;

    int jl, jh; //jitter

    always @(bit_rate_mbps) begin
        if(bit_rate_mbps == 0) begin
            clk_enabled = 1'b0;
            clk_period_ps = 0;
        end else begin
            clk_enabled = 1'b1;
            clk_period_ps = int'(1_000_000/bit_rate_mbps);
        end
    end

    initial begin : clock_toggle_thread
        clk = 1'b0;
        clk_ideal = 1'b0;
        forever begin
            jl = 0;
            jh = 0;
            wait(clk_enabled == 1'b1);
            clk_delay_ps = $urandom_range(0, clk_period_ps-1);
            #(clk_delay_ps*1ps);
            fork
                while(clk_enabled === 1'b1) begin
                    #((clk_period_ps/2)*1ps) clk_ideal = ~clk_ideal;
                    #((clk_period_ps/2)*1ps) clk_ideal = ~clk_ideal;
                end
                while(clk_enabled === 1'b1) begin
                    assert(std::randomize(jl) with {jl inside {[-clk_jitter_ps:clk_jitter_ps]};});
                    #(((clk_period_ps/2) + jl - jh)*1ps) clk = ~clk;
                    assert(std::randomize(jh) with {jh inside {[-clk_jitter_ps:clk_jitter_ps]};});
                    #(((clk_period_ps/2) - jl + jh)*1ps) clk = ~clk;
                end
            join
        end
    end

    always @(posedge clk) begin
        data <= $urandom_range(1,0);
    end

endmodule
