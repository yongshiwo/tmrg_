//=============================================================================
// Title         : flip-flop based_ram
// Project       :
//=============================================================================
// File          : ffbased_ram.sv
// Author        :
// Created       :
// Last modified : 30.08.2023
//=============================================================================

module ffbased_ram #(
    // Parameters
    parameter FIFO_DEPTH = 3,
    parameter BIT_WIDTH = 3
) (
    // Inputs
    input rst_n,
    input sclr,
    input [$clog2(FIFO_DEPTH) - 1:0] A1,
    input [$clog2(FIFO_DEPTH) - 1:0] A2,
    input CEB1,
    input [BIT_WIDTH - 1:0] IO1,
    input WEB1,
    input REB1,

    // Outputs
    output [BIT_WIDTH - 1:0] IO2
);

//=============================================================================
// Triplication commands
//=============================================================================
// tmrg default do_not_triplicate
// tmrg triplicate del_wraccess
// tmrg triplicate del_wraccessVoted
// tmrg triplicate wr_access
// tmrg triplicate wr_addr
// tmrg triplicate wr_addrVoted
// tmrg triplicate CEB1
// tmrg triplicate CEB1Voted
// tmrg triplicate WEB1
// tmrg triplicate REB1
// tmrg triplicate A1
// tmrg triplicate A2
// tmrg triplicate A2Voted


  //=============================================================================
  //                             Internal Signals
  //=============================================================================

  genvar i;

  logic [BIT_WIDTH -1:0] mem_out[FIFO_DEPTH - 1:0];
  logic [FIFO_DEPTH - 1:0] clkmem_gated;
  logic del_wraccess;
  logic wr_access;
  logic [$clog2(FIFO_DEPTH) - 1:0] wr_addr;

  // Voters for trpilication
  wire [$clog2(FIFO_DEPTH) - 1:0] wr_addrVoted        = wr_addr;
  wire                            del_wraccessVoted   = del_wraccess;
  wire                            CEB1Voted           = CEB1;
  wire [$clog2(FIFO_DEPTH) - 1:0] A2Voted             = A2;


  //=============================================================================
  //                            Combinational Logic
  //=============================================================================

  assign wr_access = !WEB1;
  assign IO2 = mem_out[A2Voted];

  //=============================================================================
  //                               Internal Modules
  //=============================================================================

  // generates RAM bits
  generate
    for (i = 0; i < FIFO_DEPTH; i = i + 1) begin
      ////clock gating using an available clock gating cell
      //S2CGCLRD4 CG_preserve (
      //  .CK (CEB1),
      //  .E  ((wr_addr == i) && del_wraccess),
      //  .GCK(clkmem_gated[i])
      //);
      //clock gating using rtl logic
      assign clkmem_gated[i] = (wr_addrVoted == i)?del_wraccessVoted && CEB1Voted:0;
      always @(posedge clkmem_gated[i]) begin
        mem_out[i] <= IO1;
      end
    end
  endgenerate

  // register for clock gating
  register #(
      .DATAWIDTH(1)
  ) gating_ff (
      //inputs
      .clk(!CEB1),
      .rst_n(rst_n),
      .sclr(sclr),
      .sload(1'b1),
      .data_in(wr_access),

      //outputs
      .data_out (del_wraccess)
  );

  // register for address bits
  register #(
      .DATAWIDTH($clog2(FIFO_DEPTH))
  ) wraddr_reg (
      .clk(!CEB1),
      .rst_n(rst_n),
      .sclr(sclr),
      .sload(1'b1),
      .data_in(A1),

      // Outputs
      .data_out (wr_addr)
  );

endmodule
