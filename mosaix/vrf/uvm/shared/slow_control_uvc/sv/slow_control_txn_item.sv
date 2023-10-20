class slow_control_txn_item extends uvm_sequence_item;

    slow_control_hdr_t      req_hdr;
    slow_control_rw_t       req_rw;
    slow_control_dev_addr_t req_dev_addr;
    slow_control_reg_addr_t req_reg_addr;
    slow_control_data_t     req_data; //write data

    slow_control_hdr_t      rsp_hdr;
    slow_control_rw_t       rsp_rw;
    slow_control_dev_addr_t rsp_dev_addr;
    slow_control_reg_addr_t rsp_reg_addr;
    slow_control_data_t     rsp_data; //write data

    bit                     rsp_timedout;

    `uvm_object_utils_begin(slow_control_txn_item)
        `uvm_field_int      (               req_hdr     , UVM_ALL_ON)
        `uvm_field_enum     (slow_control_rw_t,  req_rw , UVM_ALL_ON)
        `uvm_field_int      (               req_dev_addr, UVM_ALL_ON)
        `uvm_field_int      (               req_reg_addr, UVM_ALL_ON)
        `uvm_field_int      (               req_data    , UVM_ALL_ON)
        `uvm_field_int      (               rsp_hdr     , UVM_ALL_ON)
        `uvm_field_enum     (slow_control_rw_t,  rsp_rw , UVM_ALL_ON)
        `uvm_field_int      (               rsp_dev_addr, UVM_ALL_ON)
        `uvm_field_int      (               rsp_reg_addr, UVM_ALL_ON)
        `uvm_field_int      (               rsp_data    , UVM_ALL_ON)
        `uvm_field_int      (               rsp_timedout, UVM_ALL_ON)
    `uvm_object_utils_end

    function new(string name = "slow_control_txn_item");
        super.new(name);
    endfunction

    function int width(input int reg_addr_width, input int reg_data_width);
        return (SLOW_CONTROL_HDR_WIDTH+SLOW_CONTROL_RW_WIDTH+SLOW_CONTROL_DEV_ADDR_WIDTH+reg_addr_width+reg_data_width);
    endfunction

    function void serialize(ref bit dat[$], input int reg_addr_w, input int reg_data_w);
        for(int i=SLOW_CONTROL_HDR_WIDTH-1 ; i>=0 ; i--) begin
            dat.push_back(req_hdr[i]);
        end
        dat.push_back(req_rw);
        for(int i=SLOW_CONTROL_DEV_ADDR_WIDTH-1 ; i>=0 ; i--) begin
            dat.push_back(req_dev_addr[i]);
        end
        for(int i=reg_addr_w-1 ; i>=0 ; i--) begin
            dat.push_back(req_reg_addr[i]);
        end
        for(int i=reg_data_w-1 ; i>=0 ; i--) begin
            dat.push_back(req_data[i]);
        end
    endfunction

    `define DAT_POP(REQ, RSP) if(req_rsp == SLOW_CONTROL_REQ) begin\
                REQ = dat.pop_front();\
            end else begin\
                RSP = dat.pop_front();\
            end

    function void deserialize(ref bit dat[$], input int reg_addr_w, input int reg_data_w, input slow_control_req_rsp_t req_rsp);
        for(int i=SLOW_CONTROL_HDR_WIDTH-1 ; i>=0 ; i--) begin
            `DAT_POP(req_hdr[i], rsp_hdr[i])
        end
        `DAT_POP(req_rw, rsp_rw)
        for(int i=SLOW_CONTROL_DEV_ADDR_WIDTH-1 ; i>=0 ; i--) begin
            `DAT_POP(req_dev_addr[i], rsp_dev_addr[i])
        end
        for(int i=reg_addr_w-1 ; i>=0 ; i--) begin
            `DAT_POP(req_reg_addr[i], rsp_reg_addr[i])
        end
        for(int i=reg_data_w-1 ; i>=0 ; i--) begin
            `DAT_POP(req_data[i], rsp_data[i])
        end
    endfunction

    //Returns 1'b1 when transaction structure is valid
    function bit is_valid_txn();
        if(req_hdr != SLOW_CONTROL_HDR) return 1'b0;
        if(req_rw == SLOW_CONTROL_RD) begin
            if(rsp_hdr != SLOW_CONTROL_HDR) return 1'b0;
            if(rsp_rw != req_rw) return 1'b0;
            if(rsp_reg_addr != req_reg_addr) return 1'b0;
            if(rsp_dev_addr != req_dev_addr) return 1'b0;
            if(rsp_timedout != 1'b1) return 1'b0;
        end
        return 1'b1;
    endfunction

    //return 1'b1 if the transaction is addressed to a given endpoint
    function bit is_addressed_to_endpoint(slow_control_dev_addr_t dev_addr, bit bcast_enable, slow_control_dev_addr_t bcast_addr = 0);
        if(req_rw == SLOW_CONTROL_WR) begin
            return ( (req_dev_addr == dev_addr) || ((bcast_enable == 1'b1) && (req_dev_addr == bcast_addr)) );
        end else begin
            return (req_dev_addr == dev_addr);
        end
    endfunction

endclass
