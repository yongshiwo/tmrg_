/*******************************************************************************
**  MOSAIX                                                                     *
**  Copyright (C) 2023 MOSAIX design team, CERN                                *
**  www.cern.ch/mosaix                                                         *
**                                                                             *
**  History:                                                                   *
**  2023/08/16 Adithya Pulli     : Created                                     *
**  2023/08/29 Ioannis Tsiokanos : Modified to render the code compatible      *
**                                 with triplication tool (tmrg tool)          *
**                                                                             *
********************************************************************************/
`ifndef __SLOW_CONTROL_SERDES__SV__
`define __SLOW_CONTROL_SERDES__SV__
module slow_control_serdes #(
    parameter   ADDR_W = 7,
    parameter   DATA_W = 16
) (

    //Control signals that determine endpoint behaviour. These inputs are usually connected to TIE cells
    input  logic [8:0]  address, //{rsu(4b), top_bottom(1b), tile(3b), endpoint_id(1b)}
    input  logic [8:0]  bcast_address,
    input  logic        bcast_enable,

    //Slow control interface
    input  logic clk, // slow clock from slow_control_phy
    input  logic rst, // syncronous de-assertion from RST_SYNC
    input  logic wr,
    output logic rd,

    //Register map interface
    output logic              rf_wen,
    output logic [DATA_W-1:0] rf_wdata,
    output logic [ADDR_W-1:0] rf_addr,
    input  logic [DATA_W-1:0] rf_rdata
);

// Triplication
// tmrg default triplicate

  parameter int TXN_WIDTH_FIELD_HDR         = 4;
  parameter int TXN_WIDTH_FIELD_RW          = 1;
  parameter int TXN_WIDTH_FIELD_DEV_ADDR    = 9;
  parameter int TXN_WIDTH_FIELD_REG_ADDR    = ADDR_W;
  parameter int TXN_WIDTH_FIELD_DATA        = DATA_W;
  parameter int TXN_WIDTH = TXN_WIDTH_FIELD_HDR+TXN_WIDTH_FIELD_RW+TXN_WIDTH_FIELD_DEV_ADDR+TXN_WIDTH_FIELD_REG_ADDR+TXN_WIDTH_FIELD_DATA;

  parameter bit WR                                    = 1'b0;
  parameter bit RD                                    = 1'b1;
  parameter bit TOP                                   = 1'b0;
  parameter bit BOT                                   = 1'b1;
  parameter bit [TXN_WIDTH_FIELD_HDR-1:0] HDR_PATTERN = 4'b1010;

  logic [TXN_WIDTH_FIELD_HDR-1:0]      rx_hdr,      rx_next_hdr;
  logic                                rx_rw,       rx_next_rw;
  logic [TXN_WIDTH_FIELD_DEV_ADDR-1:0] rx_dev_addr, rx_next_dev_addr;
  logic [TXN_WIDTH_FIELD_REG_ADDR-1:0] rx_reg_addr, rx_next_reg_addr;
  logic [TXN_WIDTH_FIELD_DATA-1:0]     rx_data,     rx_next_data;

  //auxiliary signals to verify a valid transaction
  logic is_broadcast, is_valid_write,is_valid_read, is_valid_txn;

  always_comb begin
      if(bcast_enable) begin
        is_broadcast = (rx_dev_addr == bcast_address);
      end
      else begin
        is_broadcast = 1'b0;
      end
  end

  assign is_valid_write = ((rx_hdr == HDR_PATTERN) && (rx_rw == WR) && ((rx_dev_addr == address) || is_broadcast))?1'b1:1'b0;

  assign is_valid_read = ((rx_hdr == HDR_PATTERN) && (rx_rw == RD) && (rx_dev_addr == address))?1'b1:1'b0;

  assign is_valid_txn = is_valid_read || is_valid_write;

  logic tx_en, tx_en_next;

  //Sequential logic
  always @(posedge clk or posedge rst) begin
    if (rst) begin
      rx_hdr      <= {TXN_WIDTH_FIELD_HDR{1'b0}};
      rx_rw       <= 1'b0;
      rx_dev_addr <= {TXN_WIDTH_FIELD_DEV_ADDR{1'b0}};
      rx_reg_addr <= {TXN_WIDTH_FIELD_REG_ADDR{1'b0}};
      rx_data     <= 1'b0;
      tx_en       <= 1'b0;
    end else begin
      rx_hdr      <= rx_next_hdr;
      rx_rw       <= rx_next_rw;
      rx_dev_addr <= rx_next_dev_addr;
      rx_reg_addr <= rx_next_reg_addr;
      rx_data     <= rx_next_data;
      tx_en       <= tx_en_next;
    end
  end

  logic [TXN_WIDTH-1:0] rx;
  assign rx = {rx_hdr,rx_rw,rx_dev_addr,rx_reg_addr,rx_data};

  //Combinatorial logic
  always_comb begin
      if(is_valid_write) begin
      rx_next_hdr      = {TXN_WIDTH_FIELD_HDR{1'b0}};
      rx_next_rw       = 1'b0;
      rx_next_dev_addr = {TXN_WIDTH_FIELD_DEV_ADDR{1'b0}};
      rx_next_reg_addr = {TXN_WIDTH_FIELD_REG_ADDR{1'b0}};
      rx_next_data     = 1'b0;
      tx_en_next       = 1'b0;
    end else if(is_valid_read && (!tx_en)) begin
      rx_next_hdr      = rx_hdr;
      rx_next_rw       = rx_rw;
      rx_next_dev_addr = rx_dev_addr;
      rx_next_reg_addr = rx_reg_addr;
      rx_next_data  = rf_rdata;
      tx_en_next    = 1'b1;
    end else begin
      rx_next_hdr      = rx[TXN_WIDTH-2:(TXN_WIDTH-1-TXN_WIDTH_FIELD_HDR)];
      rx_next_rw       = rx[TXN_WIDTH-2-TXN_WIDTH_FIELD_HDR];
      rx_next_dev_addr = rx[(TXN_WIDTH-3-TXN_WIDTH_FIELD_HDR):(TXN_WIDTH-2-TXN_WIDTH_FIELD_HDR-TXN_WIDTH_FIELD_DEV_ADDR)];
      rx_next_reg_addr = rx[(TXN_WIDTH-3-TXN_WIDTH_FIELD_HDR-TXN_WIDTH_FIELD_DEV_ADDR):(TXN_WIDTH-2-TXN_WIDTH_FIELD_HDR-TXN_WIDTH_FIELD_DEV_ADDR-TXN_WIDTH_FIELD_REG_ADDR)];
      rx_next_data     = {rx[(TXN_WIDTH-3-TXN_WIDTH_FIELD_HDR-TXN_WIDTH_FIELD_DEV_ADDR-TXN_WIDTH_FIELD_REG_ADDR):0],wr};
      tx_en_next       = tx_en ? (|rx) : 1'b0;
    end
  end

  //output assignment
  always_comb begin
    rd       = tx_en ? rx[TXN_WIDTH-1] : 1'b0;
    rf_wen   = is_valid_write;
    rf_wdata = is_valid_write ? rx_data     : {DATA_W{1'b0}};
    rf_addr  =   is_valid_txn ? rx_reg_addr : {ADDR_W{1'b0}};
  end

endmodule
`endif
