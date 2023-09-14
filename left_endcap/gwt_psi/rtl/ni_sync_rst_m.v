// ================================================================ Header begin
// Copyright (c) 2018 Nikhef - Dutch National Institute for Subatomic Physics.
// All rights reserved
// -----------------------------------------------------------------------------
// FILE NAME         : ni_sync_rst_m.v
// DEVELOPER         : Arseniy Vitkovskiy
// DEVELOPER'S EMAIL : arseniyv@nikhef.nl
// DEPARTMENT        : Electronics Technology
// -----------------------------------------------------------------------------
// REVISION HISTORY
// VERSION  DATE        AUTHOR              DESCRIPTION
// 1.00     2018-11-18  Arseniy Vitkovskiy  Initial version
// 1.10     2023-09-08  Arseniy Vitkovskiy  Substituted RSTSYNC_ALEVEL_P with 
//                                          `GD_RST_ALEVEL_C from 
//                                          ni_generic_defines.vh file.
// -----------------------------------------------------------------------------
// TITLE       : Reset Synchronizer
// DESCRIPTION : Synchronizes asynchronous Reset signal to destination clock
// LANGUAGE    : Verilog IEEE 1364-2001
// -----------------------------------------------------------------------------
// STATUS      : 
// ================================================================== Header end

`ifndef NI_SYNC_RST
`define NI_SYNC_RST

module ni_sync_rst_m #(
  parameter TECH_LIB_VEND_P  = "BEHAVIORAL",                                     // Technology library vendor: BEHAVIORAL
  parameter SYNC_STAGES_P    = 2                                                 // Number of synchronization stages (SYNC_STAGES_P >= 2)
//  parameter RSTSYNC_ALEVEL_P = 1'b0                                              // Active level of the asynchronous reset
)(
  input  clk_i,                                                                  // Clock (destination)
  input  rst_in_i,                                                               // Asynchronously released reset signal (source clock domain)
  output rst_out_o                                                               // Synchronously released reset signal (destination clock domain)
);
  
  // Block instantiation correctness check and report
/* synopsys translate_off */
`ifdef GD_DEBUG_MSG_ON_C
  initial begin
    if ((TECH_LIB_VEND_P != "BEHAVIORAL") ||
        (SYNC_STAGES_P < 2)               
//        (RSTSYNC_ALEVEL_P > 1)
        ) begin
      $display("%m: ERROR!\tBlock parameters assertion failed.");
    end else begin
      $display("%m: The block has been instantiated with the following parameters:");
      $display("\tTECH_LIB_VEND_P  = %s",  TECH_LIB_VEND_P);
      $display("\tSYNC_STAGES_P    = %1d", SYNC_STAGES_P);
//      $display("\tRSTSYNC_ALEVEL_P = %b",  RSTSYNC_ALEVEL_P);
    end
    $display();
  end
`endif
/* synopsys translate_on */

generate case (TECH_LIB_VEND_P)

  // Behavioral implementation
  "BEHAVIORAL": begin: sync_rst_behav_reg
    
    reg [SYNC_STAGES_P-1:0] rst_out_reg;
    
    always @(posedge clk_i or `GD_RST_FEDGE_C(rst_in_i)) begin: sync_stages_reg
      if (`GD_RST_ACTIVE_C(rst_in_i)) begin
        rst_out_reg <= {SYNC_STAGES_P{`GD_RST_ALEVEL_C}};
      end else begin
        rst_out_reg <= {rst_out_reg[SYNC_STAGES_P-2:0], ~`GD_RST_ALEVEL_C};
      end
    end
    assign rst_out_o = rst_out_reg[SYNC_STAGES_P-1];
  end

/*
  "TSMC65": begin: sync_rst_tsmc65_reg

  end
*/

  default: begin: sync_rst_wrong_tech_lib_vend_p_reg
    wrong_tech_lib_vend_m wrong_tech_lib_vend_u (
      .A ()
    );
  end

endcase endgenerate

endmodule

`endif // NI_SYNC_RST

// ================================================================ Footer begin
// END OF FILE
// ================================================================== Footer end
