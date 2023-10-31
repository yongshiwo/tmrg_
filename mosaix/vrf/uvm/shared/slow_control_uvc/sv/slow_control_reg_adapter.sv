class slow_control_reg_adapter extends uvm_reg_adapter;

    slow_control_dev_addr_t dev_addr;
    bit bcast_enable;
    slow_control_dev_addr_t bcast_addr;

    `uvm_object_utils(slow_control_reg_adapter)

    function new(string name = "slow_control_reg_adapter");
        super.new(name);
        supports_byte_enable = 0;
        provides_responses = 0;
    endfunction

    virtual function uvm_sequence_item reg2bus(const ref uvm_reg_bus_op rw);
        slow_control_txn_item trans = slow_control_txn_item::type_id::create("trans");
        trans.req_hdr       = SLOW_CONTROL_HDR;
        trans.req_rw        = (rw.kind == UVM_WRITE) ? SLOW_CONTROL_WR : SLOW_CONTROL_RD;
        trans.req_dev_addr  = dev_addr;
        trans.req_reg_addr  = rw.addr;
        if(rw.kind == UVM_WRITE) trans.req_data = rw.data;
        return trans;
    endfunction

    virtual function void bus2reg(uvm_sequence_item bus_item, ref uvm_reg_bus_op rw);
        slow_control_txn_item trans;
        if (!$cast(trans, bus_item)) begin
            `uvm_fatal("ILLEGAL_TYPE", "Provided bus_item is not of the correct type")
        end
        rw.kind = (trans.req_rw == SLOW_CONTROL_RD) ? UVM_READ : UVM_WRITE;
        rw.addr = trans.req_reg_addr;
        rw.data = (trans.req_rw == SLOW_CONTROL_RD) ? trans.rsp_data : trans.req_data;
        rw.status = ( trans.is_valid_txn() && trans.is_addressed_to_endpoint(dev_addr, bcast_enable, bcast_addr) ) ? UVM_IS_OK : UVM_NOT_OK;
        `uvm_info(get_full_name(), $psprintf("rw = %p", rw), UVM_HIGH)
    endfunction

endclass
