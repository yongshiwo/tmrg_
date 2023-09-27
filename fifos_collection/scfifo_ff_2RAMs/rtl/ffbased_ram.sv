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
    parameter [9:0] FIFO_DEPTH = 3,
    parameter [9:0] BIT_WIDTH = 3,
    parameter [9:0] BIT_WIDTH_CTR = 3
) (
    // Inputs
    input rst_n,
    input [$clog2(FIFO_DEPTH) - 1:0] A1,
    input [$clog2(FIFO_DEPTH) - 1:0] A2,
    input CEB1,
    input CEB2,
    input [BIT_WIDTH - 1:0] IO1,
    input [BIT_WIDTH_CTR - 1:0] IO1_ctr,
    input WEB1,
    input REB1,

    // Outputs
    output [BIT_WIDTH - 1:0] IO2,
    output [BIT_WIDTH_CTR - 1:0] IO2_ctr
);

  //=============================================================================
  // Triplication commands
  //=============================================================================
  // tmrg default triplicate
  // tmrg do_not_triplicate CEB1
  // tmrg do_not_triplicate clkmem_gated
  // tmrg do_not_triplicate mem_out
  // tmrg do_not_triplicate IO2
  // tmrg do_not_triplicate IO1
  //=============================================================================
  //                             Internal Signals
  //=============================================================================

  genvar i;

  logic [BIT_WIDTH -1:0] mem_out[FIFO_DEPTH - 1:0];
  logic [FIFO_DEPTH - 1:0] clkmem_gated;
  logic del_wraccess;
  logic wr_access;
  logic [$clog2(FIFO_DEPTH) - 1:0] wr_addr;

  //=============================================================================
  //                            Combinational Logic
  //=============================================================================

  assign wr_access = !WEB1;
  assign IO2 = mem_out[A2];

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
      assign clkmem_gated[i] = (wr_addr == i)?del_wraccess && CEB1:0;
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
      .clk(!CEB2),
      .rst_n(rst_n),
      .sload(1'b1),
      .data_in(wr_access),

      //outputs
      .data_out (del_wraccess)
  );

  // register for address bits
  register #(
      .DATAWIDTH($clog2(FIFO_DEPTH))
  ) wraddr_reg (
      .clk(!CEB2),
      .rst_n(rst_n),
      .sload(1'b1),
      .data_in(A1),

      // Outputs
      .data_out (wr_addr)
  );

// RAM for control data (triplicated)
ffbased_ram_ctr_2 #(
  .FIFO_DEPTH(FIFO_DEPTH),
  .BIT_WIDTH_CTR(BIT_WIDTH_CTR)
)
SPRAM_ctr(
  // Inputs
  .A2(A2),
  .CEB1(CEB2),
  .IO1(IO1_ctr),
  .del_wraccess(del_wraccess),
  .wr_addr(wr_addr),

    // Outputs
  .IO2(IO2_ctr)

);

endmodule
