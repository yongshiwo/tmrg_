// ================================================================ Header begin
// Copyright (c) 2023 Nikhef - Dutch National Institute for Subatomic Physics.
// All rights reserved
// -----------------------------------------------------------------------------
// FILE NAME         : ni_stream_afifo_m.v
// DEVELOPERs        : Arseniy Vitkovskiy
//                     Vladimir Gromov
// DEVELOPER'S EMAIL : arseniyv@nikhef.nl
// DEPARTMENT        : Electronics Technology
// -----------------------------------------------------------------------------
// REVISION HISTORY
// VERSION  DATE        AUTHOR              DESCRIPTION
// 1.00     2023-09-07  Arseniy Vitkovskiy  Initial version
// 2.00     2023-10-11  Arseniy Vitkovskiy  - Removed One-hot pointers encoding
//                                          option.
// -----------------------------------------------------------------------------
// TITLE       : Stream asynchronous FIFO
// DESCRIPTION : The FIFO provides continuous data stream between two clock
//               domains. It is designed for the case when:
//               - read clock is twice the write clock frequency
//               - read data width is half the write data width
// CONSTRAINTS : Requirements:
//               - set_max_delay -from memory_r -to rdata_r clk_r_period
//               - set_max_delay -from en_r -to en_sync_u.level_out_reg[0] clk_r_period
// LANGUAGE    : Verilog IEEE 1364-2005
// -----------------------------------------------------------------------------
// STATUS      :                           (Development/Verified/Silicon proven)
// ================================================================== Header end

//`ifndef NI_STREAM_AFIFO
//`define NI_STREAM_AFIFO

module ni_stream_afifo_m #(
  parameter WDATA_WIDTH_P = 32,                                                  // Write data width
  // Do not change parameters below:
  parameter RDATA_WIDTH_P = WDATA_WIDTH_P/2                                      // Read data width is half the write data width
)(
  // Write interface
  input                      clk_w_i,                                            // Write clock (half the read clock frequency)
  input                      rst_w_i,                                            // Async set, sync release reset signal (active low)
  input                      en_i,                                               // Enable signal (active high)
  input  [WDATA_WIDTH_P-1:0] wdata_i,                                            // Write data (two times wider than read data)
  // Read interface
  input                      clk_r_i,                                            // Read clock (two times faster than write clock)
  input                      rst_r_i,                                            // Async set, sync release reset signal (active low)
  output [RDATA_WIDTH_P-1:0] rdata_o                                             // Read data (half the write data width)
);

  // verilog_lint: waive-start parameter-name-style
  localparam FIFO_DEPTH_LP = 4;
  localparam FIFO_WADDR_WIDTH_LP = $clog2(FIFO_DEPTH_LP);
  localparam FIFO_RADDR_WIDTH_LP = $clog2(2*FIFO_DEPTH_LP);
  localparam [FIFO_WADDR_WIDTH_LP-1:0] WSEL_INIT_LP = 2;
  localparam [FIFO_RADDR_WIDTH_LP:0] RSEL_INIT_LP = 0;
  // verilog_lint: waive-stop parameter-name-style
  // ---------------------------------------------------------------------------
  // Initial values of the select signals along with synchronization stages
  // determine the number of clk_r_i clock cycles between write and read operations
  // ---------------------------------------------------------------------------
  // Write select as binary counter
  reg  [FIFO_WADDR_WIDTH_LP-1:0] wsel_r;
  wire [FIFO_WADDR_WIDTH_LP-1:0] wsel_next_w;

  // Read select as binary counter
  reg    [FIFO_RADDR_WIDTH_LP-1:0] rsel_r;
  wire   [FIFO_RADDR_WIDTH_LP-1:0] rsel_next_w;
  // ---------------------------------------------------------------------------

  // verilog_lint: waive unpacked-dimensions-range-ordering
  reg [WDATA_WIDTH_P-1:0] memory_r [0:FIFO_DEPTH_LP-1];
  reg [RDATA_WIDTH_P-1:0] rdata_r, rdata_next_r;
  reg                     en_r;

  // Register the enable signal for further synchronization
  always @(posedge clk_w_i or `GD_RST_FEDGE_C(rst_w_i)) begin: en_reg
    if (`GD_RST_ACTIVE_C(rst_w_i)) begin
      en_r <= 1'b0;
    end
    else begin
      en_r <= en_i;
    end
  end

  // ---------------------------------------------------------------------------
  // Write select
  // ---------------------------------------------------------------------------
  // Binary counter implementation
  assign wsel_next_w = wsel_r + en_r;

  always @(posedge clk_w_i or `GD_RST_FEDGE_C(rst_w_i)) begin: wsel_count_reg
    if (`GD_RST_ACTIVE_C(rst_w_i)) begin
      wsel_r <= WSEL_INIT_LP;
    end
    else begin
      wsel_r <= wsel_next_w;
    end
  end

  // ---------------------------------------------------------------------------
  // Memory (in clk_w_i clock domain)
  // ---------------------------------------------------------------------------
  genvar i;
  generate
    for (i = 0; i < FIFO_DEPTH_LP; i = i + 1) begin: g_mem_word_l
      always @(posedge clk_w_i or `GD_RST_FEDGE_C(rst_w_i)) begin: mem_word_reg
        if (`GD_RST_ACTIVE_C(rst_w_i)) begin
          memory_r[i] <= {WDATA_WIDTH_P{1'b0}};
        end
        // Binary counter implementation
        else if (wsel_r[FIFO_WADDR_WIDTH_LP-1:0] == i) begin
          memory_r[i] <= wdata_i;
        end
      end
    end
  endgenerate

  // ---------------------------------------------------------------------------
  // Write/read clock domain crossing syncronizers
  // ---------------------------------------------------------------------------
  ni_sync_l2l_m #(
    .TECH_LIB_VEND_P ("BEHAVIORAL"),
    .SYNC_STAGES_P   (2),
    .SYNC_ALEVEL_P   (1'b1)
  )
  en_sync_u(
    .clk_i       (clk_r_i),
    .rst_i       (rst_r_i),
    .level_in_i  (en_r),
    .level_out_o (en_sync_w)
  );
  // ---------------------------------------------------------------------------
  // Read select
  // ---------------------------------------------------------------------------
  // Binary counter implementation
  assign rsel_next_w = rsel_r + en_sync_w;

  always @(posedge clk_r_i or `GD_RST_FEDGE_C(rst_r_i)) begin: rsel_count_reg
    if (`GD_RST_ACTIVE_C(rst_r_i)) begin
      rsel_r <= RSEL_INIT_LP;
    end
    else begin
      rsel_r <= rsel_next_w;
    end
  end

  // ---------------------------------------------------------------------------
  // Read MUX
  // ---------------------------------------------------------------------------
  always @* begin: read_mux
    // Binary counter implementation
    rdata_next_r = memory_r[rsel_r[FIFO_RADDR_WIDTH_LP-1:1]][rsel_r[0]*RDATA_WIDTH_P +: RDATA_WIDTH_P];
  end

  // ---------------------------------------------------------------------------
  // Readout register
  // ---------------------------------------------------------------------------
  always @(posedge clk_r_i or `GD_RST_FEDGE_C(rst_r_i)) begin: readout_reg
    if (`GD_RST_ACTIVE_C(rst_r_i)) begin
      rdata_r <= RSEL_INIT_LP;
    end
    else begin
      rdata_r <= rdata_next_r;
    end
  end

  assign rdata_o = rdata_r;

endmodule

//`endif // NI_STREAM_AFIFO

// ================================================================ Footer begin
// END OF FILE
// ================================================================== Footer end
