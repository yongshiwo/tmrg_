//systemVerilog HDL for "GWT_CC", "GWTDigital_1_VG" "systemVerilog"

/*

# ================================================================= Header begin
# Copyright (c) 2018 Nikhef - Dutch National Institute for Subatomic Physics.
# All rights reserved
# ------------------------------------------------------------------------------
# FILE NAME         : GWTDigital.sdc
# DEVELOPER         : Vladimir Gromov
# DEVELOPER'S EMAIL : vgromov@nikhef.nl
# DEPARTMENT        : Electronics Technology
# ------------------------------------------------------------------------------
# REVISION HISTORY
# VERSION  DATE        AUTHOR              DESCRIPTION
# 1.00     2018-11-18  Vladimir Gromov     Initial version
# 1.10     2018-11-28  Arseniy Vitkovskiy  Refined constraints
# ------------------------------------------------------------------------------
# TITLE       : Synthesis Constraints for GWTDigital
# PURPOSE     : LOGIC
# DESCRIPTION :                                              (Short description)
# SDC VERSION :                                                   (Default: 1.7)
# ------------------------------------------------------------------------------
# STATUS      :
# ====================================================================== SVN tag
# $Id: systemVerilog 7 2019/02/01 15:08:06 GMT gromov Exp $
# =================================================================== Header end

# ==============================================================================
# Set Units
# ==============================================================================
set_units -capacitance fF
set_units -time ns

# ==============================================================================
# Set Parameters
# ==============================================================================
set WCLK_PER          3.12
set RCLK_PER          1.56
set CLOCKS           [ list  clock_write  clock_read ]
set IN_DLY_WCLK_MAX  [ expr $WCLK_PER * 0.50 ]
set IN_DLY_WCLK_MIN   0
set IN_DLY_RCLK_MAX  [ expr $RCLK_PER - 0.20 ]
set IN_DLY_RCLK_MIN   0
set OUT_DLY_MAX      [ expr $RCLK_PER * 0.50 ]
set OUT_DLY_MIN       0
set OUT_DLY_POS_MAX  [ expr $RCLK_PER - 0.31 ]
set OUT_DLY_POS_MIN  [ expr $RCLK_PER - 0.36 ]
set OUT_DLY_NEG_MAX  [ expr $RCLK_PER - 0.31 ]
set OUT_DLY_NEG_MIN  [ expr $RCLK_PER - 0.36 ]

# ==============================================================================
# Create Clock
# ==============================================================================
create_clock [get_ports clock_write] -name clock_write -period $WCLK_PER -waveform {0 1.56}
create_clock [get_ports clock_read]  -name clock_read  -period $RCLK_PER -waveform {0 0.78}
set_clock_transition 0.02 [all_clocks]

# ==============================================================================
# Create Generated Clock
# ==============================================================================
# PLL and internally generated clocks would be in this section

# ==============================================================================
# Set Clock Uncertainty
# ==============================================================================
set_clock_uncertainty 0.20 -setup [get_clocks clock_write]
set_clock_uncertainty 0.02 -setup [get_clocks clock_read]

# ==============================================================================
# Set Clock Latency
# ==============================================================================
# Based on your board parameters you may or not have clock latency constraints

# ==============================================================================
# Set Clock Groups
# ==============================================================================
set_clock_groups -asynchronous -group [get_clocks clock_write] -group [get_clocks clock_read]

# ==============================================================================
# Set Input Delay
# ==============================================================================
set_input_delay -clock [get_clocks clock_write] -max $IN_DLY_WCLK_MAX [get_ports {dataIn}]
set_input_delay -clock [get_clocks clock_write] -min $IN_DLY_WCLK_MIN [get_ports {dataIn}]
set_input_delay -clock [get_clocks clock_read]  -max $IN_DLY_RCLK_MAX [get_ports dllLate]
set_input_delay -clock [get_clocks clock_read]  -min $IN_DLY_RCLK_MIN [get_ports dllLate]
set_input_transition 0.02 [all_inputs]

# ==============================================================================
# Set Output Delay
# ==============================================================================
set_output_delay -clock [get_clocks clock_read] -max $OUT_DLY_MAX [get_ports dllForceDown]
set_output_delay -clock [get_clocks clock_read] -min $OUT_DLY_MIN [get_ports dllForceDown]
set_output_delay -clock [get_clocks clock_read] -clock_rise -max $OUT_DLY_POS_MAX [get_ports {*dataOutPosReg}]
set_output_delay -clock [get_clocks clock_read] -clock_rise -min $OUT_DLY_POS_MIN [get_ports {*dataOutPosReg}]
set_output_delay -clock [get_clocks clock_read] -clock_fall -max $OUT_DLY_NEG_MAX [get_ports {*dataOutNegReg}]
set_output_delay -clock [get_clocks clock_read] -clock_fall -min $OUT_DLY_NEG_MIN [get_ports {*dataOutNegReg}]

# ==============================================================================
# Set False Path
# ==============================================================================
set_false_path -from [get_ports {RN GWTEnable Threshold_for_DLL_Lock dllConfirmCountSelect startUpEnable}]
set_false_path -to   [get_ports DLL_Lock]

# ==============================================================================
# Set Multicycle Path
# ==============================================================================
# Multicycle paths can be constrained in this section

# ==============================================================================
# Set Maximum Delay
# ==============================================================================
#set_max_delay 0.50 -from [get_clock clock_write] -to [get_pins {U0/reg_8/d}]
#set_max_delay 0.50 -from [get_clock clock_read]  -to [get_pins {U0/reg_8/d}]
#set_max_delay 0.13 -rise_from [get_clock clock_read] -to [get_ports dataOutPosReg]
#set_max_delay 0.13 -fall_from [get_clock clock_read] -to [get_ports dataOutNegReg]

# ==============================================================================
# Set Minimum Delay
# ==============================================================================
# Constrain your designs min delays here.

# ==============================================================================
# Set the drive capability of an external driver connected to the input ports
# ==============================================================================
#set_driving_cell

# ==============================================================================
# Set the load that the ports see outside the design
# ==============================================================================
#set_load_unit -femtofarads
set_load 10 [all_outputs]
set_max_fanout 1 [all_inputs]

# ==============================================================================
# Library cells to be avoided by technology mapper
# ==============================================================================
#set_dont_use

# ==============================================================================
# Preserve design objects
# ==============================================================================
#set_dont_touch


*/

