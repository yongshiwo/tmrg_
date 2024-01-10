`ifndef _LEC_UPLINK_INIT_SEQ__SV
`define _LEC_UPLINK_INIT_SEQ__SV
class lec_uplink_init_seq extends lec_base_seq;

    `uvm_object_utils(lec_uplink_init_seq)

    function new(string name = "lec_uplink_init_seq");
        super.new(name);
    endfunction

    task wait_pusm_ready();
        //TODO: Poll a register to check if LEC PUSM is ready
        #20us;
    endtask

    task start_uplink_bfm();
        lec_uplink_bfm_init_seq bfm_init;
        bfm_init = lec_uplink_bfm_init_seq::type_id::create("bfm_init");
        //TODO: constrain this based on mirrored value of regs
        bfm_init.enable_all_bypass_c.constraint_mode(1);
        if(!bfm_init.randomize() with {
            link_enable == {8'b0011_1111};
            datarate.uplink_datarate == LEC_UPLINK_DATARATE_5G;
            datarate.tile_datarate == TILE_UPLINK_DATARATE_160M;
        }) `uvm_fatal("RAND_ERROR", "Randomization failed")
        bfm_init.start(p_sequencer.uplink_bfm_sqr);
        `uvm_info("LEC_UPLINK_INIT_SEQ", $sformatf("Uplink initialized. uplinks_enbaled[7:0] = %8b", bfm_init.link_enable), UVM_LOW)
    endtask

    task body();
        wait_pusm_ready();
        `uvm_info("LEC_UPLINK_INIT_SEQ", "Power-Up State Machine is in ready state. Enabling LEC uplink BFM", UVM_LOW)
        start_uplink_bfm();
    endtask

endclass
`endif
