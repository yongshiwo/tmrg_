`timescale 1ns/1ps
module testbenchGWTFifo;
parameter  delay_clock640= 2.32 ;
// delay_clock640 = 3.14, 3.10, 2.32, 2.36
reg reset, reset_data;                //> Active low asynchronous Reset
reg clock320_in, clock320;            //> [clk320MHz];
reg clock640_in, clock640;

reg [7:0] data_In_8bit_a, data_In_8bit_b, data_In_8bit_c, data_In_8bit_d;

reg q;

wire [31:0] data_In;
wire [7:0] data_out_pos, data_out_neg;
wire [15:0] data_mux;

always
begin
#0.78 clock640_in = ~clock640_in;
end


always @ (clock640_in)
 begin
     clock640<= #(delay_clock640) clock640_in;
 end


always
begin
#1.56 clock320 = ~clock320;
end



always @ (reset)  reset_data <= #15 reset ;


always @(posedge clock320 or negedge reset_data)
begin
    if (reset_data == 1'b0)
               begin
            data_In_8bit_a <= 8'b00000000;
            data_In_8bit_b <= 8'b00000000;
            data_In_8bit_c <= 8'b00000000;
            data_In_8bit_d <= 8'b00000000;
           end
    else     begin
                                      data_In_8bit_b   <=  data_In_8bit_a + 1;
                      data_In_8bit_c   <=  data_In_8bit_a + 2 ;
                                  data_In_8bit_d   <=  data_In_8bit_a + 3 ;
                      data_In_8bit_a   <=  data_In_8bit_a + 4 ;
            end
end


assign data_In = {  data_In_8bit_b , data_In_8bit_c, data_In_8bit_d, data_In_8bit_a} ;




initial
begin
clock320_in = 1'b0;
clock320 = 1'b0;
clock640_in=1'b1;
clock640=1'b1;
reset = 1'b0;
reset_data = 1'b0 ;



#4.6       reset = 1'b1;
#88        reset = 1'b0;
#12        reset = 1'b1;
#88        reset = 1'b0;
#13.26     reset = 1'b1;
#88        reset = 1'b0;
#11.93     reset = 1'b1;
#88        reset = 1'b0;
#13.35     reset = 1'b1;
#88        reset = 1'b0;
#11.9      reset = 1'b1;






#100 $finish;
end

GWTFifo  block_0 (
    .data_in (data_In),
    .GWTEnable (1'b1),
    .reset (reset),
    .clk_wrt (clock320),
    .data_mux (data_mux),
    .clk_read (clock640),
    .data_out_pos (data_out_pos),
    .data_out_neg (data_out_neg)
    );



GWTSerializer block_1 (
    .data_in_pos (data_out_pos),
    .data_in_neg(data_out_neg),
    .clk (clock640),
    .reset(reset),
    .data_out (data_out_ser)
    );





endmodule
