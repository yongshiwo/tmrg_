
module clock_manager (
    input wire clk_i,  // 320 MHz
    output wire clk20timeout_o,
    output wire clk40fsm_o,
    output wire clk40_o,
    output wire clk80_o,
    output wire clk160_o,
    output wire clk320_o
);

  reg [3:0] cnt;

  // synopsys translate_off
  initial begin
    cnt = $urandom();
  end
  // synopsys translate_on


  always @(posedge clk_i) begin
    cnt <= #1 cnt - 4'd1;
  end

  assign clk320_o = !clk_i;
  assign clk160_o = !cnt[0];
  assign clk80_o = !cnt[1];
  assign clk40_o = !cnt[2];
  assign clk40fsm_o = !cnt[2];
  assign clk20timeout_o = !cnt[3];
endmodule
