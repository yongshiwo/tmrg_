// Author: V. Gromov

module GWT_CC_3_VG ( _driver_out, clk_320MHz_PLL, clk_640MHz_PLL,
     clock_read, dllLate, driver_out, instant_lock_PLL, sel, vcntr_PLL,
     vcntr_clean_PLL, GNDGWT, VDDGWT, VSS, Vcntr, curr_ref, in_dl_320M,
     in_dl_640M, CP_cur, GWT_en, RN, _data, adj_cp, adj_vco, cap_large,
     cap_small, clk_ref_320MHz, data, dllForceDown, en_pll, high_BW_en,
     icp, res, rst_vcntr_vdd_DLL, rst_vcntr_vdd_PLL, start_up_En );

output  _driver_out, clk_320MHz_PLL, clk_640MHz_PLL, clock_read,
     dllLate, driver_out, instant_lock_PLL, vcntr_PLL, vcntr_clean_PLL;

inout  GNDGWT, VDDGWT, VSS, Vcntr, curr_ref, in_dl_320M, in_dl_640M;

input  GWT_en, RN, clk_ref_320MHz, dllForceDown, en_pll, high_BW_en,
     rst_vcntr_vdd_DLL, rst_vcntr_vdd_PLL, start_up_En;

output [15:0]  sel;

input [3:0]  adj_vco;
input [15:0]  data;
input [15:0]  _data;
input [3:0]  cap_small;
input [3:0]  adj_cp;
input [2:0]  icp;
input [2:0]  CP_cur;
input [3:0]  cap_large;
input [3:0]  res;


