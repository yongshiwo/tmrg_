`ifndef _CLK_GEN_UVC_INTERFACE_SV
`define _CLK_GEN_UVC_INTERFACE_SV

`timescale 1ps/1ps
interface clk_gen_uvc_interface;
    logic clk;
    logic clk_ideal;

    int period_ps;
    int max_jitter_ps;
    int phase_delay_ps;
    bit enable;

    initial begin:CLK_IDEAL
        clk_ideal = 1'b0;
        forever begin
            wait((enable == 1'b1) & (period_ps != 0));
            while(enable) begin
                clk_ideal = 1'b0;
                #((period_ps/2)*1ps);
                clk_ideal = 1'b1;
                #((period_ps/2)*1ps);
            end
        end
    end

    int jl, jh;
    initial begin:CLK_JITTER_PHASE_DELAY
        clk = 1'b0;
        forever begin
            wait((enable == 1'b1) & (period_ps != 0));
            #(phase_delay_ps*1ps);
            while(enable) begin
                clk = 1'b0;
                assert(std::randomize(jl) with {jl inside {[-max_jitter_ps:max_jitter_ps]};});
                #(((period_ps/2) + jl - jh)*1ps);
                clk = 1'b1;
                assert(std::randomize(jh) with {jh inside {[-max_jitter_ps:max_jitter_ps]};});
                #(((period_ps/2) - jl + jh)*1ps);
            end
        end
    end

endinterface

`endif //_CLK_GEN_UVC_INTERFACE_SV
