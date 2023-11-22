// ================================================================ Header begin
// Copyright (c) 2023 Nikhef - Dutch National Institute for Subatomic Physics.
// All rights reserved
// -----------------------------------------------------------------------------
// FILE NAME         : ni_su_dll_m.v
// DEVELOPERs        : Vladimir Gromov
// DEVELOPER'S EMAIL : vgromov@nikhef.nl
// DEPARTMENT        : Electronics Technology
// -----------------------------------------------------------------------------
// REVISION HISTORY
// VERSION  DATE        AUTHOR              DESCRIPTION
// 1.00     2023-09-29  Arseniy Vitkovskiy  Initial version
// 1.01     2023-10-17  Arseniy Vitkovskiy  Removed rst_fb_i
// -----------------------------------------------------------------------------
// TITLE       : DLL startup FSM
// DESCRIPTION : FSM that pushes DLL towards the target frequency
//
// LANGUAGE    : Verilog IEEE 1364-2005
// -----------------------------------------------------------------------------
// STATUS      : (Development/Verified/Silicon proven)
// ================================================================== Header end

//`ifndef NI_SU_DLL
//`define NI_SU_DLL

module ni_su_dll_m #(
  parameter CFG_WIDTH_P =  2                                                     // DLL startup configuration width
)(
  input                    clk_ref_i,                                            // Reference clock
  input                    clk_fb_i,                                             // Feedback clock
  input                    rst_ref_i,                                            // Reference reset (async set, sync. release with clk_ref_i)
//  input                    rst_fb_i,
  input  [CFG_WIDTH_P-1:0] cfg_i,
  input                    en_i,
  output                   force_o
);

  // verilog_lint: waive-start parameter-name-style
  localparam INIT_S          = 2'b00;
  localparam FORCE_DOWN_S    = 2'b01;
  localparam EARLY_CONFIRM_S = 2'b10;
  localparam FREE_RUN_S      = 2'b11;
  // verilog_lint: waive-stop parameter-name-style

  reg  [1:0] curr_state_r, next_state_r;
  reg [11:0] curr_count_r, next_count_r, stop_count_r;
  reg fe_r;
  reg force_down_r, force_r;

  // Counter limit decoder
  always @* begin: cfg_decoder_l
    case(cfg_i)
        2'b00: stop_count_r = 12'b000000111111;
        2'b01: stop_count_r = 12'b000100000000;
        2'b10: stop_count_r = 12'b001000000000;
        2'b11: stop_count_r = 12'b100000000000;
      default: stop_count_r = 12'b000000111111;
    endcase
  end

  // Frequency error detector
  always @(posedge clk_fb_i or `GD_RST_FEDGE_C(rst_ref_i)) begin: fe_detector_l
    if (`GD_RST_ACTIVE_C(rst_ref_i)) begin
      fe_r <= 1'b0;
    end
    else begin
      fe_r <= clk_ref_i;
    end
  end

  // FSM state logic
  always @* begin
    case (curr_state_r)
      INIT_S: begin
        force_down_r = 1'b1;
        next_count_r = 12'b000000000000;
        next_state_r = FORCE_DOWN_S;
      end

      FORCE_DOWN_S: begin
        if (fe_r) begin
          force_down_r = 1'b1;
          next_count_r = 12'b000000000000;
          next_state_r = FORCE_DOWN_S;
        end
        else begin
          force_down_r = 1'b1;
          next_count_r = curr_count_r + 12'b000000000001;
          next_state_r = EARLY_CONFIRM_S;
        end
      end

      EARLY_CONFIRM_S: begin
        if (fe_r) begin
          force_down_r = 1'b1;
          next_count_r = 12'b000000000000;
          next_state_r = FORCE_DOWN_S;
        end
        else begin
          if (curr_count_r == stop_count_r) begin
            force_down_r = 1'b0;
            next_count_r = 12'b000000000000;
            next_state_r = FREE_RUN_S;
          end
          else begin
            force_down_r = 1'b1;
            next_count_r = curr_count_r + 12'b000000000001;
            next_state_r = EARLY_CONFIRM_S;
          end
        end
      end

      FREE_RUN_S: begin
        force_down_r = 1'b0;
        next_count_r = 12'b000000000000;
        next_state_r = FREE_RUN_S;
      end

      default: begin
        force_down_r = 1'b0;
        next_count_r = 12'b000000000000;
        next_state_r = INIT_S;
      end
    endcase
  end

  // FSM state registers
  always @(posedge clk_ref_i or `GD_RST_FEDGE_C(rst_ref_i)) begin: fsm_state_reg
    if (`GD_RST_ACTIVE_C(rst_ref_i)) begin
      force_r <= 1'b0;
      curr_count_r <= 12'b000000000000;
      curr_state_r <= INIT_S;
    end
    else if (en_i) begin
      force_r <= force_down_r;
      curr_count_r <= next_count_r;
      curr_state_r <= next_state_r;
    end
    else begin
      force_r <= 1'b0;
      curr_count_r <= 12'b000000000000;
      curr_state_r <= INIT_S;
    end
  end

  assign force_o = force_r;

endmodule

//`endif // NI_SU_DLL

// ================================================================ Footer begin
// END OF FILE
// ================================================================== Footer end
