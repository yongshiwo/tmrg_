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
  // Parallel data interface
  input        clock_write,
  input        RN_fifo,
  input [31:0] dataIn,
  // Digital configuration interface
  input       RN_dig,                                                            // ???
  input       GWT_en,
  input [5:0] Threshold_for_DLL_Lock,
  input [1:0] dllConfirmCountSelect,
  input       start_up_en,
  // Analog configuration interface
  input       RN_ana_core,
  input       rst_vcntr_vdd_DLL,
  input       rst_vcntr_vdd_PLL,
  input [3:0] adj_cp_PLL,
  input       high_BW_en,
  input [3:0] cap_large_PLL,
  input [3:0] cap_small_PLL,
  input [3:0] res_PLL,
  input       en_pll,
  input       clk_ref_320MHz,
  input [2:0] CP_cur,
  input [3:0] adj_vco_PLL,
  input [2:0] icp_PLL,
  // Serial data output interface
  output driver_out,
  output _driver_out,
  // State monitor interface
  output clock_read,
  output DLL_Lock,
  output clk_640MHz_PLL,
  output clk_320MHz_PLL,
  output instant_lock_PLL
);

  // Block instantiation correctness check and report
  /* synopsys translate_off */
  `ifdef GD_DEBUG_MSG_ON_C
    initial begin
      if (0 == 1) begin
        $display("%m: ERROR!\tBlock parameters assertion failed.");
      end else begin
        $display("%m: The block has been instantiated with the following parameters:");
      end
      $display();
    end
  `endif
  /* synopsys translate_on */
  
  wire [15:0] data;
  wire [15:0] sel;
  wire [15:0] _data;

  ni_digital_if_m #(
    .WDATA_WIDTH_P       (32),
    .THRE_SU_DLL_WIDTH_P (6),
    .CFG_SU_DLL_WIDTH_P  (2)
  )
  digital_interface_u (
    // Datapath IF
    .clk_w_i        (clock_write),
    .clk_r_i        (clock_read),
    .rst_dp_i       (RN_fifo),
    .en_dp_i        (GWT_en),
    .wdata_i        (dataIn[31:0]),
    .rdata_pe_o     (data[7:0]),
    .rdata_pe_n_o   (_data[7:0]),
    .rdata_ne_o     (data[15:8]),
    .rdata_ne_n_o   (_data[15:8]),
    // DLL IF
    .clk_ref_dll_i  (),
    .clk_fb_dll_i   (),
    .rst_dll_i      (RN_dig),
//    .thre_su_dll_i  (Threshold_for_DLL_Lock[5:0]),
    .cfg_su_dll_i   (dllConfirmCountSelect[1:0]),
    .en_su_dll_i    (start_up_en),
//    .dllLate(dllLate),
    .lock_dll_o     (DLL_Lock),
    .force_su_dll_o (dllForceDown),
    // PLL IF
    .clk_ref_pll_i  (),
    .clk_fb_pll_i   (),
    .rst_pll_i      (),
    .lock_pll_o     ()
  );

/*
 GWT_CC_3_VG analog_core_u ( 
    .in_dl_320M(in_dl_320M),
    .rst_vcntr_vdd_DLL(rst_vcntr_vdd_DLL),
    .cap_large(cap_large_PLL[3:0]),
    .dllLate(dllLate),
    .high_BW_en(high_BW_en),
    .adj_vco(adj_vco_PLL[3:0]),
    .curr_ref(curr_ref),
    .vcntr_PLL(vcntr_PLL),
    .GWT_en(GWT_en),
    .clk_640MHz_PLL(clk_640MHz_PLL),
    .vcntr_clean_PLL(vcntr_clean_PLL),
    .clk_320MHz_PLL(clk_320MHz_PLL),
    .in_dl_640M(in_dl_640M),
    .en_pll(en_pll),
    .driver_out(driver_out),
    .instant_lock_PLL(instant_lock_PLL),
    .res(res_PLL[3:0]),
    .cap_small(cap_small_PLL[3:0]),
    .clk_ref_320MHz(clk_ref_320MHz),
    .RN(RN_ana_core),
    .start_up_En(start_up_en),
    .clock_read(clock_read),
    .CP_cur(CP_cur[2:0]),
    ._driver_out(_driver_out),
    .data(data[15:0]),
    .Vcntr(Vcntr),
    .sel(sel[15:0]),
    .icp(icp_PLL[2:0]),
    .rst_vcntr_vdd_PLL(rst_vcntr_vdd_PLL),
    ._data(_data[15:0]),
    .adj_cp(adj_cp_PLL[3:0]),
    .dllForceDown(dllForceDown)
  );
*/
endmodule

`endif // NI_GWT_PSI

// ================================================================ Footer begin
// END OF FILE
// ================================================================== Footer end
