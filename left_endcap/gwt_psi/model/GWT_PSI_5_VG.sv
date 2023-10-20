//systemVerilog HDL for "ITS3", "stimulus_GWT_1_VG" "systemVerilog"
`timescale 1ns/10fs
`define NTC 1
`define RECREM 1
`define setuphold 1 

 `celldefine

module GWT_PSI_5_VG #(parameter cntr_r_ini = 11'b00100000000 ) 
( _driver_out, dllLate, driver_out, VDD, VDD_driver, VDD_ring,
VSS, VSS_driver, VSS_ring, Vcntr, curr_ref, CP_cur, RN, _data, _vcntrForceDown,
data, dllForceDown, in_dl_640M, rst_vcntr, start_up_En, clk_ref_dll, clk_fb_dll );

  input  [2:0] rst_vcntr;
  inout curr_ref;
  input _vcntrForceDown;
  inout VDD_ring;
  input start_up_En;
  input  [15:0] data;
  input  [15:0] _data;
  input  [2:0] CP_cur;
  inout VSS_ring;
  input in_dl_640M;
  inout VSS_driver;
  inout VDD_driver;
  output _driver_out;
  inout Vcntr;
  inout VDD;
  output dllLate;
  input RN;
  inout VSS;
  output driver_out;
  input dllForceDown;
  output clk_ref_dll;
  output clk_fb_dll;

 
wire [10:0]  cntr ;
wire [15:0]  out_dcd;
wire [15:0] _out_dcd;
wire [15:0]  sel;
wire [15:0]  data_sel;
wire [15:0] _data_sel;

assign clk_ref_dll = in_dl_640M;
assign clk_fb_dll = out_dcd[15]; 

DCD_6_VG      U0 ( ._out_dcd(_out_dcd), .out_dcd(out_dcd), .cntr(cntr), .in_dcd(in_dl_640M & _vcntrForceDown) );
EC_4_VG       U1 ( ._data_sel(_data_sel), .data_sel(data_sel), .sel(sel), ._data(_data), ._out_dcd(_out_dcd), .data(data), .out_dcd(out_dcd) );
APD_LPF_2_VG  #(.cntr_r_ini(cntr_r_ini)) U2 ( .RN(RN), .in_dcd(in_dl_640M), .out_dcd(out_dcd[15]), .start_up_EN(start_up_En), .dllForceDown(dllForceDown), ._vcntrForceDown(_vcntrForceDown), .cntr(cntr), .q_pd(dllLate) );
MUX_3_VG      U3 ( ._data_out(_driver_out),  .data_out(driver_out), ._data_sel(_data_sel), .data_sel(data_sel) );


endmodule : GWT_PSI_5_VG 


//systemVerilog HDL for "ITS3", "DCD_5_VG" "systemVerilog"


`timescale 1ps/10fs

module DCD_5_VG ( 
input  in_dcd ,
output reg out_dcd,
output _out_dcd,

input  [10:0] cntr);

assign  _out_dcd = !out_dcd ;
wire [10:0] in ;
wire [10:0] in_del; 
real delay_total ;
parameter delay_com  = 20;  
parameter delay_0    = 0.06      ;

parameter delay_1     = delay_0*2    ;
parameter delay_2     = delay_0*4    ;
parameter delay_3     = delay_0*8    ;
parameter delay_4     = delay_0*16   ;
parameter delay_5     = delay_0*32   ;
parameter delay_6     = delay_0*64   ;
parameter delay_7     = delay_0*128  ;
parameter delay_8     = delay_0*256  ;
parameter delay_9     = delay_0*512  ;
parameter delay_10    = delay_0*1024 ;


assign delay_total = delay_com + delay_0*!cntr[0] + delay_1*!cntr[1] + delay_2*!cntr[2] + delay_3*!cntr[3] + delay_4*!cntr[4] + delay_5*!cntr[5] + delay_6*!cntr[6] + delay_7*!cntr[7] + delay_8*!cntr[8] + delay_9*!cntr[9] + delay_10*!cntr[10]     ; 

/*
always @*
begin
	out_dcd  <= #delay_total in_dcd ;
end
*/

