`ifndef _LEC_BOOT_SEQ__SV
`define _LEC_BOOT_SEQ__SV
class lec_boot_seq extends lec_base_seq;

    int reset_propogation_time_ns = 1500;

    `uvm_object_utils(lec_boot_seq)

    function new(string name = "lec_boot_seq");
        super.new(name);
    endfunction

    task start_clk(lec_clk_idx_e clk, int freq_mhz, int jitter, int phase);
        clk_gen_sequence_start seq;

        seq = clk_gen_sequence_start::type_id::create("seq");
        seq.clk_name    = clk.name();
        seq.clk_ratio   = 10240/freq_mhz;
        seq.clk_jitter  = jitter;
        seq.clk_phase   = phase;
        seq.start(p_sequencer.clk_sqr);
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

    task lpgbt_rx_init();
        p_sequencer.gpio_if.uplink_rx_en = 1'b0;
    endtask

    task lec_init();
        slow_control_init();
        //TODO: wait pll to lock
        //TODO: wait for phase detectors to lock
        #20us;
    endtask

    task body();
        fork
            start_clk(.clk(LEC_CLK_GCLK), .freq_mhz(  320), .jitter( 5), .phase(  0));
            start_clk(.clk(  LEC_CLK_SC), .freq_mhz(   10), .jitter( 0), .phase(  0));
            start_clk(.clk(  LEC_CLK_PM), .freq_mhz(   10), .jitter( 0), .phase(  0));
            start_clk(.clk( LEC_CLK_10G), .freq_mhz(10240), .jitter( 0), .phase(  0));
            start_clk(.clk(LEC_CLK_160M), .freq_mhz(  160), .jitter( 0), .phase(  0));
            reset();
            lpgbt_rx_init();
        join
        lec_init();
        `uvm_info("LEC_BOOT_SEQ", "LEC boot-up complete", UVM_LOW)
    endtask

endclass
`endif
