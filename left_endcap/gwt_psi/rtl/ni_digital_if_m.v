// ================================================================ Header begin
// Copyright (c) 2023 Nikhef - Dutch National Institute for Subatomic Physics.
// All rights reserved
// -----------------------------------------------------------------------------
// FILE NAME         : ni_digital_if_m.v
// DEVELOPERs        : Arseniy Vitkovskiy
//                     Vladimir Gromov
// DEVELOPER'S EMAIL : arseniyv@nikhef.nl
// DEPARTMENT        : Electronics Technology
// -----------------------------------------------------------------------------
// REVISION HISTORY
// VERSION  DATE        AUTHOR              DESCRIPTION
// 1.00     2023-09-08  Arseniy Vitkovskiy  Initial version
// -----------------------------------------------------------------------------
// TITLE       : Digital interface for GWT-PSI
// DESCRIPTION : Digital interface provides clock domain crossing and data width
//               conversion of continuous data stream towards the analog 
//               serializer block. Main features:
//               - Input data stream: 32b @32MHz
//               - Output datastream: 16b @640MHz (8b double data rate)
// LANGUAGE    : Verilog IEEE 1364-2005
// -----------------------------------------------------------------------------
// STATUS      :                           (Development/Verified/Silicon proven)
// ================================================================== Header end

`ifndef NI_DIGITAL_IF
`define NI_DIGITAL_IF

module ni_digital_if_m #(
  parameter WDATA_WIDTH_P       = 32,                                            // Write data width
//  parameter THRE_SU_DLL_WIDTH_P =  6,                                            // DLL startup threshold width
  parameter CFG_SU_DLL_WIDTH_P  =  2,                                            // DLL startup configuration width
  // Do not change parameters below:
  parameter RDATA_WIDTH_P   = WDATA_WIDTH_P/2,                                   // Read data width is half the write data width
  parameter PE_DATA_WIDTH_P = RDATA_WIDTH_P/2,                                   // Positive edge data width
  parameter NE_DATA_WIDTH_P = RDATA_WIDTH_P/2                                    // Negative edge data width
)(
  // Datapath IF
  input                            clk_w_i,
  input                            clk_r_i,
  input                            rst_dp_i,
  input                            en_dp_i,
  input        [WDATA_WIDTH_P-1:0] wdata_i,
  output     [PE_DATA_WIDTH_P-1:0] rdata_pe_o,
  output     [PE_DATA_WIDTH_P-1:0] rdata_pe_n_o,
  output     [NE_DATA_WIDTH_P-1:0] rdata_ne_o,
  output     [NE_DATA_WIDTH_P-1:0] rdata_ne_n_o,
  // DLL IF
  input                            clk_ref_dll_i,
  input                            clk_fb_dll_i,
  input                            rst_dll_i,
//  input  [THRE_SU_DLL_WIDTH_P-1:0] thre_su_dll_i,               ///> Threshold for consecutives 0s or 1s : range: 4 ...64
  input   [CFG_SU_DLL_WIDTH_P-1:0] cfg_su_dll_i,
  input                            en_su_dll_i,
//  input                            dllLate,				                         	///> Output of the Phase Detector in the DLL cell
  output                           lock_dll_o,
  output                           force_su_dll_o,
  // PLL IF
  input                            clk_ref_pll_i,
  input                            clk_fb_pll_i,
  input                            rst_pll_i,
  output                           lock_pll_o
);

  wire rst_w_sync_w, rst_r_sync_w;
  wire rst_ref_pll_sync_w, rst_fb_pll_sync_w;
  wire rst_ref_dll_sync_w, rst_fb_dll_sync_w;
  wire [RDATA_WIDTH_P-1:0] rdata_w;
  
  reg [NE_DATA_WIDTH_P-1:0] rdata_n_r;


  // PLL reset synchronizers
  ni_sync_rst_m #(
    .TECH_LIB_VEND_P  ("BEHAVIORAL"),
    .SYNC_STAGES_P    (2)
  )
  rst_ref_pll_sync_u (
    .clk_i     (clk_ref_pll_i),
    .rst_in_i  (rst_pll_i),
    .rst_out_o (rst_ref_pll_sync_w) 
  ); 

  ni_sync_rst_m #(
    .TECH_LIB_VEND_P  ("BEHAVIORAL"),
    .SYNC_STAGES_P    (2)
  )
  rst_fb_pll_sync_u (
    .clk_i     (clk_fb_pll_i),
    .rst_in_i  (rst_pll_i),
    .rst_out_o (rst_fb_pll_sync_w) 
  ); 

  // PLL lock detector
  ni_lock_det_m #(
    .DFFs_CELL_NAME_P ("BEHAVIORAL"),
    .DLY1_CELL_NAME_P ("BEHAVIORAL"),
    .DLY1_BEH_STAGE_P (0.010),
    .DLY1_STAGES_P    (1),
    .DLY2_CELL_NAME_P ("BEHAVIORAL"),
    .DLY2_BEH_STAGE_P (0.100),
    .DLY2_STAGES_P    (1)
  )
  pll_lock_detector_u ( 
    .clk_ref_i (clk_ref_pll_i),
    .rst_ref_i (rst_ref_pll_sync_w),
    .clk_fb_i  (clk_fb_pll_i),
    .rst_fb_i  (rst_fb_pll_sync_w),
    .lock_o    (lock_pll_o)
  );

  // DLL reset synchronizers
  ni_sync_rst_m #(
    .TECH_LIB_VEND_P  ("BEHAVIORAL"),
    .SYNC_STAGES_P    (2)
  )
  rst_ref_dll_sync_u (
    .clk_i     (clk_ref_dll_i),
    .rst_in_i  (rst_dll_i),
    .rst_out_o (rst_ref_dll_sync_w) 
  ); 

  ni_sync_rst_m #(
    .TECH_LIB_VEND_P  ("BEHAVIORAL"),
    .SYNC_STAGES_P    (2)
  )
  rst_fb_dll_sync_u (
    .clk_i     (clk_fb_dll_i),
    .rst_in_i  (rst_dll_i),
    .rst_out_o (rst_fb_dll_sync_w) 
  ); 

  // DLL lock detector
  ni_lock_det_m #(
    .DFFs_CELL_NAME_P ("BEHAVIORAL"),
    .DLY1_CELL_NAME_P ("BEHAVIORAL"),
    .DLY1_BEH_STAGE_P (0.001),
    .DLY1_STAGES_P    (1),
    .DLY2_CELL_NAME_P ("BEHAVIORAL"),
    .DLY2_BEH_STAGE_P (0.010),
    .DLY2_STAGES_P    (1)
  )
  dll_lock_detector_u ( 
    .clk_ref_i (clk_ref_dll_i),
    .rst_ref_i (rst_ref_dll_sync_w),
    .clk_fb_i  (clk_fb_dll_i),
    .rst_fb_i  (rst_fb_dll_sync_w),
    .lock_o    (lock_dll_o)
  );

  // Startup DLL FSM
  ni_su_dll_m #(
    .CFG_WIDTH_P (CFG_SU_DLL_WIDTH_P)
  )
  startup_dll_u (
    .clk_ref_i (clk_ref_dll_i),
    .clk_fb_i  (clk_fb_dll_i),
    .rst_ref_i (rst_ref_dll_sync_w),
    .rst_fb_i  (rst_fb_dll_sync_w),
    .cfg_i     (cfg_su_dll_i),
    .en_i      (en_su_dll_i),
    .force_o   (force_su_dll_o)
  );
  