CORE_ana_tpx4_11_VG Core_analog ( .curr_ref(curr_ref), .in_dl_320M(in_dl_320M),
     .PH_15_del_B(net30), ._PH_15_B(net31), .PH_14_del_B(net32),
     ._PH_14_B(net33), .PH_13_del_B(net34), ._PH_13_B(net35),
     .PH_12_del_B(net36), ._PH_12_B(net37), .PH_11_del_B(net38),
     ._PH_11_B(net39), .PH_10_del_B(net40), ._PH_10_B(net41),
     .PH_9_del_B(net42), ._PH_9_B(net43), .PH_8_del_B(net44),
     ._PH_8_B(net45), .PH_7_del_B(net46), ._PH_7_B(net47),
     .PH_6_del_B(net48), ._PH_6_B(net49), .PH_5_del_B(net50),
     ._PH_5_B(net51), .PH_4_del_B(net52), ._PH_4_B(net53),
     .PH_3_del_B(net54), ._PH_3_B(net55), .PH_2_del_B(net56),
     ._PH_2_B(net57), .PH_1_del_B(net58), ._PH_1_B(net59),
     .PH_0_del_B(net60), ._PH_0_B(net61), .PD_in_del_B(net62),
     ._PD_in_A(net63), ._driver_out(_driver_out),
     .driver_out(driver_out), .dllLate(dllLate), .CP_cur(CP_cur[2:0]),
     .RN_B(RN), ._vcntrForceDown(GWT_en), .dllForceDown(dllForceDown),
     .rst_vcntr_vdd(rst_vcntr_vdd_DLL), .start_up_En(start_up_En),
     .VSS_DLL(GNDGWT), .VDD(VDDGWT), .VSS(VSS), .RN_A(RN),
     ._PH_0_A(net77), ._PH_1_A(net78), ._PH_2_A(net79),
     ._PH_3_A(net80), ._PH_4_A(net81), ._PH_5_A(net82),
     ._PH_6_A(net83), ._PH_7_A(net84), ._PH_8_A(net85),
     ._PH_9_A(net86), ._PH_10_A(net87), ._PH_11_A(net88),
     ._PH_12_A(net89), ._PH_13_A(net90), ._PH_14_A(net91),
     ._PH_15_A(net92), ._PD_in_B(net93), .PD_in_del_A(net94),
     .PH_0_del_A(net95), .PH_1_del_A(net96), .PH_2_del_A(net97),
     .PH_3_del_A(net98), .PH_4_del_A(net99), .PH_5_del_A(net100),
     .PH_6_del_A(net101), .PH_7_del_A(net102), .PH_8_del_A(net103),
     .PH_9_del_A(net104), .PH_10_del_A(net105), .PH_11_del_A(net106),
     .PH_12_del_A(net107), .PH_13_del_A(net108), .PH_14_del_A(net109),
     .PH_15_del_A(net110), ._data_out(net111), .data_out(net112),
     .data(data[15:0]), .Vcntr(Vcntr), ._data(_data[15:0]),
     .sel(sel[15:0]), .in_dl_640M(in_dl_640M));

 PLL_tpx4_3_VG pll_gwt ( .vcntr_clean(vcntr_clean_PLL), .VDD(VDDGWT),
     .VSS_PLL(GNDGWT), .VSS(VSS), .clk_320MHz(clk_320MHz_PLL),
     .clk_640MHz(clk_640MHz_PLL), .instant_lock(instant_lock_PLL),
     .vcntr(vcntr_PLL), .icp(icp[2:0]), .RN(RN), .adj_cp(adj_cp[3:0]),
     .adj_vco(adj_vco[3:0]), .cap_large(cap_large[3:0]),
     .cap_small(cap_small[3:0]), .clk_ref(clk_ref_320MHz),
     .div_2_ON(1'b1), .en_pll(en_pll), .res(res[3:0]),
     .rst_vcntr_vdd(rst_vcntr_vdd_PLL));
clock_router_1_VG clock_router ( .VSS(GNDGWT), .VDD(VDDGWT), .en_pll(en_pll),
     .clock_read(clock_read), .in_dl_320M(in_dl_320M),
     .in_dl_640M(in_dl_640M), .clk_320MHz(clk_320MHz_PLL),
     .clk_640MHz(clk_640MHz_PLL), .clk_ref(clk_ref_320MHz),
     .high_BW_en(high_BW_en));

endmodule

module CORE_ana_tpx4_11_VG ( PD_in_del_A, PD_in_del_B, PH_0_del_A,
     PH_0_del_B, PH_1_del_A, PH_1_del_B, PH_2_del_A, PH_2_del_B,
     PH_3_del_A, PH_3_del_B, PH_4_del_A, PH_4_del_B, PH_5_del_A,
     PH_5_del_B, PH_6_del_A, PH_6_del_B, PH_7_del_A, PH_7_del_B,
     PH_8_del_A, PH_8_del_B, PH_9_del_A, PH_9_del_B, PH_10_del_A,
     PH_10_del_B, PH_11_del_A, PH_11_del_B, PH_12_del_A, PH_12_del_B,
     PH_13_del_A, PH_13_del_B, PH_14_del_A, PH_14_del_B, PH_15_del_A,
     PH_15_del_B, _PD_in_A, _PD_in_B, _PH_0_A, _PH_0_B, _PH_1_A,
     _PH_1_B, _PH_2_A, _PH_2_B, _PH_3_A, _PH_3_B, _PH_4_A, _PH_4_B,
     _PH_5_A, _PH_5_B, _PH_6_A, _PH_6_B, _PH_7_A, _PH_7_B, _PH_8_A,
     _PH_8_B, _PH_9_A, _PH_9_B, _PH_10_A, _PH_10_B, _PH_11_A, _PH_11_B,
     _PH_12_A, _PH_12_B, _PH_13_A, _PH_13_B, _PH_14_A, _PH_14_B,
     _PH_15_A, _PH_15_B, _data_out, _driver_out, data_out, dllLate,
     driver_out, sel, VDD, VSS, VSS_DLL, Vcntr, curr_ref, CP_cur, RN_A,
     RN_B, _data, _vcntrForceDown, data, dllForceDown, in_dl_320M,
     in_dl_640M, rst_vcntr_vdd, start_up_En );

output  PD_in_del_A, PD_in_del_B, PH_0_del_A, PH_0_del_B, PH_1_del_A,
     PH_1_del_B, PH_2_del_A, PH_2_del_B, PH_3_del_A, PH_3_del_B,
     PH_4_del_A, PH_4_del_B, PH_5_del_A, PH_5_del_B, PH_6_del_A,
     PH_6_del_B, PH_7_del_A, PH_7_del_B, PH_8_del_A, PH_8_del_B,
     PH_9_del_A, PH_9_del_B, PH_10_del_A, PH_10_del_B, PH_11_del_A,
     PH_11_del_B, PH_12_del_A, PH_12_del_B, PH_13_del_A, PH_13_del_B,
     PH_14_del_A, PH_14_del_B, PH_15_del_A, PH_15_del_B, _PD_in_A,
     _PD_in_B, _PH_0_A, _PH_0_B, _PH_1_A, _PH_1_B, _PH_2_A, _PH_2_B,
     _PH_3_A, _PH_3_B, _PH_4_A, _PH_4_B, _PH_5_A, _PH_5_B, _PH_6_A,
     _PH_6_B, _PH_7_A, _PH_7_B, _PH_8_A, _PH_8_B, _PH_9_A, _PH_9_B,
     _PH_10_A, _PH_10_B, _PH_11_A, _PH_11_B, _PH_12_A, _PH_12_B,
     _PH_13_A, _PH_13_B, _PH_14_A, _PH_14_B, _PH_15_A, _PH_15_B,
     _data_out, _driver_out, data_out, dllLate, driver_out;

inout  VDD, VSS, VSS_DLL, Vcntr, curr_ref;

input  RN_A, RN_B, _vcntrForceDown, dllForceDown, in_dl_320M,
     in_dl_640M, rst_vcntr_vdd, start_up_En;

output [15:0]  sel;

input [15:0]  _data;
input [15:0]  data;
input [2:0]  CP_cur;

wire Q_cp_A,Q_cp_B;
assign dllLate = Q_cp_A | Q_cp_B;

logic test;
assign test = ~(dllLate & _vcntrForceDown & ~(dllForceDown & start_up_En));

VCDL_tpx4_8_VG dll_640 ( .VSS_DLL(VSS_DLL), .Q_cp(Q_cp_A), .RN(RN_A),
     ._Q_cp(_Q_cp_A), .VSS(net023), .VDD(VDD), .PD_in_del(PD_in_del_A),
     .PH_0_del(PH_0_del_A), .PH_1_del(PH_1_del_A),
     .PH_2_del(PH_2_del_A), .PH_3_del(PH_3_del_A),
     .PH_4_del(PH_4_del_A), .PH_5_del(PH_5_del_A),
     .PH_6_del(PH_6_del_A), .PH_7_del(PH_7_del_A),
     .PH_8_del(PH_8_del_A), .PH_9_del(PH_9_del_A),
     .PH_10_del(PH_10_del_A), .PH_11_del(PH_11_del_A),
     .PH_12_del(PH_12_del_A), .PH_13_del(PH_13_del_A),
     .PH_14_del(PH_14_del_A), .PH_15_del(PH_15_del_A),
     ._PD_in(_PD_in_A), ._PH_0(_PH_0_A), ._PH_1(_PH_1_A),
     ._PH_2(_PH_2_A), ._PH_3(_PH_3_A), ._PH_4(_PH_4_A),
     ._PH_5(_PH_5_A), ._PH_6(_PH_6_A), ._PH_7(_PH_7_A),
     ._PH_8(_PH_8_A), ._PH_9(_PH_9_A), ._PH_10(_PH_10_A),
     ._PH_11(_PH_11_A), ._PH_12(_PH_12_A), ._PH_13(_PH_13_A),
     ._PH_14(_PH_14_A), ._PH_15(_PH_15_A), .Vcntr(Vcntr),
     .in_dl(in_dl_640M));

VCDL_tpx4_7_VG dll_320 ( .VSS_DLL(VSS_DLL), .Q_cp(Q_cp_B), .RN(RN_B),
     ._Q_cp(_Q_cp_B), .VSS(net025), .VDD(VDD), .PD_in_del(PD_in_del_B),
     .PH_0_del(PH_0_del_B), .PH_1_del(PH_1_del_B),
     .PH_2_del(PH_2_del_B), .PH_3_del(PH_3_del_B),
     .PH_4_del(PH_4_del_B), .PH_5_del(PH_5_del_B),
     .PH_6_del(PH_6_del_B), .PH_7_del(PH_7_del_B),
     .PH_8_del(PH_8_del_B), .PH_9_del(PH_9_del_B),
     .PH_10_del(PH_10_del_B), .PH_11_del(PH_11_del_B),
     .PH_12_del(PH_12_del_B), .PH_13_del(PH_13_del_B),
     .PH_14_del(PH_14_del_B), .PH_15_del(PH_15_del_B),
     ._PD_in(_PD_in_B), ._PH_0(_PH_0_B), ._PH_1(_PH_1_B),
     ._PH_2(_PH_2_B), ._PH_3(_PH_3_B), ._PH_4(_PH_4_B),
     ._PH_5(_PH_5_B), ._PH_6(_PH_6_B), ._PH_7(_PH_7_B),
     ._PH_8(_PH_8_B), ._PH_9(_PH_9_B), ._PH_10(_PH_10_B),
     ._PH_11(_PH_11_B), ._PH_12(_PH_12_B), ._PH_13(_PH_13_B),
     ._PH_14(_PH_14_B), ._PH_15(_PH_15_B), .Vcntr(Vcntr),
     .in_dl(in_dl_320M));
EC_MUX_tpx4_2_VG gwt_mux ( ._PD_in_A(_PD_in_A), .PD_in_del_A(PD_in_del_A),
     ._PH_0_A(_PH_0_A), .PH_0_del_A(PH_0_del_A), ._PH_1_A(_PH_1_A),
     .PH_1_del_A(PH_1_del_A), ._PH_2_A(_PH_2_A),
     .PH_2_del_A(PH_2_del_A), ._PH_3_A(_PH_3_A),
     .PH_3_del_A(PH_3_del_A), ._PH_4_A(_PH_4_A),
     .PH_4_del_A(PH_4_del_A), ._PH_5_A(_PH_5_A),
     .PH_5_del_A(PH_5_del_A), ._PH_6_A(_PH_6_A),
     .PH_6_del_A(PH_6_del_A), ._PH_7_A(_PH_7_A),
     .PH_7_del_A(PH_7_del_A), ._PH_8_A(_PH_8_A),
     .PH_8_del_A(PH_8_del_A), ._PH_9_A(_PH_9_A),
     .PH_9_del_A(PH_9_del_A), ._PH_10_A(_PH_10_A),
     .PH_10_del_A(PH_10_del_A), ._PH_11_A(_PH_11_A),
     .PH_11_del_A(PH_11_del_A), ._PH_12_A(_PH_12_A),
     .PH_12_del_A(PH_12_del_A), ._PH_13_A(_PH_13_A),
     .PH_13_del_A(PH_13_del_A), ._PH_14_A(_PH_14_A),
     .PH_14_del_A(PH_14_del_A), ._PH_15_A(_PH_15_A),
     .PH_15_del_B(PH_15_del_B), ._PD_in_B(_PD_in_B), ._PH_0_B(_PH_0_B),
     ._PH_1_B(_PH_1_B), ._PH_2_B(_PH_2_B), ._PH_3_B(_PH_3_B),
     ._PH_4_B(_PH_4_B), ._PH_5_B(_PH_5_B), ._PH_6_B(_PH_6_B),
     ._PH_7_B(_PH_7_B), ._PH_8_B(_PH_8_B), ._PH_9_B(_PH_9_B),
     ._PH_10_B(_PH_10_B), ._PH_11_B(_PH_11_B), ._PH_12_B(_PH_12_B),
     ._PH_13_B(_PH_13_B), ._PH_14_B(_PH_14_B), ._PH_15_B(_PH_15_B),
     .PH_14_del_B(PH_14_del_B), .PH_13_del_B(PH_13_del_B),
     .PH_12_del_B(PH_12_del_B), .PH_11_del_B(PH_11_del_B),
     .PH_10_del_B(PH_10_del_B), .PH_9_del_B(PH_9_del_B),
     .PH_8_del_B(PH_8_del_B), .PH_7_del_B(PH_7_del_B),
     .PH_6_del_B(PH_6_del_B), .PH_5_del_B(PH_5_del_B),
     .PH_4_del_B(PH_4_del_B), .PH_3_del_B(PH_3_del_B),
     .PH_2_del_B(PH_2_del_B), .PH_1_del_B(PH_1_del_B),
     .PH_0_del_B(PH_0_del_B), .PD_in_del_B(PD_in_del_B),
     .PH_15_del_A(PH_15_del_A), .sel_0(sel[0]), .sel_1(sel[1]),
     .sel_2(sel[2]), .sel_3(sel[3]), .sel_4(sel[4]), .sel_5(sel[5]),
     .sel_6(sel[6]), .sel_7(sel[7]), .sel_8(sel[8]), .sel_9(sel[9]),
     .sel_10(sel[10]), .sel_11(sel[11]), .sel_12(sel[12]),
     .sel_13(sel[13]), .sel_14(sel[14]), .sel_15(sel[15]),
     ._data_out(_driver_out), .VSS(VSS_DLL), .VDD(VDD),
     .data_out(driver_out), ._data_0(_data[0]), ._data_1(_data[1]),
     ._data_2(_data[2]), ._data_3(_data[3]), ._data_4(_data[4]),
     ._data_5(_data[5]), ._data_6(_data[6]), ._data_7(_data[7]),
     ._data_8(_data[8]), ._data_9(_data[9]), ._data_10(_data[10]),
     ._data_11(_data[11]), ._data_12(_data[12]), ._data_13(_data[13]),
     ._data_14(_data[14]), ._data_15(_data[15]), .data_0(data[0]),
     .data_1(data[1]), .data_2(data[2]), .data_3(data[3]),
     .data_4(data[4]), .data_5(data[5]), .data_6(data[6]),
     .data_7(data[7]), .data_8(data[8]), .data_9(data[9]),
     .data_10(data[10]), .data_11(data[11]), .data_12(data[12]),
     .data_13(data[13]), .data_14(data[14]), .data_15(data[15]));



endmodule


`define DLL_PH #10ps
//`define DLL_NEG_PH #5ps
`define DLL_NEG_PH #10ps

module VCDL_tpx4_7_VG ( PD_in_del, PH_0_del, PH_1_del, PH_2_del, PH_3_del, PH_4_del,
PH_5_del, PH_6_del, PH_7_del, PH_8_del, PH_9_del, PH_10_del, PH_11_del, PH_12_del,
PH_13_del, PH_14_del, PH_15_del, Q_cp, _PD_in, _PH_0, _PH_1, _PH_2, _PH_3, _PH_4,
_PH_5, _PH_6, _PH_7, _PH_8, _PH_9, _PH_10, _PH_11, _PH_12, _PH_13, _PH_14, _PH_15,
_Q_cp, VDD, VSS, VSS_DLL, RN, Vcntr, in_dl );

  output logic _PH_13;
  output logic _PH_3;
  output logic PH_10_del;
  output logic PH_14_del;
  output logic PH_11_del;
  output logic _PH_9;
  output logic _PH_15;
  input in_dl;
  input RN;
  output logic PH_5_del;
  output logic _PH_10;
  output logic PH_9_del;
  output logic _PH_4;
  output logic _PH_7;
  output logic PH_6_del;
  inout VDD;
  output logic PH_8_del;
  output _Q_cp;
  output logic PH_13_del;
  output logic _PH_12;
  output logic _PH_8;
  output logic PH_4_del;
  output logic PH_12_del;
  input Vcntr;
  output logic PH_15_del;
  inout VSS_DLL;
  output logic _PH_5;
  output logic PD_in_del;
  output logic PH_3_del;
  output logic Q_cp;
  output logic PH_0_del;
  output logic PH_2_del;
  output logic _PH_11;
  output logic PH_1_del;
  output logic _PH_0;
  output logic _PH_1;
  output logic PH_7_del;
  output logic _PH_14;
  output logic _PD_in;
  output logic _PH_2;
  inout VSS;
  output logic _PH_6;

  logic [16:0] clk_out_int;

  always_comb begin
    PD_in_del  <= `DLL_PH clk_out_int[0];
    _PD_in	<= #0ps ~clk_out_int[0];
    PH_0_del   <= `DLL_PH clk_out_int[1];
    _PH_0      <= `DLL_NEG_PH ~clk_out_int[1];
    PH_1_del   <= `DLL_PH clk_out_int[2];
    _PH_1      <= `DLL_NEG_PH ~clk_out_int[2];
    PH_2_del   <= `DLL_PH clk_out_int[3];
    _PH_2      <= `DLL_NEG_PH ~clk_out_int[3];
    PH_3_del   <= `DLL_PH clk_out_int[4];
    _PH_3      <= `DLL_NEG_PH ~clk_out_int[4];
    PH_4_del   <= `DLL_PH clk_out_int[5];
    _PH_4      <= `DLL_NEG_PH ~clk_out_int[5];
    PH_5_del   <= `DLL_PH clk_out_int[6];
    _PH_5      <= `DLL_NEG_PH ~clk_out_int[6];
    PH_6_del   <= `DLL_PH clk_out_int[7];
    _PH_6      <= `DLL_NEG_PH ~clk_out_int[7];
    PH_7_del   <= `DLL_PH clk_out_int[8];
    _PH_7      <= `DLL_NEG_PH ~clk_out_int[8];
    PH_8_del   <= `DLL_PH clk_out_int[9];
    _PH_8      <= `DLL_NEG_PH ~clk_out_int[9];
    PH_9_del   <= `DLL_PH clk_out_int[10];
    _PH_9      <= `DLL_NEG_PH ~clk_out_int[10];
    PH_10_del  <= `DLL_PH clk_out_int[11];
    _PH_10     <= `DLL_NEG_PH ~clk_out_int[11];
    PH_11_del  <= `DLL_PH clk_out_int[12];
    _PH_11     <= `DLL_NEG_PH ~clk_out_int[12];
    PH_12_del  <= `DLL_PH clk_out_int[13];
    _PH_12     <= `DLL_NEG_PH ~clk_out_int[13];
    PH_13_del  <= `DLL_PH clk_out_int[14];
    _PH_13     <= `DLL_NEG_PH ~clk_out_int[14];
    PH_14_del  <= `DLL_PH clk_out_int[15];
    _PH_14     <= `DLL_NEG_PH ~clk_out_int[15];
    PH_15_del  <= #20ps clk_out_int[16];
    _PH_15     <= `DLL_NEG_PH ~clk_out_int[16];
  end

  //Functionality to be done
  `ifndef SYNTHESIS
  GWT_DLL_xl #(
    .NUM_PHASES(16),
    .CLK_PERIOD(3.125ns))
  gwt_dll_320
  (
	.in_dl(in_dl),
	.rst(RN),
	.dllReset2vdd(0),
	.clk_out(clk_out_int)
  );
  
  always @(posedge PH_15_del or negedge RN)
  begin
  	if (!RN)
		Q_cp <= 0;
	else
		Q_cp <=	PD_in_del;
  end

  `endif

endmodule: VCDL_tpx4_7_VG

module VCDL_tpx4_8_VG ( PD_in_del, PH_0_del, PH_1_del, PH_2_del, PH_3_del, PH_4_del,
  PH_5_del, PH_6_del, PH_7_del, PH_8_del, PH_9_del, PH_10_del, PH_11_del, PH_12_del,
  PH_13_del, PH_14_del, PH_15_del, Q_cp, _PD_in, _PH_0, _PH_1, _PH_2, _PH_3, _PH_4,
  _PH_5, _PH_6, _PH_7, _PH_8, _PH_9, _PH_10, _PH_11, _PH_12, _PH_13, _PH_14, _PH_15,
  _Q_cp, VDD, VSS, VSS_DLL, RN, Vcntr, in_dl );

  output logic _PH_13;
  output logic _PH_3;
  output logic PH_10_del;
  output logic PH_14_del;
  output logic PH_11_del;
  output logic _PH_9;
  output logic _PH_15;
  input in_dl;
  input RN;
  output logic PH_5_del;
  output logic _PH_10;
  output logic PH_9_del;
  output logic _PH_4;
  output logic _PH_7;
  output logic PH_6_del;
  inout VDD;
  output logic PH_8_del;
  output _Q_cp;
  output logic PH_13_del;
  output logic _PH_12;
  output logic _PH_8;
  output logic PH_4_del;
  output logic PH_12_del;
  input Vcntr;
  output logic PH_15_del;
  inout VSS_DLL;
  output logic _PH_5;
  output logic PD_in_del;
  output logic PH_3_del;
  output logic Q_cp;
  output logic PH_0_del;
  output logic PH_2_del;
  output logic _PH_11;
  output logic PH_1_del;
  output logic _PH_0;
  output logic _PH_1;
  output logic PH_7_del;
  output logic _PH_14;
  output logic _PD_in;
  output logic _PH_2;
  inout VSS;
  output logic _PH_6;

  logic [16:0] clk_out_int;

  always_comb begin
    PD_in_del  <= `DLL_PH clk_out_int[0];
    _PD_in     <= #5ps ~clk_out_int[0];
    PH_0_del   <= `DLL_PH clk_out_int[1];
    _PH_0      <= `DLL_NEG_PH ~clk_out_int[1];
    PH_1_del   <= `DLL_PH clk_out_int[2];
    _PH_1      <= `DLL_NEG_PH ~clk_out_int[2];
    PH_2_del   <= `DLL_PH clk_out_int[3];
    _PH_2      <= `DLL_NEG_PH ~clk_out_int[3];
    PH_3_del   <= `DLL_PH clk_out_int[4];
    _PH_3      <= `DLL_NEG_PH ~clk_out_int[4];
    PH_4_del   <= `DLL_PH clk_out_int[5];
    _PH_4      <= `DLL_NEG_PH ~clk_out_int[5];
    PH_5_del   <= `DLL_PH clk_out_int[6];
    _PH_5      <= `DLL_NEG_PH ~clk_out_int[6];
    PH_6_del   <= `DLL_PH clk_out_int[7];
    _PH_6      <= `DLL_NEG_PH ~clk_out_int[7];
    PH_7_del   <= `DLL_PH clk_out_int[8];
    _PH_7      <= `DLL_NEG_PH ~clk_out_int[8];
    PH_8_del   <= `DLL_PH clk_out_int[9];
    _PH_8      <= `DLL_NEG_PH ~clk_out_int[9];
    PH_9_del   <= `DLL_PH clk_out_int[10];
    _PH_9      <= `DLL_NEG_PH ~clk_out_int[10];
    PH_10_del  <= `DLL_PH clk_out_int[11];
    _PH_10     <= `DLL_NEG_PH ~clk_out_int[11];
    PH_11_del  <= `DLL_PH clk_out_int[12];
    _PH_11     <= `DLL_NEG_PH ~clk_out_int[12];
    PH_12_del  <= `DLL_PH clk_out_int[13];
    _PH_12     <= `DLL_NEG_PH ~clk_out_int[13];
    PH_13_del  <= `DLL_PH clk_out_int[14];
    _PH_13     <= `DLL_NEG_PH ~clk_out_int[14];
    PH_14_del  <= `DLL_PH clk_out_int[15];
    _PH_14     <= `DLL_NEG_PH ~clk_out_int[15];
    PH_15_del  <= #15ps clk_out_int[16];
    _PH_15     <= `DLL_NEG_PH ~clk_out_int[16];
  end

  //Functionality to be done
  `ifndef SYNTHESIS
  GWT_DLL_xl #(
  .NUM_PHASES(16),
  .CLK_PERIOD(1.5625ns))
  gwt_dll_640
  (
  .in_dl(in_dl),
  .rst(RN),
  .dllReset2vdd(0),
  .clk_out(clk_out_int)
  );
  
  always @(posedge PH_15_del or negedge RN)
  begin
  	if (!RN)
		Q_cp <= 0;
	else
		Q_cp <=	PD_in_del;
  end
  
  
  `endif

endmodule: VCDL_tpx4_8_VG





module clock_router_1_VG ( clock_read, in_dl_320M, in_dl_640M, VDD, VSS, clk_320MHz,
	clk_640MHz, clk_ref, en_pll, high_BW_en );

	input clk_ref;
	input clk_320MHz;
	input high_BW_en;
	input clk_640MHz;
	output logic in_dl_640M;
	output logic clock_read;
	inout VDD;
	output logic in_dl_320M;
	input en_pll;
	inout VSS;

	always_comb begin
		case ({en_pll, high_BW_en})
			2'b00: begin
				clock_read = clk_ref;
				in_dl_640M = 0;
				in_dl_320M = clk_ref;
			end
			2'b01: begin
				clock_read = clk_ref;
				in_dl_640M = 0;
				in_dl_320M = clk_ref;
			end
			2'b10: begin
				clock_read = clk_320MHz;
				in_dl_640M = 0;
				in_dl_320M = clk_320MHz;
			end
			2'b11: begin
				clock_read = clk_640MHz;
				in_dl_640M = clk_640MHz;
				in_dl_320M = 0;
			end
			default: ;
		endcase
	end

endmodule


`ifndef GWT_DLL_XL__SV__
`define GWT_DLL_XL__SV__



module GWT_DLL_xl
    #(
    parameter int NUM_PHASES = 16,
    parameter time CLK_PERIOD = 3.125ns,
    parameter real VCNTR_STEP = 100fs
    )
    (
    input in_dl,
    input rst,
    input dllReset2vdd,
    output logic [NUM_PHASES:0] clk_out
    );

    localparam time PHASE_DELAY = CLK_PERIOD / NUM_PHASES;
    localparam time DLL_MIN_RST_WIDTH = 600ns;

    logic[NUM_PHASES:0] clk_dll;

    // Outputs are x until reset is properly done
    assign clk_out   = clk_dll;

    real delay;
    initial delay = PHASE_DELAY - PHASE_DELAY/4;
    //Calculates the time Early and Late are high and injects a proportional time in the Digital Charge Pump
    always @ (posedge clk_dll[16] or posedge dllReset2vdd ) begin
        if (dllReset2vdd) begin
            delay = PHASE_DELAY - PHASE_DELAY/4;
        end else if (!clk_dll[0]) begin
            delay += VCNTR_STEP;
        end else begin
            delay -= VCNTR_STEP;
        end

    end

    // This models the DLL phase generation
    always_comb begin
        clk_dll[0] <= #(delay) in_dl;
        for (int i = 1; i <= NUM_PHASES; i++) begin
            clk_dll[i] <= #(delay) clk_dll[i-1];
        end
    end

endmodule: GWT_DLL_xl

`endif // GWT_DLL_XL__SV__






