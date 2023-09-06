/*******************************************************************************
// GWT-PSI serializer block provided by NIKHEF
//    - serializer
**                                                                             *
**                                                                             *
**  History:                                                                   *
**  Nikhef    : Created                                                        *
**  2023/09/05 Piotr Dorosz    : adapted for synthesis                         *
**                                                                             *
********************************************************************************/
`timescale 1fs/1fs

module GWTSerializer (data_in_pos, data_in_neg, clk, data_out, fast_clk);
input [7:0] data_in_pos, data_in_neg;
input clk, fast_clk ;
output data_out;
reg  [15:0] clk_phase;
wire [15:0] sel ;

    integer i;
    always @(posedge fast_clk) begin
        clk_phase[0] <= #1 clk;
        for (i = 0; i < 15; i = i + 1) begin
        clk_phase[i+1] <= #1 clk_phase[i];
        end
    end


    assign sel[0] = clk_phase[15] & !clk_phase[0];
    assign sel[1] = clk_phase[0]  & !clk_phase[1];
    assign sel[2] = clk_phase[1]  & !clk_phase[2];
    assign sel[3] = clk_phase[2]  & !clk_phase[3];
    assign sel[4] = clk_phase[3]  & !clk_phase[4];
    assign sel[5] = clk_phase[4]  & !clk_phase[5];
    assign sel[6] = clk_phase[5]  & !clk_phase[6];
    assign sel[7] = clk_phase[6]  & !clk_phase[7];
    assign sel[8] = clk_phase[7]  & !clk_phase[8];
    assign sel[9] = clk_phase[8]  & !clk_phase[9];
    assign sel[10]= clk_phase[9]  & !clk_phase[10];
    assign sel[11]= clk_phase[10] & !clk_phase[11];
    assign sel[12]= clk_phase[11] & !clk_phase[12];
    assign sel[13]= clk_phase[12] & !clk_phase[13];
    assign sel[14]= clk_phase[13] & !clk_phase[14];
    assign sel[15]= clk_phase[14] & !clk_phase[15];


Mux16_1  mux_0 (.in_pos (data_in_pos), .in_neg (data_in_neg), .sel(sel), .out(data_out));


endmodule: GWTSerializer




module Mux16_1 (in_pos, in_neg, sel, out);
input  [7:0] in_pos, in_neg;
input  [15:0] sel ;
output  reg out;

always @*
      case (sel)
        16'b0000000000000001 : out <= in_neg[4];
        16'b0000000000000010 : out <= in_neg[5];
        16'b0000000000000100 : out <= in_neg[6];
        16'b0000000000001000 : out <= in_neg[7];
        16'b0000000000010000 : out <= in_pos[0];
        16'b0000000000100000 : out <= in_pos[1];
        16'b0000000001000000 : out <= in_pos[2];
        16'b0000000010000000 : out <= in_pos[3];
        16'b0000000100000000 : out <= in_pos[4];
        16'b0000001000000000 : out <= in_pos[5];
        16'b0000010000000000 : out <= in_pos[6];
        16'b0000100000000000 : out <= in_pos[7];
        16'b0001000000000000 : out <= in_neg[0];
        16'b0010000000000000 : out <= in_neg[1];
        16'b0100000000000000 : out <= in_neg[2];
        16'b1000000000000000 : out <= in_neg[3];

      default: out <= 16'b0000000000000000;
      endcase


endmodule:  Mux16_1
