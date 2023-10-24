`ifndef _CLK_GEN_UVC_SVE_VSEQLIB_SV
`define _CLK_GEN_UVC_SVE_VSEQLIB_SV

class clk_gen_uvc_sve_base_vseq extends uvm_sequence_base;
    `uvm_declare_p_sequencer(clk_gen_uvc_sve_vsqr)

    `uvm_object_utils(clk_gen_uvc_sve_base_vseq)

    function new (string name = "clk_gen_uvc_sve_base_vseq");
        super.new(name);
        set_automatic_phase_objection(1);
    endfunction
endclass

class clk_gen_uvc_sve_reset_vseq extends clk_gen_uvc_sve_base_vseq;
    pin_uvc_sequence_pulse rst_pls;
    pin_uvc_sequence_base  enable_seq;

    `uvm_object_utils(clk_gen_uvc_sve_reset_vseq)

    function new (string name = "clk_gen_uvc_sve_reset_vseq");
        super.new(name);
        set_automatic_phase_objection(1);
    endfunction

    task body();
        rst_pls = pin_uvc_sequence_pulse::type_id::create("rst_pls");
        rst_pls.duration = 100ns;
        rst_pls.pulse_high = '0;

        enable_seq = pin_uvc_sequence_base::type_id::create("enable_seq");
        if (!enable_seq.randomize() with { enable_seq.item.value == '0; })
            `uvm_fatal("TEST", "Cannot create enable sequence")

        fork
            rst_pls.start(p_sequencer.rst_sqr, this);
            enable_seq.start(p_sequencer.enable_sqr, this);
        join
    endtask
endclass

class clk_gen_uvc_sve_configure_vseq extends clk_gen_uvc_sve_base_vseq;
    pin_uvc_sequence_base  enable_seq;

    `uvm_object_utils(clk_gen_uvc_sve_configure_vseq)

    function new (string name = "clk_gen_uvc_sve_configure_vseq");
        super.new(name);
        set_automatic_phase_objection(1);
    endfunction

    task body();
        enable_seq = pin_uvc_sequence_base::type_id::create("enable_seq");
        if (!enable_seq.randomize() with { enable_seq.item.value == '0; })
            `uvm_fatal("TEST", "Cannot create enable sequence")

        enable_seq.start(p_sequencer.enable_sqr, this);
    endtask
endclass

`endif //_CLK_GEN_UVC_SVE_VSEQLIB_SV
