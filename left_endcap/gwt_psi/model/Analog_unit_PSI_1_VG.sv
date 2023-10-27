//systemVerilog HDL for "ITS3", "stimulus_GWT_1_VG" "systemVerilog"
`timescale 1ns / 10fs

module Analog_unit_PSI_1_VG #(
    // verilog_lint: waive parameter-name-style
    parameter cntr_r_ini = 11'b00100000000
) (
    input en_i,
    input rst_pll_i,
    input [18:0] cfg_pll_i,
    input clk_ref_i,

    output clk_dp_o,
    output clk_r_o,
    output clk_fb_pll_o,

    input rst_dll_i,
    input en_su_dll_i,
    input [2:0] cfg_dll_i,
    input [15:0] data,
    input [15:0] _data,
    output clk_ref_dll_o,
    output clk_fb_dll_o,
    input force_su_dll_i,
    output sdata_o,
    output _sdata_o,

    input rst_bgr_i,
    input [1:0] cfg_ldo_i,
    input [7:0] cfg_bgr_i,
    output [5:0] monitor_o
);  // cadence black_box


  PLL_PSI_2_VG U0 (
      .clk_ref(clk_ref_o),
      .out_clock_640MHz(clk_r_o),
      .instant_lock(instant_lock),
      .RN(rst_pll_i),
      .clk_fb_pll(clk_fb_pll_o),
      .en_pll(en_i)
  );
  GWT_PSI_5_VG #(
      .cntr_r_ini(cntr_r_ini)
  ) U1 (
      ._driver_out(_sdata_o),
      .driver_out(sdata_o),
      ._data(_data),
      .data(data),
      ._vcntrForceDown(en_i),
      .dllForceDown(force_su_dll_i),
      .in_dl_640M(clk_r_o),
      .start_up_En(en_su_dll_i),
      .RN(rst_dll_i),
      .clk_ref_dll(clk_ref_dll_o),
      .clk_fb_dll(clk_fb_dll_o)
  );
  /* the rst_bgr_i signal  is used to emulate the startup of the BGR and LDO blocks providing the power supply to all blocks in the Analog Unit. In the present behaviour model the rst_bgr_i signal is gating the clk_ref(40MHz) coming to the PLL block.
*/
  BGR_LDO_1_VG U2 (
      .clk_ref_in (clk_ref_i),
      .rst_bgr_i  (rst_bgr_i),
      .clk_ref_out(clk_ref_o)
  );

endmodule : Analog_unit_PSI_1_VG



