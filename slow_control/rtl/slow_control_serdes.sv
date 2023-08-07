`ifndef __SLOW_CONTROL_SERDES__SV__
`define __SLOW_CONTROL_SERDES__SV__
module slow_control_serdes #(
    parameter int ADDR_W = 7,
    parameter int DATA_W = 16
) (

    //Control signals that determine endpoint behaviour. These inputs are usually connected to TIE cells
    input  logic [8:0]  address, //{rsu(4b), top_bottom(1b), tile(3b), endpoint_id(1b)}
    input  logic [8:0]  bcast_address,
    input  logic        bcast_enable,

    //Slow control interface
    input  logic clk,
    input  logic rst,
    input  logic wr,
    output logic rd,

    //Register map interface
    output logic              rf_wen,
    output logic [DATA_W-1:0] rf_wdata,
    output logic [ADDR_W-1:0] rf_addr,
    input  logic [DATA_W-1:0] rf_rdata
);

  parameter int TXN_WIDTH_FIELD_HDR         = 4;
  parameter int TXN_WIDTH_FIELD_RW          = 1;
  parameter int TXN_WIDTH_FIELD_DEV_ADDR    = 9;
  parameter int TXN_WIDTH_FIELD_REG_ADDR    = ADDR_W;
  parameter int TXN_WIDTH_FIELD_DATA        = DATA_W;
  parameter int TXN_WIDTH = TXN_WIDTH_FIELD_HDR+TXN_WIDTH_FIELD_RW+TXN_WIDTH_FIELD_DEV_ADDR+TXN_WIDTH_FIELD_REG_ADDR+TXN_WIDTH_FIELD_DATA;

  parameter bit WR = 1'b0;
  parameter bit RD = 1'b1;
  parameter bit TOP = 1'b0;
  parameter bit BOT = 1'b1;
  parameter bit [TXN_WIDTH_FIELD_HDR-1:0] HDR_PATTERN = 4'b1010;

  typedef struct packed {
    logic [TXN_WIDTH_FIELD_HDR-1:0]      hdr;
    logic                                rw;
    logic [TXN_WIDTH_FIELD_DEV_ADDR-1:0] dev_addr;
    logic [TXN_WIDTH_FIELD_REG_ADDR-1:0] reg_addr;
    logic [TXN_WIDTH_FIELD_DATA-1:0]     data;
  } txn_t;

  txn_t rx, rx_next;

  //Auxially functions
  function static bit is_broadcast();
      if(bcast_enable) begin
        return (rx.dev_addr == bcast_address);
      end else begin
          return 1'b0;
      end
  endfunction

  function static bit is_valid_write();
      return ((rx.hdr === HDR_PATTERN) & (rx.rw === WR) & ((rx.dev_addr === address) | is_broadcast()));
  endfunction

  function static bit is_valid_read();
      return ((rx.hdr === HDR_PATTERN) & (rx.rw === RD) & (rx.dev_addr === address));
  endfunction

  function static bit is_valid_txn();
      return (is_valid_read() | is_valid_write());
  endfunction

  logic tx_en, tx_en_next;

  //Sequential logic
  always @(posedge clk) begin
    if (rst) begin
      rx <= {TXN_WIDTH{1'b0}};
      tx_en <= 1'b0;
    end else begin
      rx <= rx_next;
      tx_en <= tx_en_next;
    end
  end

  //Combinatorial logic
  always_comb begin
    if(is_valid_write()) begin
      rx_next       = {TXN_WIDTH{1'b0}};
      tx_en_next    = 1'b0;
    end else if(is_valid_read() & (!tx_en)) begin
      rx_next       = rx;
      rx_next.data  = rf_rdata;
      tx_en_next    = 1'b1;
    end else begin
      rx_next       = {rx[TXN_WIDTH-2:0], wr};
      tx_en_next    = tx_en ? (|rx) : 1'b0;
    end
  end

  //output assignment
  always_comb begin
    rd       = tx_en ? rx[TXN_WIDTH-1] : 1'b0;
    rf_wen   = is_valid_write();
    rf_wdata = is_valid_write() ? rx.data     : {DATA_W{1'b0}};
    rf_addr  =   is_valid_txn() ? rx.reg_addr : {ADDR_W{1'b0}};
  end

endmodule
`endif
