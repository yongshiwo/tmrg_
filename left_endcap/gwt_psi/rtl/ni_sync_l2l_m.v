// ================================================================ Header begin
// Copyright (c) 2018 Nikhef - Dutch National Institute for Subatomic Physics.
// All rights reserved
// -----------------------------------------------------------------------------
// FILE NAME         : ni_sync_l2l_m.v
// DEVELOPER         : Arseniy Vitkovskiy
// DEVELOPER'S EMAIL : arseniyv@nikhef.nl
// DEPARTMENT        : Electronics Technology
// -----------------------------------------------------------------------------
// REVISION HISTORY
// VERSION  DATE        AUTHOR              DESCRIPTION
// 1.00     2018-04-06  Arseniy Vitkovskiy  Initial version
// 1.10     2023-08-30  Arseniy Vitkovskiy  Fixed the number of synchronization 
//                                          stages to be exactly equal to 
//                                          SYNC_STAGES_P (was SYNC_STAGES_P+1)
// -----------------------------------------------------------------------------
// TITLE       : Level Synchronizer
// DESCRIPTION : Synchronizes asynchronous input signal to destination clock
//               Requirements:
//                - Input data value must be stable for at least three 
//                  desination clock edges
// LANGUAGE    : Verilog IEEE 1364-2001
// -----------------------------------------------------------------------------
// STATUS      : Tested
// ================================================================== Header end

`ifndef NI_SYNC_L2L
`define NI_SYNC_L2L

module ni_sync_l2l_m #(
  parameter TECH_LIB_VEND_P = "BEHAVIORAL",                                      // Technology library vendor: BEHAVIORAL
  parameter SYNC_STAGES_P   = 2,                                                 // Number of synchronization stages (SYNC_STAGES_P >= 2)
  parameter SYNC_ALEVEL_P   = 1'b1                                               // Active level of the asynchronous signal
)(
  input  clk_i,                                                                  // Clock (destination)
  input  rst_i,                                                                  // Reset (destination)
  input  level_in_i,                                                             // Asynchronous input level (source clock domain)
  output level_out_o                                                             // Synchronous output level (destination clock domain)
);
  
  // Block instantiation correctness check and report
/* synopsys translate_off */
`ifdef GD_DEBUG_MSG_ON_C
  initial begin
    if ((TECH_LIB_VEND_P != "BEHAVIORAL") ||
        (SYNC_STAGES_P < 2)               ||
        (SYNC_ALEVEL_P > 1)) begin
      $display("%m: ERROR!\tBlock parameters assertion failed.");
    end else begin
      $display("%m: The block has been instantiated with the following parameters:");
      $display("\tTECH_LIB_VEND_P = %s", TECH_LIB_VEND_P);
      $display("\tSYNC_STAGES_P   = %1d", SYNC_STAGES_P);
      $display("\tSYNC_ALEVEL_P   = %1d", SYNC_ALEVEL_P);
    end
    $display();
  end
`endif
/* synopsys translate_on */

  generate 
    case (TECH_LIB_VEND_P)
      "BEHAVIORAL": begin: sync_l2l_behav_reg
        reg [SYNC_STAGES_P-2:0] level_out_reg;
        reg                     level_out_msb_reg;
        always @(posedge clk_i or `GD_RST_FEDGE_C(rst_i)) begin: sync_stages_reg
          if (`GD_RST_ACTIVE_C(rst_i)) begin
            {level_out_msb_reg,level_out_reg} <= {(SYNC_STAGES_P+1){!SYNC_ALEVEL_P[0]}};
          end else begin
            {level_out_msb_reg,level_out_reg} <= {level_out_reg,level_in_i};
          end
        end
        assign level_out_o = level_out_msb_reg;
      end
/*
      "TSMC65": begin: sync_l2l_tsmc65_reg
    
      end
*/
      default: begin: sync_l2l_wrong_tech_lib_vend_p_reg
        wrong_tech_lib_vend_m wrong_tech_lib_vend_u (
          .A ()
        );
      end
    endcase
  endgenerate

endmodule

`endif

// ================================================================ Footer begin
// END OF FILE
// ================================================================== Footer end