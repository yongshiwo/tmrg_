// ================================================================ Header begin
// Copyright (c) 2023 Nikhef - Dutch National Institute for Subatomic Physics.
// All rights reserved
// -----------------------------------------------------------------------------
// FILE NAME         : ni_lock_det_m.v
// DEVELOPERs        : Vladimir Gromov, 
//                     Arseniy Vitkovskiy
// DEVELOPER'S EMAIL : vgromov@nikhef.nl
//                     arseniyv@nikhef.nl
// DEPARTMENT        : Electronics Technology
// -----------------------------------------------------------------------------
// REVISION HISTORY
// VERSION  DATE        AUTHOR              DESCRIPTION
// 1.00     2023-04-04  Arseniy Vitkovskiy  Initial version
// 1.00.A   2023-10-10  Arseniy Vitkovskiy  Refurbished version. Changed input IF
// -----------------------------------------------------------------------------
// TITLE       : PLL lock detector
// DESCRIPTION : Detects lock state of the PLL
// LANGUAGE    : Verilog IEEE 1364-2001
// -----------------------------------------------------------------------------
// STATUS      : 
// ===================================================================== SVN tag

module ni_lock_det_m #(
  parameter DFFs_CELL_NAME_P = "BEHAVIORAL",
  parameter DLY1_CELL_NAME_P = "BEHAVIORAL",
  parameter DLY1_BEH_STAGE_P = 0.01,
  parameter DLY1_STAGES_P    = 1,
  parameter DLY2_CELL_NAME_P = "BEHAVIORAL",
  parameter DLY2_BEH_STAGE_P = 0.01,
  parameter DLY2_STAGES_P    = 1
)( 
  input  clk_ref_i,                                                              // Reference clock
  input  rst_ref_i,                                                              // Reference reset (async set, sync. release)
  input  clk_fb_i,                                                               // Feedback clock
  input  rst_fb_i,                                                               // Feedback reset (async set, sync. release)
  output lock_o                                                                  // Lock signal
);

  wire rst_int_w, rst_int_del_w, rst_ref_del_w, rst_fb_del_w;
  wire clk_ref_del_w, clk_fb_del_w;
  wire up_w, down_w;
  wire pre_lock_w;
  reg  early_lock_r, late_lock_r;

  // Phase Error Detector 
  // ---------------------
  ni_dff_cell_wrp_m #(
    .CELL_NAME_P (DFFs_CELL_NAME_P)
  )
  up_reg_u (
    .clk_i (clk_ref_i),
    .rst_i (rst_int_del_w),
    .d_i   (1'b1),
    .q_o   (up_w),
    .qn_o  ()
  );

  ni_dff_cell_wrp_m #(
    .CELL_NAME_P (DFFs_CELL_NAME_P)
  )
  down_reg_u (
    .clk_i (clk_fb_i),
    .rst_i (rst_int_del_w),
    .d_i   (1'b1),
    .q_o   (down_w),
    .qn_o  ()
  );

  // TODO: Verify rst_ref_i & rst_fb_i here
  assign rst_int_w  = ~(up_w & down_w) & rst_ref_i & rst_fb_i;

  // TODO: Set delay value
  ni_dly_cell_wrp_m #(
    .CELL_NAME_P      (DLY1_CELL_NAME_P),
    .BEH_DLY_STAGE_P  (DLY1_BEH_STAGE_P),
    .DLY_STAGES_P     (DLY1_STAGES_P)
  )
  reset_delay_cell_u (
    .d_i (rst_int_w),
    .z_o (rst_int_del_w)
  );

  // Clock Delays
  // ---------------------
  ni_dly_cell_wrp_m #(
    .CELL_NAME_P     (DLY2_CELL_NAME_P),
    .BEH_DLY_STAGE_P (DLY2_BEH_STAGE_P),
    .DLY_STAGES_P    (DLY2_STAGES_P)
  )
  clock_ref_delay_cell_u (
    .d_i (clk_ref_i),
    .z_o (clk_ref_del_w)
  );

  ni_dly_cell_wrp_m #(
    .CELL_NAME_P     (DLY2_CELL_NAME_P),
    .BEH_DLY_STAGE_P (DLY2_BEH_STAGE_P),
    .DLY_STAGES_P    (DLY2_STAGES_P)
  )
  clock_fb_delay_cell_u (
    .d_i (clk_fb_i),
    .z_o (clk_fb_del_w)
  );

  // Reset Delays (to sync with the clocks)
  // --------------------------------------
  ni_dly_cell_wrp_m #(
    .CELL_NAME_P     (DLY2_CELL_NAME_P),
    .BEH_DLY_STAGE_P (DLY2_BEH_STAGE_P),
    .DLY_STAGES_P    (DLY2_STAGES_P)
  )
  reset_ref_delay_cell_u (
    .d_i (rst_ref_i),
    .z_o (rst_ref_del_w)
  );

  ni_dly_cell_wrp_m #(
    .CELL_NAME_P     (DLY2_CELL_NAME_P),
    .BEH_DLY_STAGE_P (DLY2_BEH_STAGE_P),
    .DLY_STAGES_P    (DLY2_STAGES_P)
  )
  reset_fb_delay_cell_u (
    .d_i (rst_fb_i),
    .z_o (rst_fb_del_w)
  );

  // Early/Late Lock State Detector
  // ------------------------------
  assign pre_lock_w = ~(up_w | down_w);

  always @(posedge clk_ref_del_w or `GD_RST_FEDGE_C(rst_ref_del_w)) begin: late_lock_l
    if (`GD_RST_ACTIVE_C(rst_ref_del_w)) begin
      late_lock_r <= 1'b0;
    end
    else begin
      late_lock_r <= pre_lock_w;
    end
  end

  always @(posedge clk_fb_del_w or `GD_RST_FEDGE_C(rst_fb_del_w)) begin: early_lock_l
    if (`GD_RST_ACTIVE_C(rst_fb_del_w)) begin
      early_lock_r <= 1'b0;
    end
    else begin
      early_lock_r <= pre_lock_w;
    end
  end

  assign lock_o = early_lock_r & late_lock_r;

endmodule 

// ================================================================ Footer begin
// END OF FILE
// ================================================================== Footer end
