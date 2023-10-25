`timescale 1ns/1ps

module tb_pm_sbb_endpoint;

    parameter int TXN_WIDTH_FIELD_HDR   = 4;
    parameter int TXN_WIDTH_FIELD_RW    = 1;
    parameter int TXN_WIDTH_FIELD_DEV_ADDR  = 9;
    parameter int TXN_WIDTH_FIELD_REG_ADDR  = 7;
    parameter int TXN_WIDTH_FIELD_DATA  = 16;
    parameter bit [TXN_WIDTH_FIELD_HDR-1:0] HDR_PATTERN = 4'b1010;

    parameter int TXN_WIDTH = TXN_WIDTH_FIELD_HDR+TXN_WIDTH_FIELD_RW+TXN_WIDTH_FIELD_DEV_ADDR+TXN_WIDTH_FIELD_REG_ADDR+TXN_WIDTH_FIELD_DATA;
    typedef struct packed {
        bit [TXN_WIDTH_FIELD_HDR-1:0]  hdr;
        bit                            rw;
        bit [TXN_WIDTH_FIELD_DEV_ADDR-1:0] dev_addr;
        bit [TXN_WIDTH_FIELD_REG_ADDR-1:0] reg_addr;
        bit [TXN_WIDTH_FIELD_DATA-1:0] data;
    } sc_txn_t;

    sc_txn_t tx;
    sc_txn_t rx, rx_lite;

 logic [15:0] cfg_rw_rw_1__f;
 logic [15:0] cfg_rw_rw_2__f;
 logic [15:0] cfg_rw_rw_3__f;
 logic [15:0] cfg_rw_rw_4__f;
 logic [15:0] cfg_rw_rw_5__f;
 logic [15:0] cfg_rw_rw_6__f;
 logic [15:0] cfg_rw_rw_7__f;
 logic [15:0] cfg_rw_rw_8__f;

  logic [15:0] cfg_ro_ro_1__f;
  logic [15:0] cfg_ro_ro_2__f;
  logic [15:0] cfg_ro_ro_3__f;
  logic [15:0] cfg_ro_ro_4__f;
  logic [15:0] cfg_ro_ro_5__f;
  logic [15:0] cfg_ro_ro_6__f;
  logic [15:0] cfg_ro_ro_7__f;
  logic [15:0] cfg_ro_ro_8__f;

  logic [8:0] slow_control_address; //{rsu(4b), top_bottom(1b), tile(3b), endpoint_id(1b)}
  logic [8:0] slow_control_bcast_address;
  logic slow_control_bcast_enable;  //If 0 then endpoint doesn't participate in broadcast
  logic slow_control_clk;
  logic slow_control_rst;
  logic slow_control_wr;
  logic slow_control_rd;


    pm_sbb_endpoint pm_sbb_endpoint (
        .cfg_rw_rw_1__f             (cfg_rw_rw_1__f),
        .cfg_rw_rw_2__f             (cfg_rw_rw_2__f),
        .cfg_rw_rw_3__f             (cfg_rw_rw_3__f),
        .cfg_rw_rw_4__f             (cfg_rw_rw_4__f),
        .cfg_rw_rw_5__f             (cfg_rw_rw_5__f),
        .cfg_rw_rw_6__f             (cfg_rw_rw_6__f),
        .cfg_rw_rw_7__f             (cfg_rw_rw_7__f),
        .cfg_rw_rw_8__f             (cfg_rw_rw_8__f),
        .cfg_ro_ro_1__f             (cfg_ro_ro_1__f),
        .cfg_ro_ro_2__f             (cfg_ro_ro_2__f),
        .cfg_ro_ro_3__f             (cfg_ro_ro_3__f),
        .cfg_ro_ro_4__f             (cfg_ro_ro_4__f),
        .cfg_ro_ro_5__f             (cfg_ro_ro_5__f),
        .cfg_ro_ro_6__f             (cfg_ro_ro_6__f),
        .cfg_ro_ro_7__f             (cfg_ro_ro_7__f),
        .cfg_ro_ro_8__f             (cfg_ro_ro_8__f),
        .slow_control_address       (slow_control_address),
        .slow_control_bcast_address (slow_control_bcast_address),
        .slow_control_bcast_enable  (slow_control_bcast_enable),
        .slow_control_clk           (slow_control_clk),
        .slow_control_rst           (slow_control_rst),
        .slow_control_wr            (slow_control_wr),
        .slow_control_rd            (slow_control_rd)

    );

    initial begin

        slow_control_bcast_enable = 1'b0;
        slow_control_bcast_address = 8'b0;
        slow_control_wr = 1'b0;
        slow_control_clk = 1'b0;
        cfg_ro_ro_1__f =  16'h0001;
        cfg_ro_ro_2__f =  16'h0002;
        cfg_ro_ro_3__f =  16'h0003;
        cfg_ro_ro_4__f =  16'h0004;
        cfg_ro_ro_5__f =  16'h0005;
        cfg_ro_ro_6__f =  16'h0006;
        cfg_ro_ro_7__f =  16'h0007;
        cfg_ro_ro_8__f =  16'h0008;
        forever #400ns slow_control_clk = ~slow_control_clk;
    end

    task automatic wait_clk(int count);
        repeat(count) @(negedge slow_control_clk);
    endtask

    task automatic write(input bit[TXN_WIDTH_FIELD_DEV_ADDR-1:0] addr, input bit[TXN_WIDTH_FIELD_DATA-1:0] data);
        tx.hdr      = HDR_PATTERN;
        tx.rw       = 1'b0;
        tx.dev_addr = addr;
        tx.reg_addr = 7'b0000001;
        tx.data     = data;

        for(int i=TXN_WIDTH-1 ; i>=0 ; i--) begin
            wait_clk(1);
            slow_control_wr = tx[i];
        end
        wait_clk(1);
        tx = {TXN_WIDTH{1'b0}};
        slow_control_wr = 1'b0;
    endtask

    task automatic read(input bit[TXN_WIDTH_FIELD_DEV_ADDR-1:0] addr, output bit[TXN_WIDTH_FIELD_DATA-1:0] data);
        fork

            begin //send read command
                tx.hdr      = HDR_PATTERN;
                tx.rw       = 1'b1;
                tx.dev_addr = addr;
                tx.reg_addr = 7'b0000001;
                tx.data     = data;

                for(int i=TXN_WIDTH-1 ; i>=0 ; i--) begin
                    wait_clk(1);
                    slow_control_wr= tx[i];
                end
                wait_clk(1);
                tx = {TXN_WIDTH{1'b0}};
               slow_control_wr = 1'b0;
            end

            begin //recieve read response from sc_serdes
                while(rx.hdr !== HDR_PATTERN) begin
                    wait_clk(1);
                    rx = {rx[TXN_WIDTH-2:0], slow_control_rd};
                end
                data = rx.data;
                wait_clk(1);
                rx = {TXN_WIDTH{1'b0}};
            end

        join
    endtask

    task reset();
        slow_control_rst = 1'b1;
        wait_clk(10);
        slow_control_rst = 1'b0;
    endtask


    bit[TXN_WIDTH_FIELD_DATA-1:0] rdata, rdata_lite, wdata;
    bit[TXN_WIDTH_FIELD_DEV_ADDR-1:0] addr;

    initial begin
        reset();
        repeat(5) begin
            slow_control_address  = $urandom();
            slow_control_address = 9'h00F;
            wdata = $urandom();
            //wdata = 16'hCAFE;
            $display("%t WR addr = %4h data = %4h", $time, slow_control_address, wdata);
            write(slow_control_address, wdata);
            read (slow_control_address, rdata);
            $display("%t RD addr = %4h data = %4h", $time, slow_control_address, rdata);
            if(wdata !== rdata) $error("%t serdes mismatch addr = %4h wdata = %4h rdata = %4h", $time, slow_control_address, wdata, rdata);
        end
        wait_clk(100);
        $finish();
    end

endmodule
