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
**                                 header, but not a valid WRITE/READ command.  *
**                                 Support of consecutive transactions.         *                                                                       *
**  2024/01/10 Adithya Pulli     : Refactored for better readability and added  *
**                                 support for non posted writes. Also updated  *
**                                 field widths to match the latest spec        *
*********************************************************************************/
`ifndef __SLOW_CONTROL_SERDES__SV__
`define __SLOW_CONTROL_SERDES__SV__
module slow_control_serdes #(
    localparam int TXN_WIDTH_FIELD_HDR      = 4,
    localparam int TXN_WIDTH_FIELD_RW       = 2,
    localparam int TXN_WIDTH_FIELD_EP_ADDR  = 8,
    localparam int TXN_WIDTH_FIELD_REG_ADDR = 8,
    localparam int TXN_WIDTH_FIELD_REG_DATA = 16
) (

    // Control signals that determine endpoint behaviour. These inputs are usually connected to TIE cells
    input  logic [TXN_WIDTH_FIELD_EP_ADDR-1:0]  ep_address_i,
    input  logic [TXN_WIDTH_FIELD_EP_ADDR-1:0]  ep_bcast_address_i,
    input  logic                                ep_bcast_address_mask_i,
    input  logic                                ep_bcast_enable_i,

    // Slow control interface
    input  logic clk_i, // slow clock from slow_control_phy
    input  logic rst_i, // synchronous de-assertion from RST_SYNC
    input  logic wr_i,  // serial, input write data from phy
    output logic rd_o,  // serial, output read data to phy

    // Register map interface
    output logic                                rf_wen_o,   // register file write enable
    output logic [TXN_WIDTH_FIELD_REG_DATA-1:0] rf_wdata_o, // register file write data
    output logic [TXN_WIDTH_FIELD_REG_ADDR-1:0] rf_addr_o,  // register file address
    input  logic [TXN_WIDTH_FIELD_REG_DATA-1:0] rf_rdata_i  // register file read data
);

// Triplication
// tmrg default triplicate

  localparam int TXN_WIDTH = TXN_WIDTH_FIELD_HDR+TXN_WIDTH_FIELD_RW+TXN_WIDTH_FIELD_EP_ADDR+TXN_WIDTH_FIELD_REG_ADDR+TXN_WIDTH_FIELD_REG_DATA;

  localparam bit [TXN_WIDTH_FIELD_RW-1:0] WR_P          = 2'b00; //No response
  localparam bit [TXN_WIDTH_FIELD_RW-1:0] WR_NP         = 2'b01; //Send response
  localparam bit [TXN_WIDTH_FIELD_RW-1:0] RD            = 2'b10;
  localparam bit [TXN_WIDTH_FIELD_HDR-1:0] HDR_PATTERN  = 4'b1010;

  // State variables
  logic [TXN_WIDTH-1:0] sr, sr_next; //Shift register
  logic rsp, rsp_next; //this bit is asserted when SERDES is sending a response

  // Sequential logic
  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      sr    <= {TXN_WIDTH{1'b0}};
      rsp   <= 1'b0;
    end else begin
      sr    <= sr_next;
      rsp   <= rsp_next;
    end
  end

  // Auxiallary logic for better readability
  logic is_broadcast, is_valid_write, is_valid_read, is_valid_txn;
  logic [TXN_WIDTH_FIELD_HDR-1:0]       sr_hdr;
  logic [TXN_WIDTH_FIELD_RW-1:0]        sr_rw;
  logic [TXN_WIDTH_FIELD_EP_ADDR-1:0]   sr_ep_addr;
  logic [TXN_WIDTH_FIELD_REG_ADDR-1:0]  sr_reg_addr;
  logic [TXN_WIDTH_FIELD_REG_DATA-1:0]  sr_data;

  assign {sr_hdr, sr_rw, sr_ep_addr, sr_reg_addr, sr_data} = sr;
  assign is_broadcast = ep_bcast_enable_i & ((sr_ep_addr & ep_bcast_address_mask_i) === ep_bcast_address_i);
  assign is_valid_txn = is_valid_read || is_valid_write;


  // Combinatorial logic
  always_comb begin
    if((sr_hdr === HDR_PATTERN) && (rsp === 1'b0)) begin // SERDES is not busy sending a response and it noticed a header in the shift register sr
      if((sr_rw === WR_P) && ((sr_ep_addr === ep_address_i) || is_broadcast)) begin // WRITE Posted command addressed to this endpoint
        is_valid_write  = 1'b1;
        is_valid_read   = 1'b0;
        sr_next         = {TXN_WIDTH{1'b0}};
        rsp_next        = 1'b0;
      end else if ((sr_rw === WR_NP) && (sr_ep_addr === ep_address_i)) begin        // WRITE Non-Posted command addressed to this endpoint
        is_valid_write  = 1'b1;
        is_valid_read   = 1'b0;
        sr_next         = {sr_hdr, sr_rw, sr_ep_addr, sr_reg_addr, rf_rdata_i};
        rsp_next        = 1'b1;
      end else if ((sr_rw === RD) && (sr_ep_addr === ep_address_i)) begin           // READ command addressed to this endpoint
        is_valid_write  = 1'b0;
        is_valid_read   = 1'b1;
        sr_next         = {sr_hdr, sr_rw, sr_ep_addr, sr_reg_addr, rf_rdata_i};
        rsp_next        = 1'b1;
      end else begin                                                                // Valid header but a no-valid command for this endpoint
        is_valid_write  = 1'b0;
        is_valid_read   = 1'b0;
        sr_next         = {TXN_WIDTH{1'b0}};
        rsp_next        = 1'b0;
      end
    end
    else begin  // Shift data into shift register sr
      is_valid_write    = 1'b0;
      is_valid_read     = 1'b0;
      sr_next           = {sr[TXN_WIDTH-2:0], wr_i}; //always shifts in wr_i, however when (rsp == 1'b1) wr_i is expected to be 1'b0 by protocol design
      rsp_next          = rsp ? (|sr) : 1'b0; //Deassert rsp when there is nothing to send
    end
  end

  // Output assignment
  always_comb begin
    rd_o       = rsp            ? sr[TXN_WIDTH-1]    : 1'b0;
    rf_wen_o   = is_valid_write;
    rf_wdata_o = is_valid_write ? sr_data            : {TXN_WIDTH_FIELD_REG_DATA{1'b0}};
    rf_addr_o  = is_valid_txn   ? sr_reg_addr        : {TXN_WIDTH_FIELD_REG_ADDR{1'b0}};
  end

endmodule
`endif
