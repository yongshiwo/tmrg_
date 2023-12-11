`ifndef _LEC_BOOT_SEQ__SV
`define _LEC_BOOT_SEQ__SV
class lec_boot_seq extends lec_base_seq;

    int reset_propogation_time_ns = 1500;
    rand lpgbt_rx_datarate_e datarate;

    constraint freq_c {
        datarate == LPGBT_RX_DATARATE_5G;
    }

    `uvm_object_utils(lec_boot_seq)

    function new(string name = "lec_boot_seq");
        super.new(name);
    endfunction

    task start_clk(string name, int freq_mhz, int jitter, int phase);
        clk_gen_sequence_start seq;

        seq = clk_gen_sequence_start::type_id::create("seq");
        seq.clk_name    = name;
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
        p_sequencer.gpio_if.lpgbt_rx_en = 1'b0;
    endtask

    task lec_init();
        slow_control_init();
        //TODO: wait pll to lock
        //TODO: wait for phase detectors to lock
        #20us;
    endtask

    task body();
        int hs_clk_freq;
        hs_clk_freq = datarate == LPGBT_RX_DATARATE_10G ? 10240 : 5120;
        fork
            start_clk(.name("clk_gclk"), .freq_mhz(        320), .jitter( 5), .phase(  0));
            start_clk(.name("clk_dser"), .freq_mhz(hs_clk_freq), .jitter( 0), .phase(  0));
            start_clk(.name("clk_scsc"), .freq_mhz(         10), .jitter(50), .phase(  0));
            start_clk(.name("clk_scpm"), .freq_mhz(         10), .jitter(50), .phase(  0));
            start_clk(.name(  "clk_bx"), .freq_mhz(         40), .jitter( 0), .phase(  0));
            reset();
            lpgbt_rx_init();
        join
        lec_init();
        `uvm_info("LEC_BOOT_SEQ", "LEC boot-up complete", UVM_LOW)
    endtask

endclass
`endif
