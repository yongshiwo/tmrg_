`ifndef _LEC_UPLINK_INIT_SEQ__SV
`define _LEC_UPLINK_INIT_SEQ__SV
class lec_uplink_init_seq extends lec_base_seq;

    rand lec_uplink_bfm_init_seq bfm_init;

    `uvm_object_utils(lec_uplink_init_seq)

    function new(string name = "lec_uplink_init_seq");
        super.new(name);
        bfm_init = lec_uplink_bfm_init_seq::type_id::create("bfm_init");
    endfunction

    task wait_pusm_ready();
        //TODO: Poll a register to check if LEC PUSM is ready
        #20us;
    endtask

    task body();
        wait_pusm_ready();
        `uvm_info("LEC_UPLINK_INIT_SEQ", "Power-Up State Machine is in ready state. Enabling LEC uplink BFM", UVM_LOW)
        bfm_init.start(p_sequencer.uplink_bfm_sqr);
        `uvm_info("LEC_UPLINK_INIT_SEQ", $sformatf("Uplink initialized. uplinks_enbaled[7:0] = %8b", bfm_init.link_enable), UVM_LOW)
    endtask

endclass
`endif
