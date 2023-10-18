interface slow_control_monitor_bfm(
    input logic clk_wr,
    input logic wr,
    input logic clk_rd,
    input logic rd
);

    import slow_control_pkg::*;
    import uvm_pkg::*;

    slow_control_monitor proxy;

    int reg_addr_width;
    int reg_data_width;

    function automatic void configure_widths(int data_w, int addr_w);
        reg_addr_width = addr_w;
        reg_data_width = data_w;
    endfunction

    task automatic run();
        forever begin
            bit dser_dat[$];
            slow_control_txn_item txn;

            txn = slow_control_txn_item::type_id::create("txn");

            //Observe request
            do begin
                @(posedge clk_wr);
                if(wr === 1'b1) dser_dat.push_back(1'b1);
            end while(wr !== 1'b1);

            repeat(txn.width(reg_addr_width, reg_data_width)-1) begin
                @(posedge clk_wr);
                dser_dat.push_back(wr);
            end
            txn.deserialize(dser_dat, reg_addr_width, reg_data_width, SLOW_CONTROL_REQ);

            dser_dat.delete();

            if(txn.req_rw == SLOW_CONTROL_RD) begin
                int timeout_cntr = 50;
                bit rsp_timedout;

                fork begin
                    fork
                        begin
                            do begin
                                @(posedge clk_rd);
                                if(rd === 1'b1) dser_dat.push_back(1'b1);
                            end while(rd !== 1'b1);
                        end
                        begin
                            repeat(timeout_cntr) @(posedge clk_wr);
                            rsp_timedout = 1'b1;
                        end
                    join_any
                    disable fork;
                end join

                txn.rsp_timedout = rsp_timedout;
                if(!txn.rsp_timedout) begin
                    repeat(txn.width(reg_addr_width, reg_data_width)-1) begin
                        @(posedge clk_rd);
                        dser_dat.push_back(rd);
                    end
                    txn.deserialize(dser_dat, reg_addr_width, reg_data_width, SLOW_CONTROL_RSP);
                end

            end

            proxy.notify_transaction(txn);
        end
    endtask

endinterface
