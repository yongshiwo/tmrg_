`ifndef _CLK_GEN_UVC_SEQLIB_SV
`define _CLK_GEN_UVC_SEQLIB_SV

class clk_gen_uvc_sequence_base extends uvm_sequence_base;
    rand clk_gen_uvc_sequence_item item;

    `uvm_object_utils(clk_gen_uvc_sequence_base)

    function new (string name = "clk_gen_sequence_base");
        super.new(name);
        set_automatic_phase_objection(1);
        item = clk_gen_uvc_sequence_item::type_id::create("item");
    endfunction

    virtual task body();
        start_item(item);
        finish_item(item);
    endtask
endclass

class clk_gen_uvc_sequence_stop extends clk_gen_uvc_sequence_base;
    `uvm_object_utils(clk_gen_uvc_sequence_stop)

    function new(string name = "clk_gen_sequence_stop");
        super.new(name);
        set_automatic_phase_objection(1);
    endfunction

    virtual task body();
        start_item(item);
        item.period = 0;
        finish_item(item);
    endtask
endclass

class clk_gen_uvc_sequence_start extends clk_gen_uvc_sequence_base;
    `uvm_object_utils(clk_gen_uvc_sequence_start)

    function new(string name = "clk_gen_sequence_start");
        super.new(name);
        set_automatic_phase_objection(1);
    endfunction
endclass

class clk_gen_uvc_sequence_stop_start extends clk_gen_uvc_sequence_base;
    rand int unsigned inactive_duration;
    rand clk_gen_uvc_sequence_stop stop_seq;
    rand clk_gen_uvc_sequence_start start_seq;

    time base_unit;

    `uvm_object_utils_begin(clk_gen_uvc_sequence_stop_start)
        `uvm_field_int(inactive_duration, UVM_DEFAULT | UVM_DEC)
    `uvm_object_utils_end

    function new (string name = "clk_gen_sequence_stop_start");
        super.new(name);
        set_automatic_phase_objection(1);
        stop_seq = clk_gen_uvc_sequence_stop::type_id::create("stop_seq");
        start_seq = clk_gen_uvc_sequence_start::type_id::create("start_seq");
    endfunction

    virtual task body();
        stop_seq.start(m_sequencer, this);
        #(inactive_duration*base_unit);
        start_seq.start(m_sequencer, this);
    endtask
endclass

`endif //_CLK_GEN_UVC_SEQLIB_SV
