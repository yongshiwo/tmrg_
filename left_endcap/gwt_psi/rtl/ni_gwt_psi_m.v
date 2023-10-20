// ================================================================ Header begin
// Copyright (c) 2023 Nikhef - Dutch National Institute for Subatomic Physics.
// All rights reserved
// -----------------------------------------------------------------------------
// FILE NAME         : ni_gwt_psi_m.v
// DEVELOPERs        : Arseniy Vitkovskiy
//                     Vladimir Gromov
// DEVELOPER'S EMAIL : arseniyv@nikhef.nl
// DEPARTMENT        : Electronics Technology
// -----------------------------------------------------------------------------
// REVISION HISTORY
// VERSION  DATE        AUTHOR              DESCRIPTION
// 1.00     2023-09-04  Arseniy Vitkovskiy  Initial version
// -----------------------------------------------------------------------------
// TITLE       : GWT PSI
// DESCRIPTION : 
//              
// LANGUAGE    : Verilog IEEE 1364-2005
// -----------------------------------------------------------------------------
// STATUS      : (Development/Verified/Silicon proven)
// ================================================================== Header end

`ifndef NI_GWT_PSI
`define NI_GWT_PSI

module ni_gwt_psi_m (
  // Digital data IF
  input         clk_dp_i,
  input         rst_dp_i,
  input         en_dp_i,
  input  [31:0] pdata_i,
  // Digital configuration IF
  input   [1:0] cfg_su_dll_i,
  input         en_su_dll_i,
  // PLL IF
  input         clk_ref_i,
  input         rst_ref_i,
  input  [18:0] cfg_pll_i,
  // DLL IF
  input         rst_dll_i,
  input   [2:0] cfg_dll_i,
  // Serial data IF
  output        sdata_o,
  output        sdata_n_o,
  // Digital monitor IF
  output        lock_pll_o,
  output        lock_dll_o,
  output  [5:0] monitor_o,
  // Bandgap and LDO configuration IF
  input         rst_bgr_i,
  input   [1:0] cfg_ldo_i,
  input   [7:0] cfg_bgr_i
);

  wire clk_fb_pll_w, clk_r_w, clk_ref_dll_w, clk_fb_dll_w;
  wire [7:0] rdata_pe_w, rdata_pe_n_w, rdata_ne_w, rdata_ne_n_w;
  wire [15:0] rdata_w, rdata_n_w;
  wire force_su_dll_w;
  
  ni_digital_if_m #(
    .WDATA_WIDTH_P       (32),
//    .THRE_SU_DLL_WIDTH_P (6),
    .CFG_SU_DLL_WIDTH_P  (2)
  )
  digital_interface_u (
    // Datapath IF
    .clk_w_i        (clk_dp_i),
    .clk_r_i        (clk_r_w),
    .rst_dp_i       (rst_dp_i),
    .en_dp_i        (en_dp_i),
    .wdata_i        (pdata_i),
    .rdata_pe_o     (rdata_pe_w),
    .rdata_pe_n_o   (rdata_pe_n_w),
    .rdata_ne_o     (rdata_ne_w),
    .rdata_ne_n_o   (rdata_ne_n_w),
    // DLL IF
    .clk_ref_dll_i  (clk_ref_dll_w),
    .clk_fb_dll_i   (clk_fb_dll_w),
    .rst_dll_i      (rst_dll_i),
    .cfg_su_dll_i   (cfg_su_dll_i),
    .en_su_dll_i    (en_su_dll_i),
    .lock_dll_o     (lock_dll_o),
    .force_su_dll_o (force_su_dll_w),
    // PLL IF
    .clk_ref_pll_i  (clk_ref_i),
    .clk_fb_pll_i   (clk_fb_pll_w),
    .rst_pll_i      (rst_ref_i),
    .lock_pll_o     (lock_pll_o)
  );
  
  assign rdata_w   = {rdata_pe_w,   rdata_ne_w};
  assign rdata_n_w = {rdata_pe_n_w, rdata_ne_n_w};

  Analog_unit_PSI_1_VG 
  analog_unit_u ( 
    .en_i           (en_dp_i),
    .rst_pll_i      (rst_ref_i),
    .cfg_pll_i      (cfg_pll_i),
    .clk_ref_i      (clk_ref_i),

    .clk_dp_o       (),
    .clk_r_o        (clk_r_w),
    .clk_fb_pll_o   (clk_fb_pll_w),
    
    .rst_dll_i      (rst_dll_i),
    .en_su_dll_i    (en_su_dll_i),
    .cfg_dll_i      (cfg_dll_i),
    .data           (rdata_w),
    ._data          (rdata_n_w),
    .clk_ref_dll_o  (clk_ref_dll_w),
    .clk_fb_dll_o   (clk_fb_dll_w),
    .force_su_dll_i (force_su_dll_w),
    .sdata_o        (sdata_o),
    ._sdata_o       (sdata_n_o),
    
    .rst_bgr_i      (rst_bgr_i),
    .cfg_ldo_i      (cfg_ldo_i),
    .cfg_bgr_i      (cfg_bgr_i),
    .monitor_o      (monitor_o)
  );

endmodule

`endif // NI_GWT_PSI

// ================================================================ Footer begin
// END OF FILE
// ================================================================== Footer end
