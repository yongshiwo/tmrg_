//=============================================================================
// Title         : Single Clock Fifo 4x18
// Project       :
//=============================================================================
// File          : scfifo.sv
// Author        :
// Created       :
// Last modified : 30.08.2023
//=============================================================================
//
//=============================================================================

module scfifo #(
  parameter FIFO_DEPTH = 128, // change here the FIFO's depth
  parameter BIT_WIDTH  = 22   // change here the bit-width of each FIFO entry (word)
  )
(
  // Inputs
  input                    clk_t,
  input                    clk_b,
  input                    rst_n,
  input                    sclr,
  input [BIT_WIDTH-1:0]    data_in,
  input                    read_en,
  input                    write_en,

  // Outputs
  output logic [BIT_WIDTH-1:0] data_out,
  output logic                 empty,
  output logic                 afull,
  output logic                 full,
  output logic                 error
);

// Triplication
// Add here tmrg command
// tmrg default triplicate
// tmrg do_not_triplicate clk_b

//=============================================================================
//                               Internal Signals
//=============================================================================

logic [$clog2(FIFO_DEPTH):0] status_cnt;
logic [$clog2(FIFO_DEPTH)-1:0] rd_pointer;
logic [$clog2(FIFO_DEPTH)-1:0] wr_pointer;

localparam [$clog2(FIFO_DEPTH):0] FULL_CNT  = FIFO_DEPTH;
localparam [$clog2(FIFO_DEPTH):0] AFULL_CNT = FIFO_DEPTH -2;

localparam EMPTY_CNT = {($clog2(FIFO_DEPTH)+1){1'b0}};

//=============================================================================
//                              Combinational logic
//=============================================================================

assign empty = &(~status_cnt);
assign afull = (status_cnt >= AFULL_CNT);
assign full = (status_cnt == FULL_CNT);
assign error = (read_en && (status_cnt == EMPTY_CNT)) || (write_en && (status_cnt == FULL_CNT));

//=============================================================================
//                              Internal Modules
//=============================================================================

// Pointer to the memory address to be read
counter #(
  .DATAWIDTH($clog2(FIFO_DEPTH)),
  .FIFO_DEPTH(FIFO_DEPTH)
)
read_ptr(
  // Inputs
  .clk(clk_t),
  .rst_n(rst_n),
  .sclr(sclr),
  .sset(1'b0),
  .down(1'b0),
  .up(read_en && !error),
  .init_reg(!error && full),
  .set_value('0),

  // Outputs
  .counter_out(rd_pointer)
);

// Pointer to the memory address to be written
counter #(
  .DATAWIDTH($clog2(FIFO_DEPTH)),
  .FIFO_DEPTH(FIFO_DEPTH)
)
write_ptr(
  // Inputs
  .clk(clk_t),
  .rst_n(rst_n),
  .sclr(sclr),
  .sset(1'b0),
  .down(1'b0),
  .up(write_en && !error),
  .init_reg(empty && !error),
  .set_value('0),

  // Outputs
  .counter_out(wr_pointer)
);

// Counter of the number of words written into the FIFO and not read
counter #(
  .CYCLIC(0),
  .DATAWIDTH($clog2(FIFO_DEPTH)+1),
  .FIFO_DEPTH(FIFO_DEPTH)
)
fifo_statuscnt(
  // Inputs
  .clk(clk_t),
  .rst_n(rst_n),
  .sclr(sclr),
  .sset(1'b0),
  .down(read_en && !error),
  .up(write_en && !error),
  .init_reg(1'b0),
  .set_value('0),

  // Outputs
  .counter_out(status_cnt)
);

// Single Port RAM
ffbased_ram  #(
  .FIFO_DEPTH(FIFO_DEPTH),
  .BIT_WIDTH(BIT_WIDTH)
)
SPRAM(
  // Inputs
  .rst_n(rst_n),
  .sclr(sclr),
  .A1(wr_pointer),
  .A2(rd_pointer),
  .CEB1(clk_b),
  .WEB1(!write_en),
  .REB1(read_en),
  .IO1(data_in),

  // Outputs
  .IO2(data_out)
);

endmodule