assign  #delay_total out_dcd = in_dcd;

/*

assign in[0] = in_dcd ;
assign #delay_0  in_del[0]   = in[0]   ;
assign #delay_1  in_del[1]   = in[1]   ;
assign #delay_2  in_del[2]   = in[2]   ;
assign #delay_3  in_del[3]   = in[3]   ;
assign #delay_4  in_del[4]   = in[4]   ;
assign #delay_5  in_del[5]   = in[5]   ;
assign #delay_6  in_del[6]   = in[6]   ;
assign #delay_7  in_del[7]   = in[7]   ;
assign #delay_8  in_del[8]   = in[8]   ;
assign #delay_9  in_del[9]   = in[9]   ;
assign #delay_10 in_del[10]  = in[10]  ;



assign #delay_com  in[1]     =  cntr[0]   ? in [0]   : in_del[0]  ;
assign #delay_com  in[2]     =  cntr[1]   ? in [1]   : in_del[1]  ;
assign #delay_com  in[3]     =  cntr[2]   ? in [2]   : in_del[2]  ;
assign #delay_com  in[4]     =  cntr[3]   ? in [3]   : in_del[3]  ;
assign #delay_com  in[5]     =  cntr[4]   ? in [4]   : in_del[4]  ;
assign #delay_com  in[6]     =  cntr[5]   ? in [5]   : in_del[5]  ;
assign #delay_com  in[7]     =  cntr[6]   ? in [6]   : in_del[6]  ;
assign #delay_com  in[8]     =  cntr[7]   ? in [7]   : in_del[7]  ;
assign #delay_com  in[9]     =  cntr[8]   ? in [8]   : in_del[8]  ;
assign #delay_com  in[10]    =  cntr[9]   ? in [9]   : in_del[9]  ;
assign #delay_com  out_dcd   =  cntr[10]  ? in [10]  : in_del[10] ;

*/



endmodule : DCD_5_VG

//systemVerilog HDL for "ITS3", "DCD_6_VG" "systemVerilog"


module DCD_6_VG ( _out_dcd, out_dcd, cntr, in_dcd );

  output  [15:0] _out_dcd;
  input in_dcd;
  output  [15:0] out_dcd;
  input  [10:0] cntr;

DCD_5_VG U0  (.in_dcd(in_dcd) ,      .out_dcd(out_dcd[0]),  ._out_dcd(_out_dcd[0]),  .cntr(cntr));
DCD_5_VG U1  (.in_dcd(out_dcd[0]) ,  .out_dcd(out_dcd[1]),  ._out_dcd(_out_dcd[1]),  .cntr(cntr));
DCD_5_VG U2  (.in_dcd(out_dcd[1]) ,  .out_dcd(out_dcd[2]),  ._out_dcd(_out_dcd[2]),  .cntr(cntr));
DCD_5_VG U3  (.in_dcd(out_dcd[2]) ,  .out_dcd(out_dcd[3]),  ._out_dcd(_out_dcd[3]),  .cntr(cntr));
DCD_5_VG U4  (.in_dcd(out_dcd[3]) ,  .out_dcd(out_dcd[4]),  ._out_dcd(_out_dcd[4]),  .cntr(cntr));
DCD_5_VG U5  (.in_dcd(out_dcd[4]) ,  .out_dcd(out_dcd[5]),  ._out_dcd(_out_dcd[5]),  .cntr(cntr));
DCD_5_VG U6  (.in_dcd(out_dcd[5]) ,  .out_dcd(out_dcd[6]),  ._out_dcd(_out_dcd[6]),  .cntr(cntr));
DCD_5_VG U7  (.in_dcd(out_dcd[6]) ,  .out_dcd(out_dcd[7]),  ._out_dcd(_out_dcd[7]),  .cntr(cntr));
DCD_5_VG U8  (.in_dcd(out_dcd[7]) ,  .out_dcd(out_dcd[8]),  ._out_dcd(_out_dcd[8]),  .cntr(cntr));
DCD_5_VG U9  (.in_dcd(out_dcd[8]) ,  .out_dcd(out_dcd[9]),  ._out_dcd(_out_dcd[9]),  .cntr(cntr));
DCD_5_VG U10 (.in_dcd(out_dcd[9]) ,  .out_dcd(out_dcd[10]), ._out_dcd(_out_dcd[10]), .cntr(cntr));
DCD_5_VG U11 (.in_dcd(out_dcd[10]) , .out_dcd(out_dcd[11]), ._out_dcd(_out_dcd[11]), .cntr(cntr));
DCD_5_VG U12 (.in_dcd(out_dcd[11]) , .out_dcd(out_dcd[12]), ._out_dcd(_out_dcd[12]), .cntr(cntr));
DCD_5_VG U13 (.in_dcd(out_dcd[12]) , .out_dcd(out_dcd[13]), ._out_dcd(_out_dcd[13]), .cntr(cntr));
DCD_5_VG U14 (.in_dcd(out_dcd[13]) , .out_dcd(out_dcd[14]), ._out_dcd(_out_dcd[14]), .cntr(cntr));
DCD_5_VG U15 (.in_dcd(out_dcd[14]) , .out_dcd(out_dcd[15]), ._out_dcd(_out_dcd[15]), .cntr(cntr));