module ED_tpx4_3_VG ( _data_sel_out, data_sel_out, sel_A, sel_B, sel_com, VDD,
VSS, PH_in_del_A, PH_in_del_B, _PH_in_A, _PH_in_B, _data_in, data_in );

  output logic sel_B;
  output logic sel_A;
  input PH_in_del_B;
  input data_in;
  input _PH_in_B;
  inout VDD;
  input PH_in_del_A;
  input _data_in;
  input _PH_in_A;
  inout VSS;
  output logic data_sel_out;
  output logic _data_sel_out;
  output logic sel_com;

localparam time DELAY_GATES = 100ps;

logic phA, phB;
always_comb begin
	phA <= _PH_in_A | PH_in_del_A;
	phB <= _PH_in_B | PH_in_del_B;
	sel_com <= #(DELAY_GATES) ~(phA & phB);
	data_sel_out <= ~(sel_com & data_in);
	_data_sel_out <= ~(sel_com & _data_in);
end

endmodule: ED_tpx4_3_VG






module EC_MUX_tpx4_2_VG ( _data_out, data_out, sel_0, sel_1, sel_2, sel_3, sel_4,
sel_5, sel_6, sel_7, sel_8, sel_9, sel_10, sel_11, sel_12, sel_13, sel_14, sel_15,
VDD, VSS, PD_in_del_A, PD_in_del_B, PH_0_del_A, PH_0_del_B, PH_1_del_A, PH_1_del_B,
PH_2_del_A, PH_2_del_B, PH_3_del_A, PH_3_del_B, PH_4_del_A, PH_4_del_B, PH_5_del_A,
PH_5_del_B, PH_6_del_A, PH_6_del_B, PH_7_del_A, PH_7_del_B, PH_8_del_A, PH_8_del_B,
PH_9_del_A, PH_9_del_B, PH_10_del_A, PH_10_del_B, PH_11_del_A, PH_11_del_B,
PH_12_del_A, PH_12_del_B, PH_13_del_A, PH_13_del_B, PH_14_del_A, PH_14_del_B,
PH_15_del_A, PH_15_del_B, _PD_in_A, _PD_in_B, _PH_0_A, _PH_0_B, _PH_1_A, _PH_1_B,
_PH_2_A, _PH_2_B, _PH_3_A, _PH_3_B, _PH_4_A, _PH_4_B, _PH_5_A, _PH_5_B, _PH_6_A,
_PH_6_B, _PH_7_A, _PH_7_B, _PH_8_A, _PH_8_B, _PH_9_A, _PH_9_B, _PH_10_A, _PH_10_B,
_PH_11_A, _PH_11_B, _PH_12_A, _PH_12_B, _PH_13_A, _PH_13_B, _PH_14_A, _PH_14_B,
_PH_15_A, _PH_15_B, _data_0, _data_1, _data_2, _data_3, _data_4, _data_5, _data_6,
_data_7, _data_8, _data_9, _data_10, _data_11, _data_12, _data_13, _data_14,
_data_15, data_0, data_1, data_2, data_3, data_4, data_5, data_6, data_7, data_8,
data_9, data_10, data_11, data_12, data_13, data_14, data_15 );

  input _PH_6_B;
  input _PH_12_B;
  input _data_15;
  input PH_10_del_B;
  input PH_11_del_A;
  input _data_9;
  input PH_7_del_B;
  input _PH_2_A;
  input data_10;
  output sel_9;
  input PH_5_del_A;
  input _PH_8_B;
  input _PH_14_B;
  input _PH_13_A;
  output logic data_out;
  input PH_8_del_B;
  input _PH_1_A;
  output sel_3;
  input PH_6_del_A;
  input _data_6;
  input PH_9_del_A;
  input PH_15_del_B;
  input data_2;
  input data_3;
  output sel_15;
  input _data_4;
  input _data_1;
  output sel_5;
  input _PH_9_B;
  input PH_1_del_B;
  input _PD_in_B;
  inout VSS;
  input _PH_10_A;
  input PH_2_del_A;
  input PH_5_del_B;
  input _PH_11_A;
  input PH_12_del_A;
  input _PH_4_A;
  input PH_1_del_A;
  input _data_11;
  output sel_2;
  input PH_14_del_A;
  input PH_7_del_A;
  input PH_6_del_B;
  output sel_10;
  input PH_14_del_B;
  input _data_10;
  input PH_0_del_B;
  input PH_15_del_A;
  input _PH_7_B;
  input _PH_13_B;
  input data_13;
  output sel_12;
  input PH_13_del_A;
  input data_14;
  input _data_14;
  output sel_6;
  input _PH_3_A;
  input data_8;
  input data_5;
  input PH_4_del_B;
  input data_15;
  input data_11;
  input _PH_1_B;
  input data_6;
  input PH_9_del_B;
  input PH_8_del_A;
  input _PH_14_A;
  input _data_7;
  input data_1;
  output sel_14;
  output logic _data_out;
  input PH_11_del_B;
  output sel_8;
  input _PH_6_A;
  input PH_4_del_A;
  input _data_13;
  inout VDD;
  input _data_2;
  input _PH_4_B;
  output sel_7;
  output sel_1;
  input _PH_3_B;
  input _PH_7_A;
  input _data_5;
  input PH_0_del_A;
  input _PH_2_B;
  input _PH_15_B;
  input _data_12;
  input PH_3_del_B;
  input _PH_5_B;
  input _data_3;
  output sel_4;
  input data_4;
  output sel_13;
  input PH_3_del_A;
  input _PH_9_A;
  input _PH_12_A;
  input PH_13_del_B;
  input PD_in_del_A;
  output sel_0;
  input _data_8;
  input _PH_5_A;
  output sel_11;
  input PH_12_del_B;
  input data_12;
  input PH_10_del_A;
  input data_7;
  input PD_in_del_B;
  input _PH_11_B;
  input _data_0;
  input PH_2_del_B;
  input data_0;
  input _PD_in_A;
  input _PH_10_B;
  input _PH_0_B;
  input _PH_8_A;
  input data_9;
  input _PH_15_A;
  input _PH_0_A;

	logic [15:0] data_sel_out;
	logic [15:0] _data_sel_out;

	always_comb begin
		data_out=&(data_sel_out);
		_data_out=&(_data_sel_out);
	end

	ED_tpx4_3_VG I15(
		._data_sel_out(data_sel_out[15]),
		.data_sel_out(_data_sel_out[15]),
		.sel_com(sel_15),
		.PH_in_del_A(PH_15_del_A),
		.PH_in_del_B(PH_15_del_B),
		._PH_in_A(_PH_14_A),
		._PH_in_B(_PH_14_B),
		._data_in(_data_15),
		.data_in(data_15) );

	ED_tpx4_3_VG I14(
		._data_sel_out(data_sel_out[14]),
		.data_sel_out(_data_sel_out[14]),
		.sel_com(sel_14),
		.PH_in_del_A(PH_14_del_A),
		.PH_in_del_B(PH_14_del_B),
		._PH_in_A(_PH_13_A),
		._PH_in_B(_PH_13_B),
		._data_in(_data_14),
		.data_in(data_14) );

	ED_tpx4_3_VG I13(
		._data_sel_out(data_sel_out[13]),
		.data_sel_out(_data_sel_out[13]),
		.sel_com(sel_13),
		.PH_in_del_A(PH_13_del_A),
		.PH_in_del_B(PH_13_del_B),
		._PH_in_A(_PH_12_A),
		._PH_in_B(_PH_12_B),
		._data_in(_data_13),
		.data_in(data_13) );

	ED_tpx4_3_VG I12(
		._data_sel_out(data_sel_out[12]),
		.data_sel_out(_data_sel_out[12]),
		.sel_com(sel_12),
		.PH_in_del_A(PH_12_del_A),
		.PH_in_del_B(PH_12_del_B),
		._PH_in_A(_PH_11_A),
		._PH_in_B(_PH_11_B),
		._data_in(_data_12),
		.data_in(data_12) );

	ED_tpx4_3_VG I11(
		._data_sel_out(data_sel_out[11]),
		.data_sel_out(_data_sel_out[11]),
		.sel_com(sel_11),
		.PH_in_del_A(PH_11_del_A),
		.PH_in_del_B(PH_11_del_B),
		._PH_in_A(_PH_10_A),
		._PH_in_B(_PH_10_B),
		._data_in(_data_11),
		.data_in(data_11) );

	ED_tpx4_3_VG I10(
		._data_sel_out(data_sel_out[10]),
		.data_sel_out(_data_sel_out[10]),
		.sel_com(sel_10),
		.PH_in_del_A(PH_10_del_A),
		.PH_in_del_B(PH_10_del_B),
		._PH_in_A(_PH_9_A),
		._PH_in_B(_PH_9_B),
		._data_in(_data_10),
		.data_in(data_10) );

	ED_tpx4_3_VG I9(
		._data_sel_out(data_sel_out[9]),
		.data_sel_out(_data_sel_out[9]),
		.sel_com(sel_9),
		.PH_in_del_A(PH_9_del_A),
		.PH_in_del_B(PH_9_del_B),
		._PH_in_A(_PH_8_A),
		._PH_in_B(_PH_8_B),
		._data_in(_data_9),
		.data_in(data_9) );

	ED_tpx4_3_VG I8(
		._data_sel_out(data_sel_out[8]),
		.data_sel_out(_data_sel_out[8]),
		.sel_com(sel_8),
		.PH_in_del_A(PH_8_del_A),
		.PH_in_del_B(PH_8_del_B),
		._PH_in_A(_PH_7_A),
		._PH_in_B(_PH_7_B),
		._data_in(_data_8),
		.data_in(data_8) );

	ED_tpx4_3_VG I7(
		._data_sel_out(data_sel_out[7]),
		.data_sel_out(_data_sel_out[7]),
		.sel_com(sel_7),
		.PH_in_del_A(PH_7_del_A),
		.PH_in_del_B(PH_7_del_B),
		._PH_in_A(_PH_6_A),
		._PH_in_B(_PH_6_B),
		._data_in(_data_7),
		.data_in(data_7) );

	ED_tpx4_3_VG I6(
		._data_sel_out(data_sel_out[6]),
		.data_sel_out(_data_sel_out[6]),
		.sel_com(sel_6),
		.PH_in_del_A(PH_6_del_A),
		.PH_in_del_B(PH_6_del_B),
		._PH_in_A(_PH_5_A),
		._PH_in_B(_PH_5_B),
		._data_in(_data_6),
		.data_in(data_6) );

	ED_tpx4_3_VG I5(
		._data_sel_out(data_sel_out[5]),
		.data_sel_out(_data_sel_out[5]),
		.sel_com(sel_5),
		.PH_in_del_A(PH_5_del_A),
		.PH_in_del_B(PH_5_del_B),
		._PH_in_A(_PH_4_A),
		._PH_in_B(_PH_4_B),
		._data_in(_data_5),
		.data_in(data_5) );

	ED_tpx4_3_VG I4(
		._data_sel_out(data_sel_out[4]),
		.data_sel_out(_data_sel_out[4]),
		.sel_com(sel_4),
		.PH_in_del_A(PH_4_del_A),
		.PH_in_del_B(PH_4_del_B),
		._PH_in_A(_PH_3_A),
		._PH_in_B(_PH_3_B),
		._data_in(_data_4),
		.data_in(data_4) );

	ED_tpx4_3_VG I3(
		._data_sel_out(data_sel_out[3]),
		.data_sel_out(_data_sel_out[3]),
		.sel_com(sel_3),
		.PH_in_del_A(PH_3_del_A),
		.PH_in_del_B(PH_3_del_B),
		._PH_in_A(_PH_2_A),
		._PH_in_B(_PH_2_B),
		._data_in(_data_3),
		.data_in(data_3) );

	ED_tpx4_3_VG I2(
		._data_sel_out(data_sel_out[2]),
		.data_sel_out(_data_sel_out[2]),
		.sel_com(sel_2),
		.PH_in_del_A(PH_2_del_A),
		.PH_in_del_B(PH_2_del_B),
		._PH_in_A(_PH_1_A),
		._PH_in_B(_PH_1_B),
		._data_in(_data_2),
		.data_in(data_2) );

	ED_tpx4_3_VG I1(
		._data_sel_out(data_sel_out[1]),
		.data_sel_out(_data_sel_out[1]),
		.sel_com(sel_1),
		.PH_in_del_A(PH_1_del_A),
		.PH_in_del_B(PH_1_del_B),
		._PH_in_A(_PH_0_A),
		._PH_in_B(_PH_0_B),
		._data_in(_data_1),
		.data_in(data_1) );

	ED_tpx4_3_VG I0(
		._data_sel_out(data_sel_out[0]),
		.data_sel_out(_data_sel_out[0]),
		.sel_com(sel_0),
		.PH_in_del_A(PH_0_del_A),
		.PH_in_del_B(PH_0_del_B),
		._PH_in_A(_PD_in_A),
		._PH_in_B(_PD_in_B),
		._data_in(_data_0),
		.data_in(data_0) );

