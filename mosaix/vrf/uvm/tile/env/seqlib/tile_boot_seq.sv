`ifndef _TILE_BOOT_SEQ__SV
`define _TILE_BOOT_SEQ__SV
class tile_boot_seq extends tile_base_seq;

    int reset_propogation_time_ns = 1500;

    `uvm_object_utils(tile_boot_seq)

    function new(string name = "tile_boot_seq");
        super.new(name);
    endfunction

    task start_clk(clk_idx_e clk, int jitter, int phase);
        clk_gen_sequence_start seq;

        seq = clk_gen_sequence_start::type_id::create("seq");
        seq.clk_name    = clk.name();
        seq.clk_ratio   = tile_clk_ratio[clk];
        seq.clk_jitter  = jitter;
        seq.clk_phase   = phase;
        seq.start(p_sequencer.clk_sqr);
    endtask

    task reset();
        pin_uvc_sequence_pulse rst_seq;
        rst_seq = pin_uvc_sequence_pulse::type_id::create("rst_seq");
        rst_seq.duration = 1us;
        rst_seq.pulse_high = 1'b0;
        rst_seq.start(p_sequencer.rst_sqr);
    endtask

    task slow_control_init();
        //TODO: Maybe poll slow control phy lock signal?
        #4us;
    endtask

    task body();
        fork
            start_clk(.clk(CLK_160M), .jitter(5), .phase(0));
            start_clk(.clk(  CLK_SC), .jitter(0), .phase(0));
            reset();
        join
        slow_control_init();
        `uvm_info("TILE_BOOT_SEQ", "TILE boot-up complete", UVM_LOW)
    endtask

endclass
`endif
