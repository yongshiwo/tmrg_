//Verilog HDL for "ITS3", "PLL_5_VG" "functional"
`timescale 1ps / 10fs

module PLL_PSI_2_VG (
    input rst_vcntr_B,
    inout vcntr_clean,
    input clk_ref,
    input [3:0] res,
    input rst_vcntr_C,
    input rst_vcntr_A,
    input [2:0] icp,
    input [3:0] adj_cp,
    inout VDD,
    output out_clock_640MHz,
    input [3:0] cap_small_cntr,
    input [3:0] cap_large_cntr,
    output instant_lock,
    output clk_fb_pll,
    input en_pll,
    input RN,
    inout vcnt,
    inout VSS,
    inout TIEH
);
  wire [31:0] out_dcd;
  wire [31:0] _out_dcd;
  wire [10:0] cntr;
  wire [31:0] data_sel;
  wire [31:0] _data_sel;
  wire [31:0] sel;
  assign clk_fb_pll = out_dcd[31];
  DCD_10_VG U0 (
      .in_dcd(clk_ref & en_pll),
      .out_dcd(out_dcd),
      ._out_dcd(_out_dcd),
      .cntr(cntr)
  );
  APD_LPF_5_VG U1 (
      .RN(RN),
      .in_dcd(clk_ref),
      .out_dcd(out_dcd[31]),
      .cntr(cntr),
      .q_pd(dllLate)
  );
  EC_6_VG U2 (
      ._out_dcd(_out_dcd),
      .out_dcd(out_dcd),
      .data_sel(data_sel),
      ._data_sel(_data_sel),
      .sel(sel)
  );
  MUX_5_VG U3 (
      .data_sel(data_sel),
      .data_out(out_clock_640MHz)
  );
  PLL_lock_det_1_VG U4 (
      .clk_ref(clk_ref),
      .clk_fb(out_dcd[31]),
      .RN(RN),
      .instant_lock(instant_lock)
  );

endmodule : PLL_PSI_2_VG


//systemVerilog HDL for "ITS3", "DCD_10_VG" "systemVerilog"
module DCD_10_VG (
    input in_dcd,
    output [31:0] out_dcd,
    output [31:0] _out_dcd,
    input [10:0] cntr
);

  DCD_9_VG U0 (
      .in_dcd(in_dcd),
      .out_dcd(out_dcd[0]),
      ._out_dcd(_out_dcd[0]),
      .cntr(cntr)
  );
  DCD_9_VG U1 (
      .in_dcd(out_dcd[0]),
      .out_dcd(out_dcd[1]),
      ._out_dcd(_out_dcd[1]),
      .cntr(cntr)
  );
  DCD_9_VG U2 (
      .in_dcd(out_dcd[1]),
      .out_dcd(out_dcd[2]),
      ._out_dcd(_out_dcd[2]),
      .cntr(cntr)
  );
  DCD_9_VG U3 (
      .in_dcd(out_dcd[2]),
      .out_dcd(out_dcd[3]),
      ._out_dcd(_out_dcd[3]),
      .cntr(cntr)
  );
  DCD_9_VG U4 (
      .in_dcd(out_dcd[3]),
      .out_dcd(out_dcd[4]),
      ._out_dcd(_out_dcd[4]),
      .cntr(cntr)
  );
  DCD_9_VG U5 (
      .in_dcd(out_dcd[4]),
      .out_dcd(out_dcd[5]),
      ._out_dcd(_out_dcd[5]),
      .cntr(cntr)
  );
  DCD_9_VG U6 (
      .in_dcd(out_dcd[5]),
      .out_dcd(out_dcd[6]),
      ._out_dcd(_out_dcd[6]),
      .cntr(cntr)
  );
  DCD_9_VG U7 (
      .in_dcd(out_dcd[6]),
      .out_dcd(out_dcd[7]),
      ._out_dcd(_out_dcd[7]),
      .cntr(cntr)
  );
  DCD_9_VG U8 (
      .in_dcd(out_dcd[7]),
      .out_dcd(out_dcd[8]),
      ._out_dcd(_out_dcd[8]),
      .cntr(cntr)
  );
  DCD_9_VG U9 (
      .in_dcd(out_dcd[8]),
      .out_dcd(out_dcd[9]),
      ._out_dcd(_out_dcd[9]),
      .cntr(cntr)
  );
  DCD_9_VG U10 (
      .in_dcd(out_dcd[9]),
      .out_dcd(out_dcd[10]),
      ._out_dcd(_out_dcd[10]),
      .cntr(cntr)
  );
  DCD_9_VG U11 (
      .in_dcd(out_dcd[10]),
      .out_dcd(out_dcd[11]),
      ._out_dcd(_out_dcd[11]),
      .cntr(cntr)
  );
  DCD_9_VG U12 (
      .in_dcd(out_dcd[11]),
      .out_dcd(out_dcd[12]),
      ._out_dcd(_out_dcd[12]),
      .cntr(cntr)
  );
  DCD_9_VG U13 (
      .in_dcd(out_dcd[12]),
      .out_dcd(out_dcd[13]),
      ._out_dcd(_out_dcd[13]),
      .cntr(cntr)
  );
  DCD_9_VG U14 (
      .in_dcd(out_dcd[13]),
      .out_dcd(out_dcd[14]),
      ._out_dcd(_out_dcd[14]),
      .cntr(cntr)
  );
  DCD_9_VG U15 (
      .in_dcd(out_dcd[14]),
      .out_dcd(out_dcd[15]),
      ._out_dcd(_out_dcd[15]),
      .cntr(cntr)
  );
  DCD_9_VG U16 (
      .in_dcd(out_dcd[15]),
      .out_dcd(out_dcd[16]),
      ._out_dcd(_out_dcd[16]),
      .cntr(cntr)
  );
  DCD_9_VG U17 (
      .in_dcd(out_dcd[16]),
      .out_dcd(out_dcd[17]),
      ._out_dcd(_out_dcd[17]),
      .cntr(cntr)
  );
  DCD_9_VG U18 (
      .in_dcd(out_dcd[17]),
      .out_dcd(out_dcd[18]),
      ._out_dcd(_out_dcd[18]),
      .cntr(cntr)
  );
  DCD_9_VG U19 (
      .in_dcd(out_dcd[18]),
      .out_dcd(out_dcd[19]),
      ._out_dcd(_out_dcd[19]),
      .cntr(cntr)
  );
  DCD_9_VG U20 (
      .in_dcd(out_dcd[19]),
      .out_dcd(out_dcd[20]),
      ._out_dcd(_out_dcd[20]),
      .cntr(cntr)
  );
  DCD_9_VG U21 (
      .in_dcd(out_dcd[20]),
      .out_dcd(out_dcd[21]),
      ._out_dcd(_out_dcd[21]),
      .cntr(cntr)
  );
  DCD_9_VG U22 (
      .in_dcd(out_dcd[21]),
      .out_dcd(out_dcd[22]),
      ._out_dcd(_out_dcd[22]),
      .cntr(cntr)
  );
  DCD_9_VG U23 (
      .in_dcd(out_dcd[22]),
      .out_dcd(out_dcd[23]),
      ._out_dcd(_out_dcd[23]),
      .cntr(cntr)
  );
  DCD_9_VG U24 (
      .in_dcd(out_dcd[23]),
      .out_dcd(out_dcd[24]),
      ._out_dcd(_out_dcd[24]),
      .cntr(cntr)
  );
  DCD_9_VG U25 (
      .in_dcd(out_dcd[24]),
      .out_dcd(out_dcd[25]),
      ._out_dcd(_out_dcd[25]),
      .cntr(cntr)
  );
  DCD_9_VG U26 (
      .in_dcd(out_dcd[25]),
      .out_dcd(out_dcd[26]),
      ._out_dcd(_out_dcd[26]),
      .cntr(cntr)
  );
  DCD_9_VG U27 (
      .in_dcd(out_dcd[26]),
      .out_dcd(out_dcd[27]),
      ._out_dcd(_out_dcd[27]),
      .cntr(cntr)
  );
  DCD_9_VG U28 (
      .in_dcd(out_dcd[27]),
      .out_dcd(out_dcd[28]),
      ._out_dcd(_out_dcd[28]),
      .cntr(cntr)
  );
  DCD_9_VG U29 (
      .in_dcd(out_dcd[28]),
      .out_dcd(out_dcd[29]),
      ._out_dcd(_out_dcd[29]),
      .cntr(cntr)
  );
  DCD_9_VG U30 (
      .in_dcd(out_dcd[29]),
      .out_dcd(out_dcd[30]),
      ._out_dcd(_out_dcd[30]),
      .cntr(cntr)
  );
  DCD_9_VG U31 (
      .in_dcd(out_dcd[30]),
      .out_dcd(out_dcd[31]),
      ._out_dcd(_out_dcd[31]),
      .cntr(cntr)
  );
endmodule : DCD_10_VG

//systemVerilog HDL for "ITS3", "DCD_9_VG" "systemVerilog"
`timescale 1ps / 10fs