endmodule : EC_MUX_tpx4_2_VG


module PLL_tpx4_3_VG (
//Power-Ground
inout VDD,                  //VDD PLL
inout VSS_PLL,              //VSS PLL
inout VSS,                  //VSS (digital substrate)

//Slow Control input
input  [3:0] res,             //Adjust LP-filter resistance
input  [2:0] icp,             //Charge-Pump current setting
input  [3:0] adj_cp,          //Adjust Charge-Pump current
input div_2_ON,               //1: clk_ref=320MHz; 0: clk_ref=40MHz
input en_pll,                 //Active high --> Acts on charge-pump
input  [3:0] cap_small,       //Adjust LP-filter cap small
input RN,                     //Active low --> Resets digital part
input rst_vcntr_vdd,          //Active high 2us length
input  [3:0] cap_large,       //Adjust LP-filter cap large
input  [3:0] adj_vco,         //Adjust VCO frequency

//input clock
input clk_ref,                //Input clk_ref (40MHz or 320MHz)

//output clocks
output clk_320MHz,            //Output 320MHz clock
output clk_640MHz,            //Output 640MHz clock
output instant_lock,          //Instant_lock when !UP&!DOWN and clk_ref

//Anlog ouptuts
output vcntr,                 //Vcntr of VCO
output vcntr_clean            //Vcntr of VCO
);

