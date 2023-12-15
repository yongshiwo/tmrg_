/********************************************************************************
**  MOSAIX                                                                      *
**  Copyright (C) 2023 MOSAIX design team, CERN                                 *
**  www.cern.ch/mosaix                                                          *
**                                                                              *
**  History:                                                                    *
**  2023/08/16 Adithya Pulli     : Created                                      *
**  2023/08/29 Ioannis Tsiokanos : Modified to render the code compatible       *
**                                 with triplication tool (tmrg tool)           *
**  2023/11/23 Ioannis Tsiokanos : Reset shift register when there is a valid   *
**                                 header, but not a valid WRITE/READ command. *
**                                 Support of consecutive transactions.         *                                                                       *
*********************************************************************************/
`ifndef __SLOW_CONTROL_SERDES__SV__
`define __SLOW_CONTROL_SERDES__SV__
module slow_control_serdes #(
    parameter   ADDR_W = 7,
    parameter   DATA_W = 16
) (

    // Control signals that determine endpoint behaviour. These inputs are usually connected to TIE cells
    input  logic [8:0]  address_i, //{rsu(4b), top_bottom(1b), tile(3b), endpoint_id(1b)}
    input  logic [8:0]  bcast_address_i,
    input  logic        bcast_enable_i,

    // Slow control interface
    input  logic clk_i, // slow clock from slow_control_phy
    input  logic rst_i, // synchronous de-assertion from RST_SYNC
    input  logic wr_i,  // serial, input write data from phy
    output logic rd_o,  // serial, output read data to phy

    // Register map interface
    output logic              rf_wen_o,   // register file write enable
    output logic [DATA_W-1:0] rf_wdata_o, // register file write data
    output logic [ADDR_W-1:0] rf_addr_o,  // register file address
    input  logic [DATA_W-1:0] rf_rdata_i  // register file read data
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
  logic tx_en, tx_en_next;

  // Auxiliary signals to verify a valid transaction
  logic is_broadcast, is_valid_write, is_valid_read, is_valid_txn, is_valid_hdr;

  always_comb begin
      if(bcast_enable_i) begin
        is_broadcast = (rx_dev_addr == bcast_address_i);
      end
      else begin
        is_broadcast = 1'b0;
      end
  end

  assign is_valid_txn = is_valid_read || is_valid_write;

  assign is_valid_hdr = rx_hdr == HDR_PATTERN ? 1'b1: 1'b0;

  // Sequential logic
  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      rx_hdr      <= {TXN_WIDTH_FIELD_HDR{1'b0}};
      rx_rw       <= 1'b0;
      rx_dev_addr <= {TXN_WIDTH_FIELD_DEV_ADDR{1'b0}};
      rx_reg_addr <= {TXN_WIDTH_FIELD_REG_ADDR{1'b0}};
      rx_data     <= {TXN_WIDTH_FIELD_DATA{1'b0}};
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

  // Combinatorial logic
  always_comb begin
    if(is_valid_hdr && (!tx_en)) begin
      if((rx_rw == WR) && ((rx_dev_addr == address_i) || is_broadcast)) begin  // WRITE transaction
        is_valid_write   = 1'b1;
        is_valid_read    = 1'b0;
        rx_next_hdr      = {TXN_WIDTH_FIELD_HDR{1'b0}};
        rx_next_rw       = 1'b0;
        rx_next_dev_addr = {TXN_WIDTH_FIELD_DEV_ADDR{1'b0}};
        rx_next_reg_addr = {TXN_WIDTH_FIELD_REG_ADDR{1'b0}};
        rx_next_data     = {{TXN_WIDTH_FIELD_DATA-1{1'b0}},wr_i};
        tx_en_next       = 1'b0;
      end
      else if ((rx_rw == RD) && (rx_dev_addr == address_i)) begin // READ transaction
        is_valid_write  = 1'b0;
        is_valid_read   = 1'b1;
        if (!tx_en) begin
          rx_next_hdr      = rx_hdr;
          rx_next_rw       = rx_rw;
          rx_next_dev_addr = rx_dev_addr;
          rx_next_reg_addr = rx_reg_addr;
          rx_next_data  = rf_rdata_i;
          tx_en_next    = 1'b1;
        end
        else begin
          rx_next_hdr      = rx[TXN_WIDTH-2:(TXN_WIDTH-1-TXN_WIDTH_FIELD_HDR)];
          rx_next_rw       = rx[TXN_WIDTH-2-TXN_WIDTH_FIELD_HDR];
          rx_next_dev_addr = rx[(TXN_WIDTH-3-TXN_WIDTH_FIELD_HDR):(TXN_WIDTH-2-TXN_WIDTH_FIELD_HDR-TXN_WIDTH_FIELD_DEV_ADDR)];
          rx_next_reg_addr = rx[(TXN_WIDTH-3-TXN_WIDTH_FIELD_HDR-TXN_WIDTH_FIELD_DEV_ADDR):(TXN_WIDTH-2-TXN_WIDTH_FIELD_HDR-TXN_WIDTH_FIELD_DEV_ADDR-TXN_WIDTH_FIELD_REG_ADDR)];
          rx_next_data     = {rx[(TXN_WIDTH-3-TXN_WIDTH_FIELD_HDR-TXN_WIDTH_FIELD_DEV_ADDR-TXN_WIDTH_FIELD_REG_ADDR):0],wr_i};
          tx_en_next       = tx_en ? (|rx) : 1'b0;
        end
      end
      else begin  // Valid header but a no-valid WRITE/READ command -> reset
        is_valid_write  = 1'b0;
        is_valid_read   = 1'b0;
        rx_next_hdr      = {TXN_WIDTH_FIELD_HDR{1'b0}};
        rx_next_rw       = 1'b0;
        rx_next_dev_addr = {TXN_WIDTH_FIELD_DEV_ADDR{1'b0}};
        rx_next_reg_addr = {TXN_WIDTH_FIELD_REG_ADDR{1'b0}};
        rx_next_data     = {{TXN_WIDTH_FIELD_DATA-1{1'b0}},wr_i};
        tx_en_next       = 1'b0;
      end
    end
    else begin  // No WRITE/READ commands
      is_valid_write  = 1'b0;
      is_valid_read   = 1'b0;
      rx_next_hdr      = rx[TXN_WIDTH-2:(TXN_WIDTH-1-TXN_WIDTH_FIELD_HDR)];
      rx_next_rw       = rx[TXN_WIDTH-2-TXN_WIDTH_FIELD_HDR];
      rx_next_dev_addr = rx[(TXN_WIDTH-3-TXN_WIDTH_FIELD_HDR):(TXN_WIDTH-2-TXN_WIDTH_FIELD_HDR-TXN_WIDTH_FIELD_DEV_ADDR)];
      rx_next_reg_addr = rx[(TXN_WIDTH-3-TXN_WIDTH_FIELD_HDR-TXN_WIDTH_FIELD_DEV_ADDR):(TXN_WIDTH-2-TXN_WIDTH_FIELD_HDR-TXN_WIDTH_FIELD_DEV_ADDR-TXN_WIDTH_FIELD_REG_ADDR)];
      rx_next_data     = {rx[(TXN_WIDTH-3-TXN_WIDTH_FIELD_HDR-TXN_WIDTH_FIELD_DEV_ADDR-TXN_WIDTH_FIELD_REG_ADDR):0],wr_i};
      tx_en_next       = tx_en ? (|rx) : 1'b0;
    end
  end

  // Output assignment
  always_comb begin
    rd_o       = tx_en          ? rx[TXN_WIDTH-1]    : 1'b0;
    rf_wen_o   = is_valid_write;
    rf_wdata_o = is_valid_write ? rx_data            : {DATA_W{1'b0}};
    rf_addr_o  = is_valid_txn   ? rx_reg_addr        :
                 tx_en          ? rf_addr_o          : {ADDR_W{1'b0}};
  end

endmodule
`endif
