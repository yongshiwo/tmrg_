class slow_control_reg_rw_seq extends uvm_sequence #(slow_control_txn_item);

    `uvm_object_utils(slow_control_reg_rw_seq)

    rand slow_control_rw_t          rw;
    rand slow_control_dev_addr_t    dev_addr;
    rand slow_control_reg_addr_t    reg_addr;
    rand slow_control_data_t        w_data;
         slow_control_data_t        r_data;

         bit                        rsp_timedout;
         bit                        error_on_timeout = 1'b1;

    function new(string name = "slow_control_reg_rw_seq");
        super.new(name);
    endfunction

    virtual task body();
        wait_for_grant();
        req = slow_control_txn_item::type_id::create("req");

        req.req_hdr         = SLOW_CONTROL_HDR;
        req.req_rw          = rw;
        req.req_dev_addr    = dev_addr;
        req.req_reg_addr    = reg_addr;
        req.req_data        = (rw == SLOW_CONTROL_WR) ? w_data : 0;

        send_request(req);
        wait_for_item_done();

        r_data = req.rsp_data;
        rsp_timedout = req.rsp_timedout;
        if(error_on_timeout & rsp_timedout) `uvm_error("SLOW_CONTROL_REG_RW", $psprintf("Response timeout for txn\n%s", req.sprint()))
    endtask

endclass