//  GWTLockDetector U1 (.reset (rst_dll_i), .clock (clk_ref_dll_i), .dllLate (dllLate), .Threshold_for_DLL_Lock (thre_su_dll_i), .DLL_Lock (lock_dll_o));
//  dllStartUp U2 ( .clock (clk_ref_dll_i), .dllConfirmCountSelect (cfg_su_dll_i), .reset(rst_dll_i), .GWTEnable (en_dp_i), .startUpEnable (en_su_dll_i), .dllLate (dllLate), .dllForceDown (force_su_dll_o));

  // Datapath Reset synchronizers
  ni_sync_rst_m #(
    .TECH_LIB_VEND_P  ("BEHAVIORAL"),
    .SYNC_STAGES_P    (2)
  )
  rst_w_sync_u (
    .clk_i     (clk_w_i),
    .rst_in_i  (rst_dp_i),
    .rst_out_o (rst_w_sync_w) 
  ); 

  ni_sync_l2l_m #(
    .TECH_LIB_VEND_P ("BEHAVIORAL"),
    .SYNC_STAGES_P   (2),
    .SYNC_ALEVEL_P   (~`GD_RST_ALEVEL_C)  // Sync reset release level
  )
  rst_r_sync_u(
    .clk_i       (clk_r_i),
    .rst_i       (rst_dp_i),
    .level_in_i  (rst_w_sync_w),
    .level_out_o (rst_r_sync_w) 
  );  

  // Asynchronous stream FIFO
  ni_stream_afifo_m #(
    .WDATA_WIDTH_P (WDATA_WIDTH_P)
  )
  stream_afifo_u (
    // Write interface
    .clk_w_i (clk_w_i),
    .rst_w_i (rst_w_sync_w),
    .en_i    (en_dp_i),
    .wdata_i (wdata_i),
    // Read interface
    .clk_r_i (clk_r_i),
    .rst_r_i (rst_r_sync_w),
    .rdata_o (rdata_w)
  );

  // Negative edge data register
  always @(negedge clk_r_i or `GD_RST_FEDGE_C(rst_r_sync_w)) begin
    if (`GD_RST_ACTIVE_C(rst_r_sync_w)) begin
      rdata_n_r <= {NE_DATA_WIDTH_P{1'b0}};
    end
    else begin
      rdata_n_r <= rdata_w[RDATA_WIDTH_P-1:RDATA_WIDTH_P-NE_DATA_WIDTH_P];
    end
  end

  assign rdata_pe_o = rdata_w[PE_DATA_WIDTH_P-1:0];
  assign rdata_ne_o = rdata_n_r;
  assign rdata_pe_n_o = ~rdata_pe_o;
  assign rdata_ne_n_o = ~rdata_ne_o;

endmodule

`endif // NI_DIGITAL_IF

// ================================================================ Footer begin
// END OF FILE
// ================================================================== Footer end