//Functionality to be done
`ifndef SYNTHESIS
GenericPLL
pll_inst
(
    .clock_in(clk_ref),
    .reset(RN),
    .en_pll(en_pll),
    .clk_640MHz(clk_640MHz),
    .clk_320MHz(clk_320MHz),
    .clk_160MHz(),
    .clk_40MHz(),
    .instant_lock(instant_lock),
    .div_2_ON(div_2_ON),
    .rst_vcntr_vdd(rst_vcntr_vdd)
);
`endif

endmodule: PLL_tpx4_3_VG




module GenericPLL #(
	parameter real VCNTR_STEP = 0.05ps,
	parameter real FULL_PERIOD_640M    = 1562.5,
	parameter real INITIAL_FULL_PERIOD_640M    = FULL_PERIOD_640M/2.0 - 200,
	parameter real LOOP_JITTER_PS = 0.25,
	parameter real OUTPUT_JITTER_PS  = 0.5
	)
	(
	input clock_in,
	input reset,
	input en_pll,
	input div_2_ON,               //1: clk_ref=320MHz; 0: clk_ref=40MHz
	input rst_vcntr_vdd,
	output logic clk_640MHz,
	output logic clk_320MHz,
	output logic clk_160MHz,
	output logic clk_40MHz,
	output logic instant_lock
	);

	`ifndef SYNTHESIS

	parameter time REF_CLK_PERIOD   = 25.0ns;
	parameter int MULTIPLY_BY       = 16;
	parameter real HALF_PERIOD_640M = REF_CLK_PERIOD / (MULTIPLY_BY * 2.0);

	int jitter_seed = 32'hABBA_ACDC;
	bit use_jitter = 1'b0;

	reg rclk_fast_40M,rclk_fast_80M,rclk_fast_160M,rclk_fast_640M,rclk_fast_320M;
	real jitter_m=0;
	real time_early=0;
	real early_rise=0;
	real time_late=0;
	real late_rise=0;
	real period;
	real dutyf_pll,time_sync_out640_pll,dutycycle_pll,period640out_pll;
	reg clk_to_pfd;
	real vco_period;
	real value_cp;

	initial begin
		rclk_fast_640M = 1'b0;
		rclk_fast_320M = 1'b0;
		rclk_fast_160M = 1'b0;
		rclk_fast_80M  = 1'b0;
		rclk_fast_40M  = 1'b0;
		time_early     = 0;
		time_late      = 0;
		value_cp = 0;
	end

	assign ref_clk = clock_in;

	always @(*)
	begin
		if (~reset)
		begin
			rclk_fast_640M <= 1'b0;
			rclk_fast_320M <= 1'b0;
			rclk_fast_160M <= 1'b0;
			rclk_fast_80M  <= 1'b0;
			rclk_fast_40M  <= 1'b0;
			time_early     <= 0;
			time_late      <= 0;
		end
	end

	assign  clk_to_pfd = div_2_ON ?  rclk_fast_320M : rclk_fast_40M;
	
	logic up, down;
	PFD_v2 PFD( .Early(down), .Late(up), .Clock_ref(ref_clk), .Div_clock(clk_to_pfd), .Reset_(reset) );   //From DosePix PLL
	Lock_detector Lock_detector(.up(down), .down(up), .clk_reg(ref_clk), . RN(reset), .instant_lock(instant_lock));
	
	//Charge Pump
	parameter real freq_ideal = 640;
	parameter real KVCO = 10;
	parameter real Vtarget=0.6;
	
	real IF_voltage, dv_cap, int_term, dir_term,V_contr, dv_cap_2;
	
	always @(div_2_ON)
	begin
		if (div_2_ON)
		begin
			int_term=0.000002;
			dir_term=0.2;
			IF_voltage=0.7;
		end else
		begin
			int_term=0.0002;
			dir_term=20;
			IF_voltage=0.7;
		end
	end
	
	always @( rst_vcntr_vdd )
		dv_cap = 0;

	always
	begin
		if (!rst_vcntr_vdd)
		begin
			if (up)
			begin
				if (IF_voltage + dv_cap > 0) 
					dv_cap = dv_cap - int_term;
			end
			if (down)
			begin
				if (IF_voltage + dv_cap < 1.2) 
					dv_cap = dv_cap + int_term;
			end
			
		end
		if ((~up & ~down) | (up & down))
				V_contr = IF_voltage + dv_cap;			
		else if (up)
			V_contr = IF_voltage + (dv_cap - dir_term);
		else if (down)
			V_contr = IF_voltage + (dv_cap + dir_term);
		
		vco_period = 1e6/(2*(freq_ideal + (0.6 - V_contr )*KVCO)) + jitter_m;
		#(FULL_PERIOD_640M/50);
//		#(25000/);
	end
	
	
	/**** PLL with jitter 50ns rms *************/
	//always #(vco_period + jitter_m) begin
	always #(vco_period) begin
		if (reset && en_pll) begin
			rclk_fast_640M = ~rclk_fast_640M;
		end
		else
		rclk_fast_640M <= 0;
	end

	/******Generates sub-mutiple clocks*********/
	always @(posedge rclk_fast_640M) rclk_fast_320M         <= #10ps ~rclk_fast_320M;
	always @(posedge rclk_fast_320M) rclk_fast_160M 	<= #10ps ~rclk_fast_160M; //simulates delay
	always @(posedge rclk_fast_160M) rclk_fast_80M          <= #10ps ~rclk_fast_80M;
	always @(posedge rclk_fast_80M) rclk_fast_40M           <= #10ps ~rclk_fast_40M;

	//creates jitter every 25ns (to reduce simulation time)
	always @(posedge rclk_fast_40M)
		if (!div_2_ON) jitter_m <= get_jitter(0,LOOP_JITTER_PS);

	always @(posedge rclk_fast_320M)
		if (div_2_ON) jitter_m <= get_jitter(0,LOOP_JITTER_PS);


	always @(*)
	begin
		clk_40MHz <= #(get_jitter(20,OUTPUT_JITTER_PS)) rclk_fast_40M;
	end

	always @(*)
	begin
		clk_160MHz <= #(get_jitter(20,OUTPUT_JITTER_PS)) rclk_fast_160M;
	end
	always @(*)
	begin
		clk_320MHz <= #(get_jitter(20,OUTPUT_JITTER_PS)) rclk_fast_320M;
	end

	always @(*)
	begin
		clk_640MHz <= #(get_jitter(20,OUTPUT_JITTER_PS)) rclk_fast_640M;
	end
	
	always_comb begin
		period = period640out_pll - 1562.5;
	end

	/*always @(posedge clk_640MHz)
	begin
		time_sync_out640_pll <= $realtime;
	end*/


	always @(negedge clk_640MHz)
	begin
		period640out_pll     <= $realtime - time_sync_out640_pll;
		time_sync_out640_pll <= $realtime;
		dutycycle_pll        <= (dutyf_pll*100.0) / period640out_pll;
	end

	always @(negedge rclk_fast_640M)
	begin
		dutyf_pll <= $time - time_sync_out640_pll;
	end

	/* Returns the jitter if it's enabled. */
	function automatic real get_jitter(real mean, real std_dev);
		if (use_jitter) begin
			real jitter_num = $dist_normal(jitter_seed, mean*100, std_dev*100)/100.0;
			return jitter_num;
		end
		return 0ps;
	endfunction: get_jitter

	`endif // SYNTHESIS

endmodule

`ifndef SYNTHESIS
module PFD_v2(
	input Clock_ref,
	input Div_clock,
	input Reset_,
	output logic Early,
	output logic Late
	);

	logic reset_int;

	assign #1ps reset_int = ~Reset_ | (Early & Late);

	always @(posedge Div_clock or posedge reset_int)
	begin
		if (reset_int)
			Early <= #1ps 0;
		else
			Early <= #1ps 1;
	end
	always @(posedge Clock_ref or posedge reset_int)
	begin
		if (reset_int)
			Late <= #1ps 0;
		else
			Late <= #1ps 1;
	end

endmodule: PFD_v2

module Lock_detector(
	input up,
	input down,
	input clk_reg,
	input RN,
	output logic instant_lock
	);

	assign #10ps d_int = ~(up | down);
	always @(negedge clk_reg or negedge RN) begin
		if (!RN) begin
			instant_lock <= 0;
		end else begin
			instant_lock <= d_int;
		end

	end
endmodule: Lock_detector

`endif // SYNTHESIS