module DCD_9_VG (
    input in_dcd,
    output reg out_dcd,
    output _out_dcd,
    input [10:0] cntr
);
  assign _out_dcd = !out_dcd;
  wire [10:0] in;
  wire [10:0] in_del;
  real delay_total;
// verilog_lint: waive-start parameter-name-style
  parameter delay_com = 160;
  parameter delay_0 = 0.48;

  parameter delay_1 = delay_0 * 2;
  parameter delay_2 = delay_0 * 4;
  parameter delay_3 = delay_0 * 8;
  parameter delay_4 = delay_0 * 16;
  parameter delay_5 = delay_0 * 32;
  parameter delay_6 = delay_0 * 64;
  parameter delay_7 = delay_0 * 128;
  parameter delay_8 = delay_0 * 256;
  parameter delay_9 = delay_0 * 512;
  parameter delay_10 = delay_0 * 1024;
// verilog_lint: waive-stop parameter-name-style
  assign delay_total = delay_com + delay_0*!cntr[0] + delay_1*!cntr[1] + delay_2*!cntr[2] + delay_3*!cntr[3] + delay_4*!cntr[4] + delay_5*!cntr[5] + delay_6*!cntr[6] + delay_7*!cntr[7] + delay_8*!cntr[8] + delay_9*!cntr[9] + delay_10*!cntr[10]     ;
  assign #delay_total out_dcd = in_dcd;
