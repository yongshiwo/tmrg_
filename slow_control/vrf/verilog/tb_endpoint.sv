`timescale 1ns/1ps

module tb_endpoint;

    localparam int TXN_WIDTH_FIELD_HDR       = 4;
    localparam int TXN_WIDTH_FIELD_RW        = 2;
    localparam int TXN_WIDTH_FIELD_EP_ADDR   = 8;
    localparam int TXN_WIDTH_FIELD_REG_ADDR  = 8;
    localparam int TXN_WIDTH_FIELD_REG_DATA  = 16;
    localparam bit [TXN_WIDTH_FIELD_HDR-1:0] HDR_PATTERN = 4'b1010;
    localparam int TXN_WIDTH = TXN_WIDTH_FIELD_HDR+TXN_WIDTH_FIELD_RW+TXN_WIDTH_FIELD_EP_ADDR+TXN_WIDTH_FIELD_REG_ADDR+TXN_WIDTH_FIELD_REG_DATA;
    localparam bit [TXN_WIDTH_FIELD_RW-1:0] WR_P    = 2'b00; //No response
    localparam bit [TXN_WIDTH_FIELD_RW-1:0] WR_NP   = 2'b01; //Send response
    localparam bit [TXN_WIDTH_FIELD_RW-1:0] RD      = 2'b10;

    typedef struct packed {
        bit [TXN_WIDTH_FIELD_HDR-1:0]       hdr;
        bit [TXN_WIDTH_FIELD_RW-1:0]        rw;
        bit [TXN_WIDTH_FIELD_EP_ADDR-1:0]   ep_addr;
        bit [TXN_WIDTH_FIELD_REG_ADDR-1:0]  reg_addr;
        bit [TXN_WIDTH_FIELD_REG_DATA-1:0]  data;
    } sc_txn_t;

    sc_txn_t tx;
    sc_txn_t rx;

    `include "pm_lec_endpoint_inst.svh"

    initial begin
        pm_lec_endpoint_address  = $urandom();
        pm_lec_endpoint_bcast_enable = 1'b0;
        pm_lec_endpoint_bcast_address = 8'b0;
        pm_lec_endpoint_bcast_address_mask = 8'b0;
        pm_lec_wr = 1'b0;
        pm_lec_clk = 1'b0;
        cfg_ro_ro_1__f =  16'h0001;
        cfg_ro_ro_2__f =  16'h0002;
        cfg_ro_ro_3__f =  16'h0003;
        cfg_ro_ro_4__f =  16'h0004;
        cfg_ro_ro_5__f =  16'h0005;
        cfg_ro_ro_6__f =  16'h0006;
        cfg_ro_ro_7__f =  16'h0007;
        cfg_ro_ro_8__f =  16'h0008;
        forever #400ns pm_lec_clk = ~pm_lec_clk;
    end

    task automatic wait_clk(int count);
        repeat(count) @(negedge pm_lec_clk);
    endtask

    task automatic write(input bit[TXN_WIDTH_FIELD_REG_DATA-1:0] data);
        tx.hdr      = HDR_PATTERN;
        tx.rw       = WR_P;
        tx.ep_addr  = pm_lec_endpoint_address;
        tx.reg_addr = 8'd1;
        tx.data     = data;

        for(int i=TXN_WIDTH-1 ; i>=0 ; i--) begin
            wait_clk(1);
            pm_lec_wr = tx[i];
        end
        wait_clk(1);
        tx = {TXN_WIDTH{1'b0}};
        pm_lec_wr = 1'b0;
    endtask

    task automatic read(output bit[TXN_WIDTH_FIELD_REG_DATA-1:0] data);
        fork

            begin //send read command
                tx.hdr      = HDR_PATTERN;
                tx.rw       = RD;
                tx.ep_addr  = pm_lec_endpoint_address;
                tx.reg_addr = 8'd1;
                tx.data     = data;

                for(int i=TXN_WIDTH-1 ; i>=0 ; i--) begin
                    wait_clk(1);
                    pm_lec_wr= tx[i];
                end
                wait_clk(1);
                tx = {TXN_WIDTH{1'b0}};
               pm_lec_wr = 1'b0;
            end

            begin //receive read response from sc_serdes
                while(rx.hdr !== HDR_PATTERN) begin
                    wait_clk(1);
                    rx = {rx[TXN_WIDTH-2:0], pm_lec_rd};
                end
                data = rx.data;
                wait_clk(1);
                rx = {TXN_WIDTH{1'b0}};
            end

        join
    endtask


    task reset();
        pm_lec_rst = 1'b1;
        wait_clk(10);
        pm_lec_rst = 1'b0;
    endtask


    bit[TXN_WIDTH_FIELD_REG_DATA-1:0] rdata, wdata;

    initial begin
        reset();
        repeat(5) begin
            wdata = $urandom();
            $display("%t WR data = %4h", $time, wdata);
            write(wdata);
            read (rdata);
            $display("%t RD data = %4h", $time, rdata);
            if(wdata !== rdata) $error("%t serdes mismatch wdata = %4h rdata = %4h", $time, wdata, rdata);
        end
        wait_clk(100);
        $finish();
    end

endmodule
