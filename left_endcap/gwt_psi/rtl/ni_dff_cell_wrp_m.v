// ================================================================ Header begin
// Copyright (c) 2023 Nikhef - Dutch National Institute for Subatomic Physics.
// All rights reserved
// -----------------------------------------------------------------------------
// FILE NAME         : ni_dff_cell_wrp_m.v
// DEVELOPER         : Arseniy Vitkovskiy
// DEVELOPER'S EMAIL : arseniyv@nikhef.nl
// DEPARTMENT        : Electronics Technology
// -----------------------------------------------------------------------------
// REVISION HISTORY
// VERSION  DATE        AUTHOR              DESCRIPTION
// 1.00     2023-06-21  Arseniy Vitkovskiy  Initial version
// 1.10     2023-10-17  Arseniy Vitkovskiy  Added TOWERSEMI65 STD_13T_DFM_1P2V_LVT
// -----------------------------------------------------------------------------
// TITLE       : D flip-flop cell wrapper
// DESCRIPTION : Wrapper for the following D flip-flop libcells:
//               TSMC28:
//               - DFCNQD1BWP7T35P140ULVT
//               TOWERSEMI65:
//               - DFMDFFRHQD1
//               - DFMDFFRHQD4
// LANGUAGE    : Verilog IEEE 1364-2001
// -----------------------------------------------------------------------------
// STATUS      : 
// ===================================================================== SVN tag
// $Id:  $
// ================================================================== Header end

module ni_dff_cell_wrp_m #(
  parameter CELL_NAME_P  = "BEHAVIORAL"                                          // D Flip-flop cell name: (e.g. BEHAVIORAL, DFCNQD1BWP7T35P140ULVT, etc.)
//  parameter CLOCK_POSEDGE_P = 1,
//  parameter RESET_POSEDGE_P = 0
)(
  input  clk_i,
  input  rst_i,
  input  d_i,
  output q_o,
  output qn_o
);

  
// Block instantiation correctness check and report
/* synopsys translate_off */
`ifdef GD_DEBUG_MSG_ON_C
  initial begin
/*
    if ((CELL_NAME_P != "BEHAVIORAL")) begin
      $display("%m: ERROR!\tBlock parameters assertion failed.");
    end else begin
*/
      $display("%m: The block has been instantiated with the following parameters:");
      $display("\tTECH_LIB_VEND_P  = %s",  CELL_NAME_P);
/*
    end
    $display();
*/
  end
`endif
/* synopsys translate_on */

generate case (CELL_NAME_P)

  // Behavioral implementation
  "BEHAVIORAL": 
  begin: dff_cell_wrp_beh_g
    reg q_r;
    always @(posedge clk_i or negedge rst_i)
    begin
      if (!rst_i) begin
        q_r <= 1'b0;
      end else begin
        q_r <= d_i;
      end
    end
    assign q_o  =  q_r;
    assign qn_o = ~q_r;
  end
  
  // TSMC28 tcbn28hpcplusbwp7t35p140ulvt ---------------------------------------
  "DFCNQD1BWP7T35P140ULVT": 
  begin: dff_wrp_cell_g
    wire q_w;
    DFCNQD1BWP7T35P140ULVT 
    dff_cell_manual_u(
      .D   (d_i),
      .CP  (clk_i),
      .CDN (rst_i),
      .Q   (q_w)
    );
    assign q_o  =  q_w;
    // USAGE NOTE: Negative output should not be used with this cell
    assign qn_o = ~q_w;
  end

  // TOWERSEMI 65nm STD_13T_DFM_1P2V_LVT ---------------------------------------
  "DFMDFFRHQD1": 
  begin: dff_wrp_cell_g
    wire q_w;
    DFMDFFRHQD1
    dff_cell_manual_u(
      .CK  (clk_i),
      .D   (d_i),
      .RN  (rst_i),
      .Q   (q_w)
    );
    assign q_o  =  q_w;
    // USAGE NOTE: Negative output should not be used with this cell
    assign qn_o = ~q_w;
  end

  "DFMDFFRHQD4": 
  begin: dff_wrp_cell_g
    wire q_w;
    DFMDFFRHQD4
    dff_cell_manual_u(
      .CK  (clk_i),
      .D   (d_i),
      .RN  (rst_i),
      .Q   (q_w)
    );
    assign q_o  =  q_w;
    // USAGE NOTE: Negative output should not be used with this cell
    assign qn_o = ~q_w;
  end

  // Wrong library cell parameter ----------------------------------------------
  default: begin: dff_wrp_cell_wrong_cell_name_g
    wrong_cell_name_m wrong_cell_name_u (
      .A ()
    );
  end

endcase endgenerate

endmodule

// ===================================================================== SVN tag
// $Id:  $
// ================================================================ Footer begin
// END OF FILE
// ================================================================== Footer end
