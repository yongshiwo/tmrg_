class lec_uplink_driver extends uvm_driver#(lec_uplink_txn_item);
    `uvm_component_utils(lec_uplink_driver)

    virtual lec_uplink_if vif;

    function new(string name = "lec_uplink_driver", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual lec_uplink_if)::get(get_parent(), "", "vif", vif)) begin
            `uvm_fatal(get_name(), "Unable to retrieve handle to virtual interface")
        end
    endfunction

    virtual task run_phase(uvm_phase phase);
        forever begin
            lec_uplink_txn_item txn;
            seq_item_port.get_next_item(txn);
            `uvm_info(get_name(), $psprintf("txn\n%s", txn.sprint()), UVM_HIGH)
            if(txn.op == LEC_UPLINK_BFM_CONFIGURE_DATARATES) begin
                vif.drv.cfg_tile_datarate       = txn.tile_datarate;
                vif.drv.cfg_uplink_datarate     = txn.uplink_datarate;
            end else if(txn.op == LEC_UPLINK_BFM_CONFIGURE_LINK) begin
                vif.drv.cfg_bypass_fec[txn.link]            = txn.bypass_fec;
                vif.drv.cfg_bypass_scrambling[txn.link]     = txn.bypass_scrambling;
                vif.drv.cfg_bypass_interleaving[txn.link]   = txn.bypass_interleaving;
            end else if(txn.op == LEC_UPLINK_BFM_ENABLE) begin
                vif.drv.enable[txn.link] = 1'b1;
            end else if(txn.op == LEC_UPLINK_BFM_WAIT_FOR_READY) begin
                wait(vif.drv.ready[txn.link] == 1'b1);
            end
            seq_item_port.item_done();
        end
    endtask

endclass
