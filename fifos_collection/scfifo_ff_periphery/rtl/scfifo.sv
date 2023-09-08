//=============================================================================
// Title         : Single Clock Fifo 4x18
// Project       :
//=============================================================================
// File          : scfifo.sv
// Author        :
// Created       :
// Last modified : 05.09.2023
//=============================================================================
// History       : This is an attempt to triplicate FIFO
//=============================================================================

module scfifo #(
  parameter FIFO_DEPTH     = 100,  // change here the FIFO's depth
  parameter BIT_WIDTH      = 22,   // change here the bit-width of each entry in the MEM where the location data will be stored
  parameter BIT_WIDTH_CTR  = 3     // change here the bit-width of each entry in the MEM where the control data will be stored
  )
(
  // Inputs
  input                            clk,
  input                            rst_n,
  input                            sclr,
  input        [BIT_WIDTH-1:0]     wr_data_loc_in, // write input data to the MEM where the location data will be stored
  input        [BIT_WIDTH_CTR-1:0] wr_data_ctr_in, // write input data to the MEM where the control data will be stored
  input                            read_en,
  input                            write_en,

  // Outputs
  output logic [BIT_WIDTH-1:0]     rd_data_loc_out, // read output data from the MEM where the location data are stored
  output logic [BIT_WIDTH_CTR-1:0] rd_data_ctr_out, // read output data from the MEM where the control data are stored
  output logic                     empty,
  output logic                     afull,
  output logic                     full,
  output logic                     error
);

//=============================================================================
// Triplication commands
//=============================================================================
// tmrg default triplicate

// tmrg do_not_triplicate sclr
// tmrg do_not_triplicate rst_n
// tmrg do_not_triplicate wr_data_loc_in
// tmrg do_not_triplicate rd_data_loc_out

//=============================================================================
//                               Internal Signals
//=============================================================================

logic [$clog2(FIFO_DEPTH):0] status_cnt;
logic [$clog2(FIFO_DEPTH)-1:0] rd_pointer;
logic [$clog2(FIFO_DEPTH)-1:0] wr_pointer;

localparam [$clog2(FIFO_DEPTH):0] FULL_CNT  = FIFO_DEPTH;
localparam [$clog2(FIFO_DEPTH):0] AFULL_CNT = FIFO_DEPTH - 1;
localparam EMPTY_CNT = {($clog2(FIFO_DEPTH)+1){1'b0}};

//=============================================================================
// Triplication Voters
//=============================================================================
//wire rd_pointerVoted = rd_pointer;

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
  .clk(clk),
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
  .clk(clk),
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
  .clk(clk),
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

// Single Port RAM for location-related data (nono-triplicated)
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
  .CEB1(clk),
  .WEB1(!write_en),
  .REB1(read_en),
  .IO1(wr_data_loc_in),

  // Outputs
  .IO2(rd_data_loc_out)
);

// Single Port RAM for control data (triplicated)
ffbased_ram_ctrl  #(
  .FIFO_DEPTH(FIFO_DEPTH),
  .BIT_WIDTH(BIT_WIDTH_CTR)
)
SPRAM_ctr(
  // Inputs
  .rst_n(rst_n),
  .sclr(sclr),
  .A1(wr_pointer),
  .A2(rd_pointer),
  .CEB1(clk),
  .WEB1(!write_en),
  .REB1(read_en),
  .IO1(wr_data_ctr_in),

  // Outputs
  .IO2(rd_data_ctr_out)
);

endmodule