endmodule : DCD_9_VG


//systemVerilog HDL for "ITS3", "APD_LPF_5_VG" "systemVerilog"

module APD_LPF_5_VG (
    input         RN,
    input         in_dcd,
    input         out_dcd,
    output [10:0] cntr,
    inout         q_pd
);

  PD_2_VG U0 (
      .in_dcd(in_dcd),
      .out_dcd(out_dcd),
      .RN(RN),
      .q_pd(q_pd)
  );
  APD_LPF_4_VG U1 (
      .RN(RN),
      .q_pd(q_pd),
      .out_dcd(out_dcd),
      .cntr(cntr)
  );
endmodule : APD_LPF_5_VG



//systemVerilog HDL for "ITS3", "APD_LPF_4_VG" "systemVerilog"

module APD_LPF_4_VG (
    input         RN,
    input         q_pd,
    input         out_dcd,
    output [10:0] cntr
);


  reg         [10:0] cntr_r;
  wire signed [12:0] cntr_next_w;


  assign cntr_next_w = cntr_r + q_pd - !q_pd;
  assign cntr = cntr_next_w[12] ? 11'b00000000000 : cntr_next_w[11] ? 11'b11111111111 :  cntr_next_w[10:0];

  always @(posedge out_dcd or negedge RN) begin
    if (!RN) cntr_r <= 11'b00000000000;
    else cntr_r <= cntr;
  end
