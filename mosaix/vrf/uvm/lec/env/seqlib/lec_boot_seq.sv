`ifndef _LEC_BOOT_SEQ__SV
`define _LEC_BOOT_SEQ__SV
class lec_boot_seq extends lec_base_seq;
    `uvm_object_utils(lec_boot_seq)

    function new(string name = "lec_boot_seq");
        super.new(name);
    endfunction

    task clk_start();
        clk_gen_uvc_sequence_start clk_seq;
        clk_seq = clk_gen_uvc_sequence_start::type_id::create("clk_seq");
        clk_seq.item.c_default.constraint_mode(0);
        assert(clk_seq.randomize with {
            item.period == 3124;
            item.max_jitter == 50;
            item.phase == 0;
        });
        clk_seq.start(p_sequencer.clk_sqr);
    endtask

    task body();
        clk_start();
        `uvm_info("LEC_BOOT_SEQ", "LEC boot-up complete", UVM_LOW)
    endtask

endclass
`endif
