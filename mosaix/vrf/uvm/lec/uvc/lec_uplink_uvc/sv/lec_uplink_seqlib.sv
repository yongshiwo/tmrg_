class lec_uplink_bfm_link_cfg_seq extends uvm_sequence #(lec_uplink_txn_item);

    rand int link;
    rand bit bypass_scrambling;
    rand bit bypass_fec;
    rand bit bypass_interleaving;

    constraint link_c {
        link inside {[0:NUM_HS_LINKS-1]};
    }

    `uvm_object_utils(lec_uplink_bfm_link_cfg_seq)

    function new(string name = "lec_uplink_bfm_link_cfg_seq");
        super.new(name);
    endfunction

    virtual task body();
        wait_for_grant();
        req = lec_uplink_txn_item::type_id::create("req");

        req.op                  = LEC_UPLINK_BFM_CONFIGURE_LINK;
        req.link                = link;
        req.bypass_fec          = bypass_fec;
        req.bypass_scrambling   = bypass_scrambling;
        req.bypass_interleaving = bypass_interleaving;


        send_request(req);
        wait_for_item_done();
    endtask

endclass

class lec_uplink_bfm_datarate_cfg_seq extends uvm_sequence #(lec_uplink_txn_item);

    rand lec_uplink_datarate_e uplink_datarate;
    rand tile_uplink_datarate_e tile_datarate;

    `uvm_object_utils(lec_uplink_bfm_datarate_cfg_seq)

    function new(string name = "lec_uplink_bfm_datarate_cfg_seq");
        super.new(name);
    endfunction

    virtual task body();
        wait_for_grant();
        req = lec_uplink_txn_item::type_id::create("req");

        req.op              = LEC_UPLINK_BFM_CONFIGURE_DATARATES;
        req.uplink_datarate = uplink_datarate;
        req.tile_datarate   = tile_datarate;


        send_request(req);
        wait_for_item_done();
    endtask

endclass

class lec_uplink_bfm_ctrl_seq extends uvm_sequence #(lec_uplink_txn_item);

    rand int link;
    rand lec_uplink_bfm_op_e op;

    constraint op_c {
        op inside {LEC_UPLINK_BFM_ENABLE, LEC_UPLINK_BFM_WAIT_FOR_READY};
    }

    constraint link_c {
        link inside {[0:NUM_HS_LINKS-1]};
    }

    `uvm_object_utils(lec_uplink_bfm_ctrl_seq)

    function new(string name = "lec_uplink_bfm_ctrl_seq");
        super.new(name);
    endfunction

    virtual task body();
        wait_for_grant();
        req = lec_uplink_txn_item::type_id::create("req");

        req.op = op;
        req.link = link;

        send_request(req);
        wait_for_item_done();
    endtask

endclass

class lec_uplink_bfm_init_seq extends uvm_sequence;

    rand lec_uplink_bfm_datarate_cfg_seq    datarate;
    rand lec_uplink_bfm_link_cfg_seq        link[NUM_HS_LINKS];
    rand bit[NUM_HS_LINKS-1:0]              link_enable;

    constraint link_c {
        foreach(link[i]) {
            link[i].link == i;
        }
    }

    constraint disable_all_bypass_c {
        foreach(link[i]) {
            link[i].bypass_fec          == 1'b0;
            link[i].bypass_scrambling   == 1'b0;
            link[i].bypass_interleaving == 1'b0;
        }
    }

    constraint enable_all_bypass_c {
        foreach(link[i]) {
            link[i].bypass_fec          == 1'b1;
            link[i].bypass_scrambling   == 1'b1;
            link[i].bypass_interleaving == 1'b1;
        }
    }

    `uvm_object_utils(lec_uplink_bfm_init_seq)

    function new(string name = "lec_uplink_bfm_init_seq");
        super.new(name);
        foreach(link[i]) begin
            link[i] = lec_uplink_bfm_link_cfg_seq::type_id::create($sformatf("link[%0d]", i));
        end
        datarate = lec_uplink_bfm_datarate_cfg_seq::type_id::create("datarate");
        disable_all_bypass_c.constraint_mode(0);
        enable_all_bypass_c.constraint_mode(0);
    endfunction

    task ctrl_all_links(lec_uplink_bfm_op_e op);
        foreach(link[i]) begin
            if(link_enable[i]) begin
                lec_uplink_bfm_ctrl_seq ctrl_seq;
                ctrl_seq = lec_uplink_bfm_ctrl_seq::type_id::create("ctrl_seq");
                if(!(ctrl_seq.randomize() with {
                    link == i;
                    op == local::op;
                })) `uvm_fatal("RAND_ERROR", "Randomization failed")
                ctrl_seq.start(m_sequencer);
            end
        end
    endtask

    virtual task body();
        datarate.start(m_sequencer);
        foreach(link[i]) begin
            if(link_enable[i]) begin
                link[i].start(m_sequencer);
            end
        end
        ctrl_all_links(LEC_UPLINK_BFM_ENABLE);
        ctrl_all_links(LEC_UPLINK_BFM_WAIT_FOR_READY);
    endtask

endclass
