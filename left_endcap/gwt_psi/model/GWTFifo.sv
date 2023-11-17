`timescale 1ns/10fs
module GWTFifo (data_in, GWTEnable, reset, clk_wrt, clk_read, data_out_pos, data_out_neg );
input [31:0] data_in;
input GWTEnable, reset, clk_wrt, clk_read;
output [7:0] data_out_pos, data_out_neg;

wire [1:0] sel_in_wrt;
wire [3:0] sel_out_wrt;
wire [2:0] sel_read;
wire [31:0] data_mem_0, data_mem_1, data_mem_2, data_mem_3 ;

 wire [15:0] data_mux, data_pos;

Nbit_register       #(1) reg_0 (.clk(!clk_wrt), .enable (GWTEnable),    .reset (reset),    .d (1'b1) ,          .q (rst_wrt_synch)) ;
Nbit_register_no_EN #(1) reg_1 (.clk(!clk_wrt),                         .reset (reset),    .d (rst_wrt_synch) , .q (start_write)) ;
Counter_2bit   counter_0 (.clk (clk_wrt),  .reset (start_write), .q (sel_in_wrt));
Sel14  sel_0 (.sel (sel_in_wrt), .out (sel_out_wrt));

Nbit_register #(32) reg_2 (.clk (clk_wrt), .enable (sel_out_wrt[0]), .reset (reset), .d (data_in), .q (data_mem_0));
Nbit_register #(32) reg_3 (.clk (clk_wrt), .enable (sel_out_wrt[1]), .reset (reset), .d (data_in), .q (data_mem_1));
Nbit_register #(32) reg_4 (.clk (clk_wrt), .enable (sel_out_wrt[2]), .reset (reset), .d (data_in), .q (data_mem_2));
Nbit_register #(32) reg_5 (.clk (clk_wrt), .enable (sel_out_wrt[3]), .reset (reset), .d (data_in), .q (data_mem_3));

Nbit_register_no_EN #(1) reg_6 (.clk(!clk_read), .reset (reset), .d (start_write) ,    .q (rst_read_synch)) ;
Nbit_register_no_EN #(1) reg_7 (.clk(!clk_read), .reset (reset), .d (rst_read_synch) , .q (start_read)) ;

Counter_3bit  counter_1 (.clk(clk_read),  .reset (start_read), .q (sel_read));




Mux81  mux_1 (.a (data_mem_2[31:16]),.b ( data_mem_3[15:0] ),.c (data_mem_3[31:16]),.d (data_mem_0[15:0]), .f (data_mem_0[31:16]),.g (data_mem_1[15:0]),.h (data_mem_1[31:16]),.k (data_mem_2[15:0]),  .sel (sel_read),.out (data_mux));

Nbit_register_no_EN #(16) reg_8 (.clk(clk_read), .reset (reset), .d (data_mux) , .q (data_pos)) ;

Nbit_register_no_EN #(8)  reg_9 (.clk(!clk_read), .reset (reset), .d (data_pos[15:8]) , .q (data_out_neg)) ;

assign   data_out_pos = data_pos[7:0];

endmodule





module Nbit_register(clk, enable, reset, d, q);
 parameter NIB=32 ;
input clk;
input enable;
input reset;
input [NIB-1:0] d;
output reg [NIB-1:0] q ;


     always @ (posedge clk or negedge reset)
                begin
                   if (reset == 1'b0)
       begin
                           q <= {NIB{1'b0}} ;
                   end
       else if (enable == 1'b1)
        begin
                            q <= d;
                    end
      end
 endmodule





module Nbit_register_no_EN(clk, reset, d, q);
 parameter NIB=32 ;
input clk;
input reset;
input [NIB-1:0] d;
output reg [NIB-1:0] q ;


     always @ (posedge clk or negedge reset)
                begin
                   if (reset == 1'b0)
       begin
                           q <= {NIB{1'b0}};
                   end
       else
        begin
                            q <= d;
                    end
      end
 endmodule




module Counter_2bit (clk,  reset, q);
input clk;
input reset;
output reg [1:0] q ;


always @(posedge clk or negedge reset)
begin
  if (reset == 1'b0)  q <= 2'b00;
  else                  q <= q + 1'b1;
end

endmodule





module Sel14 (sel, out);
input  [1:0] sel ;
output  reg [3:0]  out;

always @ (sel) begin
      case (sel)
         2'b00 : out <= 4'b0001;
         2'b01 : out <= 4'b0010;
         2'b10 : out <= 4'b0100;
         2'b11 : out <= 4'b1000;
         default: ;
      endcase
   end
endmodule






module Counter_3bit (clk,  reset, q);
input clk;
input reset;
output reg [2:0] q ;


always @(posedge clk or negedge reset)
begin
  if (reset == 1'b0)  q <= 3'b000;
  else                  q <= q + 1'b1;
end

endmodule



module Mux81 (a,b,c,d,f,g,h,k,sel,out);
input  [15:0] a,b,c,d,f,g,h,k;
input  [2:0] sel ;
output  reg [15:0] out;

always @ (a or b or c or d or  f or g or h or k or sel) begin
      case (sel)
         3'b000 : out <= a;
         3'b001 : out <= b;
         3'b010 : out <= c;
         3'b011 : out <= d;
       3'b100 : out <= f;
       3'b101 : out <= g;
         3'b110 : out <= h;
         3'b111 : out <= k;
         default: ;
      endcase
   end
endmodule
