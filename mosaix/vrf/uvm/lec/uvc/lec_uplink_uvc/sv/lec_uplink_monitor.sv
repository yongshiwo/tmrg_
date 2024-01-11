class lec_uplink_monitor extends uvm_monitor;

    virtual lec_uplink_if vif;
    uvm_analysis_port #(lec_uplink_txn_item) aport;

    `uvm_component_utils(lec_uplink_monitor)

    function new (string name = "lec_uplink_monitor", uvm_component parent);
        super.new(name, parent);
        aport = new("aport", this);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual lec_uplink_if)::get(get_parent(), "", "vif", vif)) begin
            `uvm_fatal(get_name(), "Unable to retrieve handle to virtual interface")
        end
    endfunction

    task monitor_link(int link);
        fork
            forever begin
                lec_uplink_txn_item txn;
                txn = lec_uplink_txn_item::type_id::create("txn");
                wait(vif.mon.ready[link] == 1'b1);
                txn.op                  = LEC_UPLINK_BFM_CONFIGURE_LINK;
                txn.tile_datarate       = vif.mon.cfg_tile_datarate;
                txn.uplink_datarate     = vif.mon.cfg_uplink_datarate;
                txn.bypass_fec          = vif.mon.cfg_bypass_fec[link];
                txn.bypass_scrambling   = vif.mon.cfg_bypass_scrambling[link];
                txn.bypass_interleaving = vif.mon.cfg_bypass_interleaving[link];
                aport.write(txn);
                `uvm_info(get_name(), $psprintf("txn\n%s", txn.sprint()), UVM_HIGH)
                wait(vif.mon.ready[link] == 1'b0);
            end
        join_none
    endtask

    virtual task run_phase(uvm_phase phase);
        for(int l=0 ; l<NUM_HS_LINKS ; ++l) begin
            monitor_link(l);
        end
    endtask

endclass