`timescale 1ns/1ps



module GWTDigital_1_VG (
    input wire clock_write,
    input wire clock_read,
    input wire RN_dig,
    input wire RN_fifo,
    input wire GWTEnable,
    input wire [31:0]dataIn,

    input wire dllLate,                                             ///> Output of the Phase Detector block in the DLL cell
    input wire [5:0] Threshold_for_DLL_Lock,                   ///> Threshold for consecutives 0s or 1s : range: 4 ...64
    output wire DLL_Lock,

    input wire [1:0] dllConfirmCountSelect,
    input wire startUpEnable,
    output wire dllForceDown,

    output wire [7:0] dataOutPosReg,
    output wire [7:0] _dataOutPosReg,
    output wire [7:0] dataOutNegReg,
    output wire [7:0] _dataOutNegReg,
    inout  VDDD, VSSD,

    output  wire [15:0] data_mux,
    output  wire        start_write,
    output  wire        start_read,
    output  wire [1:0]  sel_in_wrt,
    output  wire [2:0]  sel_read,
    output  wire [31:0] data_mem_0, data_mem_1, data_mem_2, data_mem_3 ,
    output  wire [15:0] data_pos
    );

    GWTFifo  U0 (
    .data_in (dataIn),
    .GWTEnable (GWTEnable),
    .reset (RN_fifo),
    .clk_wrt (clock_write),
    .data_mux (data_mux),
    .clk_read (clock_read),
    .data_out_pos (dataOutPosReg),
    .data_out_neg (dataOutNegReg),
    ._data_out_pos (_dataOutPosReg),
    ._data_out_neg (_dataOutNegReg),
    .start_write (start_write),
    .start_read (start_read),
    .sel_in_wrt (sel_in_wrt) ,
    .sel_read (sel_read),
    .data_mem_0 (data_mem_0) ,
    .data_mem_1 (data_mem_1) ,
    .data_mem_2 (data_mem_2),
    .data_mem_3 (data_mem_3),
    .data_pos (data_pos) );

    GWTLockDetector U1 (.reset (RN_dig), .clock (clock_read), .dllLate (dllLate), .Threshold_for_DLL_Lock (Threshold_for_DLL_Lock), .DLL_Lock (DLL_Lock));

    dllStartUp U2 ( .clock (clock_read), .dllConfirmCountSelect (dllConfirmCountSelect), .reset(RN_dig), .GWTEnable (GWTEnable), .startUpEnable (startUpEnable), .dllLate (dllLate), .dllForceDown (dllForceDown)
    );

endmodule

module GWTFifo (data_in, GWTEnable, reset, clk_wrt, clk_read, data_mux, data_out_pos, data_out_neg, _data_out_pos, _data_out_neg, start_write, start_read, sel_in_wrt,sel_read, data_mem_0 , data_mem_1 ,  data_mem_2,  data_mem_3, data_pos );
    input [31:0] data_in;
    input GWTEnable, reset, clk_wrt, clk_read;
    output [7:0] data_out_pos, data_out_neg;
    output [7:0] _data_out_pos, _data_out_neg;
    output [15:0] data_mux;
    output start_write;
    output start_read;
    output  [1:0] sel_in_wrt;
    output  [2:0] sel_read;
    output  [31:0] data_mem_0, data_mem_1, data_mem_2, data_mem_3 ;
    output  [15:0] data_pos ;

    wire [1:0] sel_in_wrt;
    wire [3:0] sel_out_wrt;
    wire [2:0] sel_read;
    wire [31:0] data_mem_0, data_mem_1, data_mem_2, data_mem_3 ;

    wire [15:0] data_mux, data_pos, _data_pos;

    Nbit_register       #(1) reg_0 (.clk(!clk_wrt), .enable (GWTEnable),    .reset (reset),    .d (1'b1) ,          .q (rst_wrt_synch)) ;
    Nbit_register_no_EN #(1) reg_1 (.clk(!clk_wrt),                         .reset (reset),    .d (rst_wrt_synch) , .q (start_write)) ;
    Counter_2bit   counter_0 (.clk (clk_wrt),  .reset (start_write), .q (sel_in_wrt));
    Sel14  sel_0 (.sel (sel_in_wrt), .out (sel_out_wrt));

    Nbit_register #(32) reg_2 (.clk (clk_wrt), .enable (sel_out_wrt[0]), .reset (reset), .d (data_in), .q (data_mem_0));
    Nbit_register #(32) reg_3 (.clk (clk_wrt), .enable (sel_out_wrt[1]), .reset (reset), .d (data_in), .q (data_mem_1));
    Nbit_register #(32) reg_4 (.clk (clk_wrt), .enable (sel_out_wrt[2]), .reset (reset), .d (data_in), .q (data_mem_2));
    Nbit_register #(32) reg_5 (.clk (clk_wrt), .enable (sel_out_wrt[3]), .reset (reset), .d (data_in), .q (data_mem_3));

    Nbit_register_no_EN #(1) reg_6 (.clk(!clk_read), .reset (reset), .d (start_write) ,    .q (rst_read_synch)) ;
    Nbit_register_no_EN #(1) reg_7 (.clk(!clk_read), .reset (reset), .d (rst_read_synch) , .q (start_read)) ;

    Counter_3bit  counter_1 (.clk(clk_read),  .reset (start_read), .q (sel_read));

    Mux81  mux_1 (.a (data_mem_2[31:16]),.b ( data_mem_3[15:0] ),.c (data_mem_3[31:16]),.d (data_mem_0[15:0]), .f (data_mem_0[31:16]),.g (data_mem_1[15:0]),.h (data_mem_1[31:16]),.k (data_mem_2[15:0]),  .sel (sel_read),.out (data_mux));

    Nbit_register_no_EN #(16) reg_8 (.clk(clk_read), .reset (reset), .d (data_mux) , .q (data_pos), .q_bar(_data_pos)) ;
    Nbit_register_no_EN #(8)  reg_9 (.clk(!clk_read), .reset (reset), .d (data_pos[15:8]) , .q (data_out_neg), .q_bar (_data_out_neg)) ;

    assign   data_out_pos = data_pos[7:0];
    assign   _data_out_pos = _data_pos[7:0];

endmodule


module Nbit_register(clk, enable, reset, d, q);
    parameter NIB=32 ;
    input clk;
    input enable;
    input reset;
    input [NIB-1:0] d;
    output reg [NIB-1:0] q ;


    always @ (posedge clk or negedge reset)
    begin
        if (reset == 1'b0)
        begin
            q <= {NIB{1'b0}} ;
        end
        else if (enable == 1'b1)
        begin
            q <= d;
        end
    end
endmodule


module Nbit_register_no_EN(clk, reset, d, q, q_bar);
    parameter NIB=32 ;
    input clk;
    input reset;
    input [NIB-1:0] d;
    output reg [NIB-1:0] q ;
    output reg [NIB-1:0] q_bar ;

    assign q_bar = ~q;
    always @ (posedge clk or negedge reset)
    begin
        if (reset == 1'b0)
        begin
            q <= {NIB{1'b0}};
        end
        else
        begin
            q <= d;
        end
    end
endmodule




module Counter_2bit (clk,  reset, q);
    input clk;
    input reset;
    output reg [1:0] q ;


    always @(posedge clk or negedge reset)
    begin
        if (reset == 1'b0)    q <= 2'b00;
        else                    q <= q + 1'b1;
    end

endmodule





module Sel14 (sel, out);
    input  [1:0] sel ;
    output  reg [3:0]  out;

    always @ (sel) begin
        case (sel)
            2'b00 : out <= 4'b0001;
            2'b01 : out <= 4'b0010;
            2'b10 : out <= 4'b0100;
            2'b11 : out <= 4'b1000;
        endcase
    end
endmodule






module Counter_3bit (clk,  reset, q);
    input clk;
    input reset;
    output reg [2:0] q ;


    always @(posedge clk or negedge reset)
    begin
        if (reset == 1'b0)    q <= 3'b000;
        else                    q <= q + 1'b1;
    end

endmodule



module Mux81 (a,b,c,d,f,g,h,k,sel,out);
    input  [15:0] a,b,c,d,f,g,h,k;
    input  [2:0] sel ;
    output  reg [15:0] out;

    always @ (a or b or c or d or  f or g or h or k or sel) begin
        case (sel)
            3'b000 : out <= a;
            3'b001 : out <= b;
            3'b010 : out <= c;
            3'b011 : out <= d;
            3'b100 : out <= f;
            3'b101 : out <= g;
            3'b110 : out <= h;
            3'b111 : out <= k;
        endcase
    end
endmodule





//LOCK Detector
//Monitors dllLate signal
module GWTLockDetector (reset, clock, dllLate, Threshold_for_DLL_Lock, DLL_Lock);
    //parameter  BITS_LOCK_RANGE = 6;
    //---------------------------------------------
    // INPUT PORTS
    //---------------------------------------------
    input wire reset;                            ///> Active low asynchronous Reset
    input wire clock;                            ///> [clk320MHz]
    input wire dllLate;                        ///> Output of the Phase Detector block in the DLL cell
    input wire [5:0] Threshold_for_DLL_Lock;                   ///> Threshold for consecutives 0s or 1s : range: 4 ...64
    //---------------------------------------------
    // OUTPUT PORTS
    //---------------------------------------------
    output wire DLL_Lock;

    reg [5:0] LockCounterH, LockCounterL;


    always @(posedge clock or negedge reset)
    begin
        if (reset == 1'b0)
        begin
            LockCounterH <= 6'b000000;
            LockCounterL <= 6'b000000;

        end
        else
        begin
            if ( dllLate == 1'b1 )
            begin
                if (LockCounterH == 6'b111111) // prevent counter turnaround --> counterH = 63 = 3F
                begin
                    LockCounterH <= 6'b111111;   //stay --> counterH = 63 = 3F
                end
                else
                begin
                    LockCounterH <= LockCounterH + 1'b1;
                    LockCounterL <=  6'b000000;
                end
            end
            else
            begin
                if (LockCounterL == 6'b111111) // prevent counter turnaround --> counterH = 63 = 3F
                begin
                    LockCounterL <=  6'b111111;  // stay --> counterH = 63 = 3F
                end
                else
                begin
                    LockCounterL <= LockCounterL + 1'b1;
                    LockCounterH <=  6'b000000;
                end
            end


        end

    end

    assign DLL_Lock = !((LockCounterH >= Threshold_for_DLL_Lock-1) || (LockCounterL >= Threshold_for_DLL_Lock-1) || !reset) ;


endmodule









//Verilog HDL for GWT_CC_digital for TimePix4 readout chip

// Created: Paulo Moreira & Edited by Vladimir Gromov - 30/10/2018


module
    dllStartUp (
    input wire clock,

    input wire [1:0] dllConfirmCountSelect,

    input wire reset,
    input wire GWTEnable,
    input wire startUpEnable,
    input wire dllLate,

    // Outputs:
    output wire dllForceDown
    );


    wire [11:0] nextCount;
    wire [1:0] nextState;

    wire [11:0] count;
    wire [1:0] state;


    NextStateCombinationalProcedure U0(
    .dllConfirmCountSelect(dllConfirmCountSelect),
    .dllLate(dllLate),
    .count(count),
    .state(state),

    // Outputs:
    .nextDllForceDown(nextDllForceDown),
    .nextCount(nextCount),
    .nextState(nextState)
    );



    ClockResetProcedure U1(
    .clock(clock),
    .reset(reset),
    .GWTEnable(GWTEnable),
    .startUpEnable(startUpEnable),
    .nextDllForceDown(nextDllForceDown),
    .nextCount(nextCount),
    .nextState(nextState),

    .dllForceDown(dllForceDown),
    .count(count),
    .state(state)
    );



endmodule









module  NextStateCombinationalProcedure (
    // ePortRxDllInitializationFlowControl (
    // Control:
    input [1:0] dllConfirmCountSelect,
    input dllLate,
    input wire [11:0] count,
    input wire [1:0] state,

    // Outputs:

    output reg nextDllForceDown,
    output reg [11:0] nextCount,
    output reg [1:0] nextState
    );


    localparam resetState        = 2'b00;
    localparam forceDownState    = 2'b01;
    localparam confirmEarlyState = 2'b10;
    localparam freeRunningState  = 2'b11;


    reg [11:0] endCount;

    always @(dllConfirmCountSelect)
    begin
        case(dllConfirmCountSelect)
            2'b00 : endCount = 12'b000000111111;
            2'b01 : endCount = 12'b000100000000;
            2'b10 : endCount = 12'b001000000000;
            2'b11 : endCount = 12'b100000000000;
        endcase
    end



    always @(dllLate or count or state or endCount)
    begin
        case (state)
            resetState :
            begin

                nextDllForceDown = 1'b1;
                nextCount = 12'b000000000000;
                nextState = forceDownState;
            end

            forceDownState :
            begin
                if (dllLate)
                begin

                    nextDllForceDown = 1'b1;
                    nextCount = 12'b000000000000;
                    nextState = forceDownState;
                end
                else
                begin

                    nextDllForceDown = 1'b1;
                    nextCount = count + 12'b000000000001;
                    nextState = confirmEarlyState;
                end
            end

            confirmEarlyState :
            begin
                if (dllLate)
                begin

                    nextDllForceDown = 1'b1;
                    nextCount = 12'b000000000000;
                    nextState = forceDownState;
                end
                else
                begin
                    if (count == endCount)
                    begin

                        nextDllForceDown = 1'b0;
                        nextCount = 12'b000000000000;
                        nextState = freeRunningState;
                    end
                    else
                    begin

                        nextDllForceDown = 1'b1;
                        nextCount = count + 12'b000000000001;
                        nextState = confirmEarlyState;
                    end
                end
            end

            freeRunningState :
            begin

                nextDllForceDown = 1'b0;
                nextCount = 12'b000000000000;
                nextState = freeRunningState;
            end


        endcase
    end
endmodule





module  ClockResetProcedure (
    //    ePortRxDllInitializationRegisters (
    input wire clock,

    input wire reset,
    input wire GWTEnable,
    input wire startUpEnable,
    input wire nextDllForceDown,
    input wire [11:0] nextCount,
    input wire [1:0] nextState,

    output reg dllForceDown,
    output reg [11:0] count,
    output reg [1:0] state
    );


    //wire nextDllForceDown;

    //wire [11:0] nextCount;
    //wire [1:0] nextState;

    //reg [11:0] count_test;
    //reg [1:0] state_test;

    always @(posedge clock or negedge reset)
    begin
        if (reset == 1'b0)
        begin
            dllForceDown <= 1'b0;
            count <= 12'b000000000000;
            state <= 2'b00;
        end
        else
        //if (GWTEnable == 1'b1 && startUpEnable == 1'b1 && state != 2'b10)

        begin
            dllForceDown <= nextDllForceDown & GWTEnable & startUpEnable ;
            count <= nextCount & {12{GWTEnable}} & {12{startUpEnable}};
            state <= nextState & {2{GWTEnable}} & {2{startUpEnable}};
        end
    end


endmodule
