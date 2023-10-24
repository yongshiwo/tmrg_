module clk_gate_cell (
    input  wire clk_i,
    input  wire en_i,
    output wire clkg_o
);

  reg enable_flop;

  always @(negedge clk_i) begin
    enable_flop <= #1 en_i;
  end
  assign clkg_o = clk_i & enable_flop;

endmodule
