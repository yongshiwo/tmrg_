`ifndef _CLK_GEN_SEQLIB_SV
`define _CLK_GEN_SEQLIB_SV

class clk_gen_sequence_base extends uvm_sequence#(clk_gen_sequence_item);
    `uvm_object_utils(clk_gen_sequence_base)
    `uvm_declare_p_sequencer(clk_gen_sequencer)

    function new (string name = "clk_gen_sequence_base");
        super.new(name);
    endfunction
endclass

class clk_gen_sequence_stop extends clk_gen_sequence_base;
    string clk_name;
    `uvm_object_utils(clk_gen_sequence_stop)

    function new(string name = "clk_gen_sequence_stop");
        super.new(name);
    endfunction

    task body();
        wait_for_grant();
        req = clk_gen_sequence_item::type_id::create("req");
        
        req.index   = p_sequencer.cfg.get_clk_index(clk_name);
        req.name    = clk_name;
        req.enable  = 1'b0;
        
        send_request(req);
        wait_for_item_done();
        `uvm_info("CLK_GEN_UVC_SEQLIB", $psprintf("Stop clock sequence. Sent txn\n%s", req.sprint()), UVM_HIGH)
    endtask
endclass

class clk_gen_sequence_start extends clk_gen_sequence_base;
    string clk_name;
    int clk_ratio;
    clk_gen_uvc_time_t clk_jitter;
    int clk_phase;

    `uvm_object_utils(clk_gen_sequence_start)

    function new(string name = "clk_gen_sequence_start");
        super.new(name);
    endfunction

    task body();
        wait_for_grant();
        req = clk_gen_sequence_item::type_id::create("req");
        
        req.index   = p_sequencer.cfg.get_clk_index(clk_name);
        req.name    = clk_name;
        req.ratio   = clk_ratio;
        req.jitter  = clk_jitter;
        req.phase   = clk_phase;
        req.enable  = 1'b1;
        
        send_request(req);
        wait_for_item_done();
        `uvm_info("CLK_GEN_UVC_SEQLIB", $psprintf("Start clock sequence. Sent txn\n%s", req.sprint()), UVM_HIGH)
    endtask

endclass

`endif //_CLK_GEN_SEQLIB_SV