endmodule : DCD_6_VG

//systemVerilog HDL for "ITS3", "APD_LPF_2_VG" "systemVerilog"


module APD_LPF_2_VG #(parameter cntr_r_ini = 11'b00100000000 )
( RN, in_dcd, out_dcd, start_up_EN, dllForceDown, _vcntrForceDown,
cntr, q_pd );

  input wire logic start_up_EN;
  input wire logic _vcntrForceDown;
  inout q_pd;
  input wire logic out_dcd;
  input wire logic in_dcd;
  output wire logic  [10:0] cntr;
  input wire logic RN;
  input wire logic dllForceDown;


PD_1_VG U0 (.in_dcd(in_dcd) , .out_dcd(out_dcd) , .RN(RN), .q_pd(q_pd));

APD_LPF_3_VG  #(.cntr_r_ini(cntr_r_ini))  U1( .RN(RN) , .q_pd(q_pd), .out_dcd(out_dcd) , .start_up_EN(start_up_EN), .dllForceDown(dllForceDown), ._vcntrForceDown(_vcntrForceDown), .cntr(cntr) ) ;

endmodule : APD_LPF_2_VG



//systemVerilog HDL for "ITS3", "APD_LPF_3_VG" "systemVerilog"

module APD_LPF_3_VG 
#(parameter cntr_r_ini = 11'b00100000000 )
( input       RN ,
  input       q_pd,
  input      out_dcd ,
  input     start_up_EN,
  input    dllForceDown,
  input    _vcntrForceDown,
  output  [10:0] cntr
 ) ;
 
assign B =  ~(dllForceDown & start_up_EN) ;
assign Y =  q_pd & (B & _vcntrForceDown) ;

 
reg          [10:0] cntr_r;
wire  signed [12:0] cntr_next_w;


assign cntr_next_w = cntr_r + Y - !Y;
//assign cntr = cntr_next_w[10:0]; 
assign cntr = cntr_next_w[12] ? 11'b00000000000 : cntr_next_w[11] ? 11'b11111111111 :  cntr_next_w[10:0]; 

always @ (posedge out_dcd or negedge RN)
begin  
  if (!RN)
   cntr_r <= cntr_r_ini;
//    cntr_r <= 11'b00100000000;    //use this to check the operation of in the DLL self-locking mode
//    cntr_r <= 11'b11111111111;   //use this to check the operation of the  external DLL startup state machine 
  else
    cntr_r <= cntr;
end

endmodule: APD_LPF_3_VG






//systemVerilog HDL for "ITS3", "PD_1_VG" "systemVerilog"


module PD_1_VG ( 
input  in_dcd , 
input  out_dcd ,
input RN, 
output reg q_pd);