endmodule : APD_LPF_4_VG



//systemVerilog HDL for "ITS3", "PD_2_VG" "systemVerilog"

module PD_2_VG (
    input in_dcd,
    input out_dcd,
    input RN,
    output reg q_pd
);

  always @(posedge out_dcd or negedge RN) begin
    if (RN == 1'b0) q_pd <= 1'b0;
    else q_pd <= in_dcd;
  end
endmodule : PD_2_VG



//systemVerilog HDL for "ITS3", "EC_6_VG" "systemVerilog"


module EC_6_VG (
    input  [31:0] _out_dcd,
    input  [31:0] out_dcd,
    //  input   [31:0] data;
    //  input   [31:0] _data;
    output [31:0] data_sel,
    output [31:0] _data_sel,
    output [31:0] sel
);
  wire [31:0] data;
  wire [31:0] _data;
  assign data  = 32'b10101010101010101010101010101010;
  assign _data = 32'b01010101010101010101010101010101;
  EC_5_VG U0 (
      ._PH(_out_dcd[31]),
      .PH_next(out_dcd[0]),
      .data_in(data[0]),
      ._data_in(_data[0]),
      ._data_sel_out(_data_sel[0]),
      .data_sel_out(data_sel[0]),
      .sel(sel[0])
  );
  EC_5_VG U1 (
      ._PH(_out_dcd[0]),
      .PH_next(out_dcd[1]),
      .data_in(data[1]),
      ._data_in(_data[1]),
      ._data_sel_out(_data_sel[1]),
      .data_sel_out(data_sel[1]),
      .sel(sel[1])
  );
  EC_5_VG U2 (
      ._PH(_out_dcd[1]),
      .PH_next(out_dcd[2]),
      .data_in(data[2]),
      ._data_in(_data[2]),
      ._data_sel_out(_data_sel[2]),
      .data_sel_out(data_sel[2]),
      .sel(sel[2])
  );
  EC_5_VG U3 (
      ._PH(_out_dcd[2]),
      .PH_next(out_dcd[3]),
      .data_in(data[3]),
      ._data_in(_data[3]),
      ._data_sel_out(_data_sel[3]),
      .data_sel_out(data_sel[3]),
      .sel(sel[3])
  );
  EC_5_VG U4 (
      ._PH(_out_dcd[3]),
      .PH_next(out_dcd[4]),
      .data_in(data[4]),
      ._data_in(_data[4]),
      ._data_sel_out(_data_sel[4]),
      .data_sel_out(data_sel[4]),
      .sel(sel[4])
  );
  EC_5_VG U5 (
      ._PH(_out_dcd[4]),
      .PH_next(out_dcd[5]),
      .data_in(data[5]),
      ._data_in(_data[5]),
      ._data_sel_out(_data_sel[5]),
      .data_sel_out(data_sel[5]),
      .sel(sel[5])
  );
  EC_5_VG U6 (
      ._PH(_out_dcd[5]),
      .PH_next(out_dcd[6]),
      .data_in(data[6]),
      ._data_in(_data[6]),
      ._data_sel_out(_data_sel[6]),
      .data_sel_out(data_sel[6]),
      .sel(sel[6])
  );
  EC_5_VG U7 (
      ._PH(_out_dcd[6]),
      .PH_next(out_dcd[7]),
      .data_in(data[7]),
      ._data_in(_data[7]),
      ._data_sel_out(_data_sel[7]),
      .data_sel_out(data_sel[7]),
      .sel(sel[7])
  );
  EC_5_VG U8 (
      ._PH(_out_dcd[7]),
      .PH_next(out_dcd[8]),
      .data_in(data[8]),
      ._data_in(_data[8]),
      ._data_sel_out(_data_sel[8]),
      .data_sel_out(data_sel[8]),
      .sel(sel[8])
  );
  EC_5_VG U9 (
      ._PH(_out_dcd[8]),
      .PH_next(out_dcd[9]),
      .data_in(data[9]),
      ._data_in(_data[9]),
      ._data_sel_out(_data_sel[9]),
      .data_sel_out(data_sel[9]),
      .sel(sel[9])
  );
  EC_5_VG U10 (
      ._PH(_out_dcd[9]),
      .PH_next(out_dcd[10]),
      .data_in(data[10]),
      ._data_in(_data[10]),
      ._data_sel_out(_data_sel[10]),
      .data_sel_out(data_sel[10]),
      .sel(sel[10])
  );
  EC_5_VG U11 (
      ._PH(_out_dcd[10]),
      .PH_next(out_dcd[11]),
      .data_in(data[11]),
      ._data_in(_data[11]),
      ._data_sel_out(_data_sel[11]),
      .data_sel_out(data_sel[11]),
      .sel(sel[11])
  );
  EC_5_VG U12 (
      ._PH(_out_dcd[11]),
      .PH_next(out_dcd[12]),
      .data_in(data[12]),
      ._data_in(_data[12]),
      ._data_sel_out(_data_sel[12]),
      .data_sel_out(data_sel[12]),
      .sel(sel[12])
  );
  EC_5_VG U13 (
      ._PH(_out_dcd[12]),
      .PH_next(out_dcd[13]),
      .data_in(data[13]),
      ._data_in(_data[13]),
      ._data_sel_out(_data_sel[13]),
      .data_sel_out(data_sel[13]),
      .sel(sel[13])
  );
  EC_5_VG U14 (
      ._PH(_out_dcd[13]),
      .PH_next(out_dcd[14]),
      .data_in(data[14]),
      ._data_in(_data[14]),
      ._data_sel_out(_data_sel[14]),
      .data_sel_out(data_sel[14]),
      .sel(sel[14])
  );
  EC_5_VG U15 (
      ._PH(_out_dcd[14]),
      .PH_next(out_dcd[15]),
      .data_in(data[15]),
      ._data_in(_data[15]),
      ._data_sel_out(_data_sel[15]),
      .data_sel_out(data_sel[15]),
      .sel(sel[15])
  );
  EC_5_VG U16 (
      ._PH(_out_dcd[15]),
      .PH_next(out_dcd[16]),
      .data_in(data[16]),
      ._data_in(_data[16]),
      ._data_sel_out(_data_sel[16]),
      .data_sel_out(data_sel[16]),
      .sel(sel[16])
  );
  EC_5_VG U17 (
      ._PH(_out_dcd[16]),
      .PH_next(out_dcd[17]),
      .data_in(data[17]),
      ._data_in(_data[17]),
      ._data_sel_out(_data_sel[17]),
      .data_sel_out(data_sel[17]),
      .sel(sel[17])
  );
  EC_5_VG U18 (
      ._PH(_out_dcd[17]),
      .PH_next(out_dcd[18]),
      .data_in(data[18]),
      ._data_in(_data[18]),
      ._data_sel_out(_data_sel[18]),
      .data_sel_out(data_sel[18]),
      .sel(sel[18])
  );
  EC_5_VG U19 (
      ._PH(_out_dcd[18]),
      .PH_next(out_dcd[19]),
      .data_in(data[19]),
      ._data_in(_data[19]),
      ._data_sel_out(_data_sel[19]),
      .data_sel_out(data_sel[19]),
      .sel(sel[19])
  );
  EC_5_VG U20 (
      ._PH(_out_dcd[19]),
      .PH_next(out_dcd[20]),
      .data_in(data[20]),
      ._data_in(_data[20]),
      ._data_sel_out(_data_sel[20]),
      .data_sel_out(data_sel[20]),
      .sel(sel[20])
  );
  EC_5_VG U21 (
      ._PH(_out_dcd[20]),
      .PH_next(out_dcd[21]),
      .data_in(data[21]),
      ._data_in(_data[21]),
      ._data_sel_out(_data_sel[21]),
      .data_sel_out(data_sel[21]),
      .sel(sel[21])
  );
  EC_5_VG U22 (
      ._PH(_out_dcd[21]),
      .PH_next(out_dcd[22]),
      .data_in(data[22]),
      ._data_in(_data[22]),
      ._data_sel_out(_data_sel[22]),
      .data_sel_out(data_sel[22]),
      .sel(sel[22])
  );
  EC_5_VG U23 (
      ._PH(_out_dcd[22]),
      .PH_next(out_dcd[23]),
      .data_in(data[23]),
      ._data_in(_data[23]),
      ._data_sel_out(_data_sel[23]),
      .data_sel_out(data_sel[23]),
      .sel(sel[23])
  );
  EC_5_VG U24 (
      ._PH(_out_dcd[23]),
      .PH_next(out_dcd[24]),
      .data_in(data[24]),
      ._data_in(_data[24]),
      ._data_sel_out(_data_sel[24]),
      .data_sel_out(data_sel[24]),
      .sel(sel[24])
  );
  EC_5_VG U25 (
      ._PH(_out_dcd[24]),
      .PH_next(out_dcd[25]),
      .data_in(data[25]),
      ._data_in(_data[25]),
      ._data_sel_out(_data_sel[25]),
      .data_sel_out(data_sel[25]),
      .sel(sel[25])
  );
  EC_5_VG U26 (
      ._PH(_out_dcd[25]),
      .PH_next(out_dcd[26]),
      .data_in(data[26]),
      ._data_in(_data[26]),
      ._data_sel_out(_data_sel[26]),
      .data_sel_out(data_sel[26]),
      .sel(sel[26])
  );
  EC_5_VG U27 (
      ._PH(_out_dcd[26]),
      .PH_next(out_dcd[27]),
      .data_in(data[27]),
      ._data_in(_data[27]),
      ._data_sel_out(_data_sel[27]),
      .data_sel_out(data_sel[27]),
      .sel(sel[27])
  );
  EC_5_VG U28 (
      ._PH(_out_dcd[27]),
      .PH_next(out_dcd[28]),
      .data_in(data[28]),
      ._data_in(_data[28]),
      ._data_sel_out(_data_sel[28]),
      .data_sel_out(data_sel[28]),
      .sel(sel[28])
  );
  EC_5_VG U29 (
      ._PH(_out_dcd[28]),
      .PH_next(out_dcd[29]),
      .data_in(data[29]),
      ._data_in(_data[29]),
      ._data_sel_out(_data_sel[29]),
      .data_sel_out(data_sel[29]),
      .sel(sel[29])
  );
  EC_5_VG U30 (
      ._PH(_out_dcd[29]),
      .PH_next(out_dcd[30]),
      .data_in(data[30]),
      ._data_in(_data[30]),
      ._data_sel_out(_data_sel[30]),
      .data_sel_out(data_sel[30]),
      .sel(sel[30])
  );
  EC_5_VG U31 (
      ._PH(_out_dcd[30]),
      .PH_next(out_dcd[31]),
      .data_in(data[31]),
      ._data_in(_data[31]),
      ._data_sel_out(_data_sel[31]),
      .data_sel_out(data_sel[31]),
      .sel(sel[31])
  );

endmodule : EC_6_VG


//systemVerilog HDL for "ITS3", "EC_5_VG" "systemVerilog"

module EC_5_VG (
    input  _PH,
    input  PH_next,
    input  data_in,
    input  _data_in,
    output _data_sel_out,
    output data_sel_out,
    output sel
);

  assign sel = !(_PH | PH_next);
  assign   _data_sel_out = !(_data_in & sel);
  assign    data_sel_out = !(data_in & sel);
endmodule : EC_5_VG



//systemVerilog HDL for "ITS3", "MUX_5_VG" "systemVerilog"


module MUX_5_VG (
    input [31:0] data_sel,
    output data_out
);



  MUX_4_VG U0 (
      .data_sel_0  (data_sel[0]),
      .data_sel_1  (data_sel[1]),
      .data_sel_0_1(data_0_1)
  );
  MUX_4_VG U1 (
      .data_sel_0  (data_sel[2]),
      .data_sel_1  (data_sel[3]),
      .data_sel_0_1(data_2_3)
  );
  MUX_4_VG U2 (
      .data_sel_0  (data_sel[4]),
      .data_sel_1  (data_sel[5]),
      .data_sel_0_1(data_4_5)
  );
  MUX_4_VG U3 (
      .data_sel_0  (data_sel[6]),
      .data_sel_1  (data_sel[7]),
      .data_sel_0_1(data_6_7)
  );
  MUX_4_VG U4 (
      .data_sel_0  (data_sel[8]),
      .data_sel_1  (data_sel[9]),
      .data_sel_0_1(data_8_9)
  );
  MUX_4_VG U5 (
      .data_sel_0  (data_sel[10]),
      .data_sel_1  (data_sel[11]),
      .data_sel_0_1(data_10_11)
  );
  MUX_4_VG U6 (
      .data_sel_0  (data_sel[12]),
      .data_sel_1  (data_sel[13]),
      .data_sel_0_1(data_12_13)
  );
  MUX_4_VG U7 (
      .data_sel_0  (data_sel[14]),
      .data_sel_1  (data_sel[15]),
      .data_sel_0_1(data_14_15)
  );
  MUX_4_VG U8 (
      .data_sel_0  (data_sel[16]),
      .data_sel_1  (data_sel[17]),
      .data_sel_0_1(data_16_17)
  );
  MUX_4_VG U9 (
      .data_sel_0  (data_sel[18]),
      .data_sel_1  (data_sel[19]),
      .data_sel_0_1(data_18_19)
  );
  MUX_4_VG U10 (
      .data_sel_0  (data_sel[20]),
      .data_sel_1  (data_sel[21]),
      .data_sel_0_1(data_20_21)
  );
  MUX_4_VG U11 (
      .data_sel_0  (data_sel[22]),
      .data_sel_1  (data_sel[23]),
      .data_sel_0_1(data_22_23)
  );
  MUX_4_VG U12 (
      .data_sel_0  (data_sel[24]),
      .data_sel_1  (data_sel[25]),
      .data_sel_0_1(data_24_25)
  );
  MUX_4_VG U13 (
      .data_sel_0  (data_sel[26]),
      .data_sel_1  (data_sel[27]),
      .data_sel_0_1(data_26_27)
  );
  MUX_4_VG U14 (
      .data_sel_0  (data_sel[28]),
      .data_sel_1  (data_sel[29]),
      .data_sel_0_1(data_28_29)
  );
  MUX_4_VG U15 (
      .data_sel_0  (data_sel[30]),
      .data_sel_1  (data_sel[31]),
      .data_sel_0_1(data_30_31)
  );


  MUX_4_VG U16 (
      .data_sel_0  (data_0_1),
      .data_sel_1  (data_2_3),
      .data_sel_0_1(data_0_3)
  );
  MUX_4_VG U17 (
      .data_sel_0  (data_4_5),
      .data_sel_1  (data_6_7),
      .data_sel_0_1(data_4_7)
  );
  MUX_4_VG U18 (
      .data_sel_0  (data_8_9),
      .data_sel_1  (data_10_11),
      .data_sel_0_1(data_8_11)
  );
  MUX_4_VG U19 (
      .data_sel_0  (data_12_13),
      .data_sel_1  (data_14_15),
      .data_sel_0_1(data_12_15)
  );
  MUX_4_VG U20 (
      .data_sel_0  (data_16_17),
      .data_sel_1  (data_18_19),
      .data_sel_0_1(data_16_19)
  );
  MUX_4_VG U21 (
      .data_sel_0  (data_20_21),
      .data_sel_1  (data_22_23),
      .data_sel_0_1(data_20_23)
  );
  MUX_4_VG U22 (
      .data_sel_0  (data_24_25),
      .data_sel_1  (data_26_27),
      .data_sel_0_1(data_24_27)
  );
  MUX_4_VG U23 (
      .data_sel_0  (data_28_29),
      .data_sel_1  (data_30_31),
      .data_sel_0_1(data_28_31)
  );

  MUX_4_VG U24 (
      .data_sel_0  (data_0_3),
      .data_sel_1  (data_4_7),
      .data_sel_0_1(data_0_7)
  );
  MUX_4_VG U25 (
      .data_sel_0  (data_8_11),
      .data_sel_1  (data_12_15),
      .data_sel_0_1(data_8_15)
  );
  MUX_4_VG U26 (
      .data_sel_0  (data_16_19),
      .data_sel_1  (data_20_23),
      .data_sel_0_1(data_16_23)
  );
  MUX_4_VG U27 (
      .data_sel_0  (data_24_27),
      .data_sel_1  (data_28_31),
      .data_sel_0_1(data_24_31)
  );

  MUX_4_VG U28 (
      .data_sel_0  (data_0_7),
      .data_sel_1  (data_8_15),
      .data_sel_0_1(data_0_15)
  );
  MUX_4_VG U29 (
      .data_sel_0  (data_16_23),
      .data_sel_1  (data_24_31),
      .data_sel_0_1(data_16_31)
  );


  MUX_4_VG U30 (
      .data_sel_0  (data_0_15),
      .data_sel_1  (data_16_31),
      .data_sel_0_1(data_out)
  );


endmodule : MUX_5_VG



//systemVerilog HDL for "ITS3", "MUX_4_VG" "systemVerilog"


module MUX_4_VG (
    input  data_sel_0,
    input  data_sel_1,
    output data_sel_0_1
);
  assign data_sel_0_1 = data_sel_0 & data_sel_1;
endmodule : MUX_4_VG


//systemVerilog HDL for "ITS3", "PLL_lock_det_1_VG" "systemVerilog"
`timescale 1ns / 10fs

module PLL_lock_det_1_VG (
    input  clk_ref,
    input  clk_fb,
    input  RN,
    output instant_lock

);
  /*
PD_2_VG U0 (.in_dcd(!q1) ,         .out_dcd(clk_fb_640M) , .RN(RN_com), .q_pd(q1));
PD_2_VG U1 (.in_dcd(!q2) ,         .out_dcd(q1) ,          .RN(RN_com), .q_pd(q2));
PD_2_VG U2 (.in_dcd(!q3) ,         .out_dcd(q2) ,          .RN(RN_com), .q_pd(q3));
PD_2_VG U3 (.in_dcd(!clk_fb_40M) , .out_dcd(q3) ,          .RN(RN_com), .q_pd(clk_fb_40M));

*/

  assign #0.03 clk_ref_del = clk_ref;
  assign #0.03 clk_fb_del  = clk_fb;


  PD_2_VG U4 (
      .in_dcd(1'b1),
      .out_dcd(clk_ref),
      .RN(RN_com),
      .q_pd(up)
  );
  PD_2_VG U5 (
      .in_dcd(1'b1),
      .out_dcd(clk_fb),
      .RN(RN_com),
      .q_pd(down)
  );
  assign #0.01 RN_com = RN & !(up & down);
  PD_2_VG U6 (
      .in_dcd(up),
      .out_dcd(clk_ref_del),
      .RN(RN),
      .q_pd(lock_ref)
  );
  PD_2_VG U7 (
      .in_dcd(down),
      .out_dcd(clk_fb_del),
      .RN(RN),
      .q_pd(lock_fb)
  );

  assign instant_lock = (!lock_ref) & (!lock_fb);
endmodule : PLL_lock_det_1_VG



