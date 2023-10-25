// ================================================================ Header begin
// Copyright (c) 2023 Nikhef - Dutch National Institute for Subatomic Physics.
// All rights reserved
// -----------------------------------------------------------------------------
// FILE NAME         : ni_dly_cell_wrp_m.v
// DEVELOPER         : Arseniy Vitkovskiy
// DEVELOPER'S EMAIL : arseniyv@nikhef.nl
// DEPARTMENT        : Electronics Technology
// -----------------------------------------------------------------------------
// REVISION HISTORY
// VERSION  DATE        AUTHOR              DESCRIPTION
// 1.00     2023-03-31  Arseniy Vitkovskiy  Initial version
// 1.10     2023-10-17  Arseniy Vitkovskiy  Added TOWERSEMI65 STD_13T_DFM_1P2V_LVT
// 1.20     2023-10-25  Arseniy Vitkovskiy  Bug fix in delay modeling:
//                                          Since continuous assign statement 
//                                          swallowed short pulses, changed it for
//                                          a nonblocking assignment to represent
//                                          correct transport delay.
// -----------------------------------------------------------------------------
// TITLE       : Delay cell wrapper
// DESCRIPTION : Wrapper for the following delay libcells:
//               TSMC28:
//               - DEL200MD1BWP35P140
//               - DEL200MD1BWP35P140LVT
//               - DEL200MD1BWP35P140UHVT
//               - DEL200MD1BWP35P140ULVT
//               - DEL025D1BWP7T35P140UHVT
//               - DEL025D1BWP7T35P140ULVT
//               - DEL200MD1BWP7T40P140
//               - DEL200MD1BWP7T40P140LVT
//               - DEL025D1BWP7T40P140UHVT
//               - DEL050MD1BWP7T40P140UHVT
//               - DEL075MD1BWP7T40P140UHVT
//               - DEL100MD1BWP7T40P140UHVT
//               - DEL150MD1BWP7T40P140UHVT
//               - DEL200MD1BWP7T40P140UHVT
//               - DEL250MD1BWP7T40P140UHVT
//               - DEL200MD1BWP7T40P140ULVT
//               TOWERSEMI65:
//               - DFMDL01D1
//               - DFMDL02D1
//               
// LANGUAGE    : Verilog IEEE 1364-2001
// -----------------------------------------------------------------------------
// STATUS      : 
// ===================================================================== SVN tag
// $Id:  $
// ================================================================== Header end

`timescale 1ns/10fs

module ni_dly_cell_wrp_m #(
  parameter CELL_NAME_P      = "BEHAVIORAL",                                     // Delay cell name: (e.g. BEHAVIORAL, DEL200MD1BWP35P140, etc.)
  parameter BEH_DLY_STAGE_P  = 1,                                                // Single stage delay value for BEHAVIORAL model (ns)
  parameter DLY_STAGES_P     = 1                                                 // Number of delay stages (DLY_STAGES_P >= 0)
)(
  input  d_i,
  output z_o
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

  wire [DLY_STAGES_P-1:0] del_stage_w;
  reg    [DLY_STAGES_P:0] del_stage_r;

  always @*
    del_stage_r[0] = d_i;

  generate case(CELL_NAME_P)

    // Behavioral implementation
    "BEHAVIORAL": begin: dly_cell_wrp_beh_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #BEH_DLY_STAGE_P
          /* synopsys translate_on */
            del_stage_r[i];
      end
    end
    // TSMC28 tcbn28hpcplusbwp35p140 ---------------------------------------------
    "DEL200MD1BWP35P140": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL200MD1BWP35P140 del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.2 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end

    "DEL200MD1BWP35P140LVT": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL200MD1BWP35P140LVT del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.2 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end

    "DEL200MD1BWP35P140UHVT": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL200MD1BWP35P140UHVT del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.2 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end

    "DEL200MD1BWP35P140ULVT": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL200MD1BWP35P140ULVT del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.2 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end

    // TSMC28 tcbn28hpcplusbwp7t35p140 -------------------------------------------
    "DEL025D1BWP7T35P140UHVT": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL025D1BWP7T35P140UHVT del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.025 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end

    "DEL025D1BWP7T35P140ULVT": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL025D1BWP7T35P140ULVT del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.025 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end

    // TSMC28 tcbn28hpcplusbwp7t40p140 -------------------------------------------
    "DEL200MD1BWP7T40P140": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL200MD1BWP7T40P140 del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.2 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end

    "DEL200MD1BWP7T40P140LVT": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL200MD1BWP7T40P140LVT del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.2 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end

    "DEL025D1BWP7T40P140UHVT": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL025D1BWP7T40P140UHVT del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.025 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end

    "DEL050MD1BWP7T40P140UHVT": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL050MD1BWP7T40P140UHVT del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.050 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end

    "DEL075MD1BWP7T40P140UHVT": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL075MD1BWP7T40P140UHVT del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.075 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end

    "DEL100MD1BWP7T40P140UHVT": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL100MD1BWP7T40P140UHVT del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.100 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end

    "DEL150MD1BWP7T40P140UHVT": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL150MD1BWP7T40P140UHVT del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.150
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end

    "DEL200MD1BWP7T40P140UHVT": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL200MD1BWP7T40P140UHVT del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.2 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end

    "DEL250MD1BWP7T40P140UHVT": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL250MD1BWP7T40P140UHVT del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.250 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end

    "DEL200MD1BWP7T40P140ULVT": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DEL200MD1BWP7T40P140ULVT del_cell_manual_u (
          .I (del_stage_r[i]), 
          .Z (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.2 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end
    
    // TOWERSEMI 65nm STD_13T_DFM_1P2V_LVT ---------------------------------------
    "DFMDL01D1": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DFMDL01D1 del_cell_manual_u (
          .A (del_stage_r[i]), 
          .Y (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.12
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end
    
    "DFMDL02D1": begin: dly_wrp_cell_g
      genvar i;
      for (i = 0; i < DLY_STAGES_P; i=i+1) begin: dly_stage_g
        DFMDL02D1 del_cell_manual_u (
          .A (del_stage_r[i]), 
          .Y (del_stage_w[i])
        );
        always @*
          del_stage_r[i+1] <= 
          /* synopsys translate_off */
            #0.3 
          /* synopsys translate_on */
            del_stage_w[i];
      end
    end
    
    // Wrong library cell parameter ----------------------------------------------
    default: begin: dly_cell_wrp_wrong_cell_name_g
      wrong_cell_name_m wrong_cell_name_u (
        .A ()
      );
    end

  endcase endgenerate

  assign z_o = del_stage_r[DLY_STAGES_P];

endmodule

// ================================================================ Footer begin
// END OF FILE
// ================================================================== Footer end