always @ (posedge out_dcd or negedge RN)
          begin
                   if (RN == 1'b0)                     	                     	   
                           q_pd <= 1'b0 ;                          
                   else       
                           q_pd <=  in_dcd  ;                                                                                                                        
		  end    
endmodule : PD_1_VG


//systemVerilog HDL for "ITS3", "EC_4_VG" "systemVerilog"


module EC_4_VG ( _data_sel, data_sel, sel, _data, _out_dcd, data, out_dcd );

  input  [15:0] _out_dcd;
  output  [15:0] data_sel;
  input  [15:0] out_dcd;
  input  [15:0] data;
  input  [15:0] _data;
  output  [15:0] _data_sel;
  output  [15:0] sel;



EC_3_VG U0  (._PH(_out_dcd[14]), .PH_next(out_dcd[15]), .data_in(data[15]), ._data_in(_data[15]), ._data_sel_out(_data_sel[15]), .data_sel_out(data_sel[15]), .sel(sel[15]) );
EC_3_VG U1  (._PH(_out_dcd[13]), .PH_next(out_dcd[14]), .data_in(data[14]), ._data_in(_data[14]), ._data_sel_out(_data_sel[14]), .data_sel_out(data_sel[14]), .sel(sel[14]) );
EC_3_VG U2  (._PH(_out_dcd[12]), .PH_next(out_dcd[13]), .data_in(data[13]), ._data_in(_data[13]), ._data_sel_out(_data_sel[13]), .data_sel_out(data_sel[13]), .sel(sel[13]) );
EC_3_VG U3  (._PH(_out_dcd[11]), .PH_next(out_dcd[12]), .data_in(data[12]), ._data_in(_data[12]), ._data_sel_out(_data_sel[12]), .data_sel_out(data_sel[12]), .sel(sel[12]) );
EC_3_VG U4  (._PH(_out_dcd[10]), .PH_next(out_dcd[11]), .data_in(data[11]), ._data_in(_data[11]), ._data_sel_out(_data_sel[11]), .data_sel_out(data_sel[11]), .sel(sel[11]) );
EC_3_VG U5  (._PH(_out_dcd[9]),  .PH_next(out_dcd[10]), .data_in(data[10]), ._data_in(_data[10]), ._data_sel_out(_data_sel[10]), .data_sel_out(data_sel[10]), .sel(sel[10]) );
EC_3_VG U6  (._PH(_out_dcd[8]),  .PH_next(out_dcd[9]),  .data_in(data[9]),  ._data_in(_data[9]),  ._data_sel_out(_data_sel[9]),  .data_sel_out(data_sel[9]),  .sel(sel[9]) );
EC_3_VG U7  (._PH(_out_dcd[7]),  .PH_next(out_dcd[8]),  .data_in(data[8]),  ._data_in(_data[8]),  ._data_sel_out(_data_sel[8]),  .data_sel_out(data_sel[8]),  .sel(sel[8]) );
EC_3_VG U8  (._PH(_out_dcd[6]),  .PH_next(out_dcd[7]),  .data_in(data[7]),  ._data_in(_data[7]),  ._data_sel_out(_data_sel[7]),  .data_sel_out(data_sel[7]),  .sel(sel[7]) );
EC_3_VG U9  (._PH(_out_dcd[5]),  .PH_next(out_dcd[6]),  .data_in(data[6]),  ._data_in(_data[6]),  ._data_sel_out(_data_sel[6]),  .data_sel_out(data_sel[6]),  .sel(sel[6]) );
EC_3_VG U10 (._PH(_out_dcd[4]),  .PH_next(out_dcd[5]),  .data_in(data[5]),  ._data_in(_data[5]),  ._data_sel_out(_data_sel[5]),  .data_sel_out(data_sel[5]),  .sel(sel[5]) );
EC_3_VG U11 (._PH(_out_dcd[3]),  .PH_next(out_dcd[4]),  .data_in(data[4]),  ._data_in(_data[4]),  ._data_sel_out(_data_sel[4]),  .data_sel_out(data_sel[4]),  .sel(sel[4]) );
EC_3_VG U12 (._PH(_out_dcd[2]),  .PH_next(out_dcd[3]),  .data_in(data[3]),  ._data_in(_data[3]),  ._data_sel_out(_data_sel[3]),  .data_sel_out(data_sel[3]),  .sel(sel[3]) );
EC_3_VG U13 (._PH(_out_dcd[1]),  .PH_next(out_dcd[2]),  .data_in(data[2]),  ._data_in(_data[2]),  ._data_sel_out(_data_sel[2]),  .data_sel_out(data_sel[2]),  .sel(sel[2]) );
EC_3_VG U14 (._PH(_out_dcd[0]),  .PH_next(out_dcd[1]),  .data_in(data[1]),  ._data_in(_data[1]),  ._data_sel_out(_data_sel[1]),  .data_sel_out(data_sel[1]),  .sel(sel[1]) );
EC_3_VG U15 (._PH(_out_dcd[15]), .PH_next(out_dcd[0]),  .data_in(data[0]),  ._data_in(_data[0]),  ._data_sel_out(_data_sel[0]),  .data_sel_out(data_sel[0]),  .sel(sel[0]) );




endmodule : EC_4_VG



//systemVerilog HDL for "ITS3", "EC_3_VG" "systemVerilog"


module EC_3_VG (
input _PH,
input PH_next,
input data_in,
input _data_in,
output _data_sel_out,
output data_sel_out,
output sel
 );

assign sel = !(_PH | PH_next);
assign   _data_sel_out = !(_data_in & sel);
assign    data_sel_out = !(data_in & sel);
endmodule : EC_3_VG 

//systemVerilog HDL for "ITS3", "MUX_3_VG" "systemVerilog"


module MUX_3_VG ( _data_0_1, _data_0_3, _data_0_7, _data_2_3, _data_4_5, _data_4_7,
_data_6_7, _data_8_9, _data_8_11, _data_8_15, _data_10_11, _data_12_13, _data_12_15,
_data_14_15, _data_out, data_0_1, data_0_3, data_0_7, data_2_3, data_4_5, data_4_7,
data_6_7, data_8_9, data_8_11, data_8_15, data_10_11, data_12_13, data_12_15,
data_14_15, data_out, _data_sel, data_sel );

  input  [15:0] data_sel;
  output data_10_11;
  output data_6_7;
  output data_8_11;
  output _data_0_1;
  output _data_4_5;
  output _data_8_9;
  output _data_10_11;
  output _data_4_7;
  output _data_8_15;
  output _data_12_13;
  output data_4_5;
  output data_8_15;
  output _data_out;
  output _data_0_3;
  output _data_0_7;
  output data_out;
  output data_4_7;
  output data_8_9;
  output data_12_15;
  output _data_14_15;
  output data_2_3;
  output _data_12_15;
  output _data_8_11;
  output data_0_7;
  output _data_2_3;
  output data_0_1;
  output data_0_3;
  output _data_6_7;
  input  [15:0] _data_sel;
  output data_14_15;
  output data_12_13;

MUX_1_VG  U0  (.data_sel_0(data_sel[0]),  .data_sel_1(data_sel[1]),  .data_sel_0_1(data_0_1) );
MUX_1_VG  U1  (.data_sel_0(data_sel[2]),  .data_sel_1(data_sel[3]),  .data_sel_0_1(data_2_3) );
MUX_1_VG  U2  (.data_sel_0(data_sel[4]),  .data_sel_1(data_sel[5]),  .data_sel_0_1(data_4_5) );
MUX_1_VG  U3  (.data_sel_0(data_sel[6]),  .data_sel_1(data_sel[7]),  .data_sel_0_1(data_6_7) );
MUX_1_VG  U4  (.data_sel_0(data_sel[8]),  .data_sel_1(data_sel[9]),  .data_sel_0_1(data_8_9) );
MUX_1_VG  U5  (.data_sel_0(data_sel[10]), .data_sel_1(data_sel[11]), .data_sel_0_1(data_10_11) );
MUX_1_VG  U6  (.data_sel_0(data_sel[12]), .data_sel_1(data_sel[13]), .data_sel_0_1(data_12_13) );
MUX_1_VG  U7  (.data_sel_0(data_sel[14]), .data_sel_1(data_sel[15]), .data_sel_0_1(data_14_15) );

MUX_1_VG  U16  (.data_sel_0(data_0_1),    .data_sel_1(data_2_3),    .data_sel_0_1(data_0_3) );
MUX_1_VG  U17  (.data_sel_0(data_4_5),    .data_sel_1(data_6_7),    .data_sel_0_1(data_4_7) );
MUX_1_VG  U18  (.data_sel_0(data_8_9),    .data_sel_1(data_10_11),  .data_sel_0_1(data_8_11) );
MUX_1_VG  U19  (.data_sel_0(data_12_13),  .data_sel_1(data_14_15),  .data_sel_0_1(data_12_15) );

MUX_1_VG  U24  (.data_sel_0(data_0_3),   .data_sel_1(data_4_7),    .data_sel_0_1(data_0_7) );
MUX_1_VG  U25  (.data_sel_0(data_8_11),  .data_sel_1(data_12_15),  .data_sel_0_1(data_8_15) );
MUX_2_VG  U26  (.data_sel_0(data_0_7),   .data_sel_1(data_8_15),   .data_sel_0_1(data_out) );

MUX_1_VG  U8   (.data_sel_0(_data_sel[0]),  .data_sel_1(_data_sel[1]),  .data_sel_0_1(_data_0_1) );
MUX_1_VG  U9   (.data_sel_0(_data_sel[2]),  .data_sel_1(_data_sel[3]),  .data_sel_0_1(_data_2_3) );
MUX_1_VG  U10  (.data_sel_0(_data_sel[4]),  .data_sel_1(_data_sel[5]),  .data_sel_0_1(_data_4_5) );
MUX_1_VG  U11  (.data_sel_0(_data_sel[6]),  .data_sel_1(_data_sel[7]),  .data_sel_0_1(_data_6_7) );
MUX_1_VG  U12  (.data_sel_0(_data_sel[8]),  .data_sel_1(_data_sel[9]),  .data_sel_0_1(_data_8_9) );
MUX_1_VG  U13  (.data_sel_0(_data_sel[10]), .data_sel_1(_data_sel[11]), .data_sel_0_1(_data_10_11) );
MUX_1_VG  U14  (.data_sel_0(_data_sel[12]), .data_sel_1(_data_sel[13]), .data_sel_0_1(_data_12_13) );
MUX_1_VG  U15  (.data_sel_0(_data_sel[14]), .data_sel_1(_data_sel[15]), .data_sel_0_1(_data_14_15) );

MUX_1_VG  U20  (.data_sel_0(_data_0_1),     .data_sel_1(_data_2_3),     .data_sel_0_1(_data_0_3) );
MUX_1_VG  U21  (.data_sel_0(_data_4_5),     .data_sel_1(_data_6_7),     .data_sel_0_1(_data_4_7) );
MUX_1_VG  U22  (.data_sel_0(_data_8_9),     .data_sel_1(_data_10_11),   .data_sel_0_1(_data_8_11) );
MUX_1_VG  U23  (.data_sel_0(_data_12_13),   .data_sel_1(_data_14_15),   .data_sel_0_1(_data_12_15) );

MUX_1_VG  U27  (.data_sel_0(_data_0_3),     .data_sel_1(_data_4_7),     .data_sel_0_1(_data_0_7) );
MUX_1_VG  U28  (.data_sel_0(_data_8_11),    .data_sel_1(_data_12_15),   .data_sel_0_1(_data_8_15) );
MUX_2_VG  U29  (.data_sel_0(_data_0_7),     .data_sel_1(_data_8_15),    .data_sel_0_1(_data_out) );

endmodule : MUX_3_VG


//systemVerilog HDL for "ITS3", "MUX_1_VG" "systemVerilog"


module MUX_1_VG (
input data_sel_0,
input data_sel_1,
output data_sel_0_1
 );
assign data_sel_0_1 = data_sel_0 & data_sel_1 ;
endmodule : MUX_1_VG


//systemVerilog HDL for "ITS3", "MUX_2_VG" "systemVerilog"


module MUX_2_VG (
input data_sel_0,
input data_sel_1,
output data_sel_0_1
 );
assign data_sel_0_1 = !(data_sel_0 & data_sel_1) ;

endmodule : MUX_2_VG








