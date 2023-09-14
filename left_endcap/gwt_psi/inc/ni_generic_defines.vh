// ================================================================ Header begin
// Copyright (c) 2017 Nikhef - Dutch National Institute for Subatomic Physics.
// All rights reserved
// -----------------------------------------------------------------------------
// FILE NAME         : ni_generic_defines.vh
// DEVELOPER         : Arseniy Vitkovskiy
// DEVELOPER'S EMAIL : arseniyv@nikhef.nl
// DEPARTMENT        : Electronics Technology
// -----------------------------------------------------------------------------
// REVISION HISTORY
// VERSION  DATE        AUTHOR              DESCRIPTION
// 1.00     2017-11-14  Arseniy Vitkovskiy  Initial revision
// -----------------------------------------------------------------------------
// TITLE       : Generic defines
// DESCRIPTION : This header file contains generic definitions to be used in the
//               entire project.
// LANGUAGE    : Verilog IEEE 1364-2005
// -----------------------------------------------------------------------------
// STATUS      : --                        (Synthesized/Verified/Silicon proven)
// ================================================================== Header end

`ifndef NI_GENERIC_DEFINES__
`define NI_GENERIC_DEFINES__

`timescale 1 ns / 1 ps

// Reset
`define GD_RST_ALEVEL_C               1'b0                                       // Set reset active level
`define GD_RST_FEDGE_C(reset_signal)  negedge reset_signal                       // Use to detect reset front edge when it goes to active level (check for the inferred NOT cell on reset line ???)
`define GD_RST_BEDGE_C(reset_signal)  posedge reset_signal                       // Use to detect reset back edge when it goes to inactive level (check for the inferred NOT cell on reset line ???)
`define GD_RST_ACTIVE_C(reset_signal) reset_signal == `GD_RST_ALEVEL_C           // Use as a condition for active reset level

// Example of reset defines usage:
//   always @(posedge clk_i or `GD_RST_FEDGE_C(reset_i)) begin
//     if (`GD_RST_ACTIVE_C(reset_i))
//       reg <= init_reg_val;
//     else 
//       reg <= wire;
//   end

// Stream asynchronous read/write select signal implementation options:
// - Binary counter: comment out corresponding defines below
// - Shift register: uncomment the corresponding defines below
//`define SHIFT_REG_WSEL_IMPL_C
//`define SHIFT_REG_RSEL_IMPL_C

// Debug messages enable
`define GD_DEBUG_MSG_ON_C 

`endif  // NI_GENERIC_DEFINES__

// ================================================================ Footer begin
// END OF FILE
// ================================================================== Footer end
