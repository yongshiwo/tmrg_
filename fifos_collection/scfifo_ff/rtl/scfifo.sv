//=============================================================================
// Title         : Single Clock Fifo
// Project       :
//=============================================================================
// File          : scfifo.sv
// Author        :
// Created       :
// Last modified : 14.01.2024
//=============================================================================
// History       : This is an attempt to triplicate FIFO
//=============================================================================

module scfifo #(
  parameter  FIFO_DEPTH = 160,           // change here the FIFO's depth
  parameter  BIT_WIDTH  = 17,            // change here the bit-width of each FIFO entry (word)
  parameter  AFULL_CNT  = FIFO_DEPTH - 1 // change here the counter for afull assertion
  )
(
  // Inputs
  input                        clk_t,
  input                        clk_b, //non-triplicated clock
  input                        rst_i,
  input logic  [BIT_WIDTH-1:0] data_in,
  input logic                  read_en,
  input logic                  write_en,

  // Outputs
  output logic [BIT_WIDTH-1:0] data_out,
  output logic                 empty,
  output logic                 afull,
  output logic                 full,
  output logic                 error
);

//=============================================================================
// Triplication commands
//=============================================================================
// tmrg default triplicate
// tmrg do_not_triplicate clk_b

//=============================================================================
//                               Internal Signals
//=============================================================================

logic [$clog2(FIFO_DEPTH):0] status_cnt;
logic [$clog2(FIFO_DEPTH)-1:0] rd_pointer;
logic [$clog2(FIFO_DEPTH)-1:0] wr_pointer;
logic init_wr, init_rd;

//=============================================================================
//                              Combinational logic
//=============================================================================

assign empty = &(~status_cnt);
assign afull = (status_cnt >= AFULL_CNT);
assign full = (status_cnt == (FIFO_DEPTH));
assign error = (read_en && (status_cnt == {($clog2(FIFO_DEPTH)+1){1'b0}})) || (write_en && (status_cnt == (FIFO_DEPTH)));
assign init_wr = (!error && (wr_pointer == (FIFO_DEPTH-1))?1'b1:1'b0);
assign init_rd = (!error && (rd_pointer == (FIFO_DEPTH-1))?1'b1:1'b0);

//=============================================================================
//                              Internal Modules
//=============================================================================

// Pointer to the memory address to be read
counter #(
  .FIFO_DEPTH(FIFO_DEPTH),
  .DATAWIDTH($clog2(FIFO_DEPTH))
)
read_ptr(
  // Inputs
  .clk(clk_t),
  .rst(rst_i),
  .down(1'b0),
  .up(read_en && !error),
  .init_reg(init_rd),
  .set_value('0),

  // Outputs
  .counter_out(rd_pointer)
);

// Pointer to the memory address to be written
counter #(
  .FIFO_DEPTH(FIFO_DEPTH),
  .DATAWIDTH($clog2(FIFO_DEPTH))
)
write_ptr(
  // Inputs
  .clk(clk_t),
  .rst(rst_i),
  .down(1'b0),
  .up(write_en && !error),
  .init_reg(init_wr),
  .set_value('0),

  // Outputs
  .counter_out(wr_pointer)
);

// Counter of the number of words written into the FIFO and not read
counter #(
  .CYCLIC(0),
  .FIFO_DEPTH(FIFO_DEPTH+1),
  .DATAWIDTH($clog2(FIFO_DEPTH)+1)
)
fifo_statuscnt(
  // Inputs
  .clk(clk_t),
  .rst(rst_i),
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
  .A1(wr_pointer),
  .A2(rd_pointer),
  .CEB1(clk_b),
  .WEB1(write_en),
  .IO1(data_in),

  // Outputs
  .IO2(data_out)
);

endmodule
