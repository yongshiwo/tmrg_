//systemVerilog HDL for "ITS3", "stimulus_GWT_1_VG" "systemVerilog"
`timescale 1ns/10fs
`define NTC 1
`define RECREM 1
`define setuphold 1 

 `celldefine


module Analog_unit_PSI_1_VG ( 
  input en_i,
  input rst_pll_i,
  input  [18:0] cfg_pll_i,
  input clk_ref_i,

  output clk_dp_o,
  output clk_r_o ,
  output clk_fb_pll_o,
  
  input rst_dll_i,
  input en_su_dll_i,
  input  [2:0] cfg_dll_i,
  input  [15:0] data,
  input  [15:0] _data,
  output clk_ref_dll_o,
  output clk_fb_dll_o,
  input force_su_dll_i,
  output sdata_o,
  output _sdata_o  
);


PLL_PSI_2_VG U0 (.clk_ref(clk_ref_i), .out_clock_640MHz(clk_r_o), .instant_lock(instant_lock), .RN(rst_pll_i) , .clk_fb_pll(clk_fb_pll_o));
GWT_PSI_5_VG U1  (._driver_out(_sdata_o), .driver_out(sdata_o), ._data(_data), .data(data), ._vcntrForceDown(en_i), .dllForceDown(force_su_dll_i), .in_dl_640M(clk_r_o),  .start_up_En(en_su_dll_i), .RN(rst_dll_i), .clk_ref_dll(clk_ref_dll_o), .clk_fb_dll(clk_fb_dll_o) );

endmodule : Analog_unit_PSI_1_VG



