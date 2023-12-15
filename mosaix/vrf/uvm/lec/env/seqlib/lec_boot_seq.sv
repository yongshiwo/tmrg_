`ifndef _LEC_BOOT_SEQ__SV
`define _LEC_BOOT_SEQ__SV
class lec_boot_seq extends lec_base_seq;

    int clk_ratio_global_to_slow_control = 32;
    int clk_period_ps_gclk = 3124;
    int clk_period_ps_sc_clk = clk_period_ps_gclk * clk_ratio_global_to_slow_control;
    int clk_period_ps_pm_clk = clk_period_ps_gclk * clk_ratio_global_to_slow_control;
    int clk_jitter_ps = 50;
    int reset_propogation_time_ns = 1500;

    `uvm_object_utils(lec_boot_seq)

    function new(string name = "lec_boot_seq");
        super.new(name);
    endfunction

    task clk(int clk_period_ps, clk_gen_uvc_sequencer sqr);
        clk_gen_uvc_sequence_start clk_seq;
        clk_seq = clk_gen_uvc_sequence_start::type_id::create("clk_seq");
        clk_seq.item.c_default.constraint_mode(0);
        assert(clk_seq.randomize with {
            item.period == clk_period_ps;
            item.max_jitter == clk_jitter_ps;
            item.phase == 0; //TODO: remove this constrain
        });
        clk_seq.start(sqr);
    endtask

    task reset();
        p_sequencer.gpio_if.rst_b = 1'b0;
        #(reset_propogation_time_ns*1ns);
        p_sequencer.gpio_if.rst_b = 1'b1;
    endtask

    task slow_control_init();
        //TODO: Maybe poll slow control phy lock signal?
        #4us;
    endtask

    task body();
        fork
            clk(clk_period_ps_gclk, p_sequencer.gclk_sqr);
            clk(clk_period_ps_sc_clk, p_sequencer.sc_clk_sqr);
            clk(clk_period_ps_pm_clk, p_sequencer.pm_clk_sqr);
            reset();
        join
        slow_control_init();
        `uvm_info("LEC_BOOT_SEQ", "LEC boot-up complete", UVM_LOW)
    endtask

endclass
`endif
