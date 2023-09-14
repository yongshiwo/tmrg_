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
  parameter WDATA_WIDTH_P = 32,                                                  // Write data width
  // Do not change parameters below:
  parameter RDATA_WIDTH_P = WDATA_WIDTH_P/2,                                     // Read data width is half the write data width
  parameter DDR_DATA_WIDTH_P = RDATA_WIDTH_P/2                                   // Double data rate data width
)(
  input  clock_write,
  input  clock_read,
  input  RN_dig,
  input  RN_fifo,
  input  GWTEnable,
  input  [31:0]dataIn,
         
  input  dllLate,				                         	///> Output of the Phase Detector in the DLL cell
  input  [5:0] Threshold_for_DLL_Lock,	               ///> Threshold for consecutives 0s or 1s : range: 4 ...64
  output DLL_Lock,
  
  input  [1:0] dllConfirmCountSelect,
  input  startUpEnable,
  output dllForceDown,
    
  output [7:0] dataOutPosReg,
  output [7:0] _dataOutPosReg,
  output [7:0] dataOutNegReg,
  output [7:0] _dataOutNegReg
);

  wire rst_w_sync_w, rst_r_sync_w;
  wire [RDATA_WIDTH_P-1:0] rdata_w;
  
  reg [DDR_DATA_WIDTH_P-1:0] rdata_n_r;

  // Reset synchronizers
  ni_sync_rst_m #(
    .TECH_LIB_VEND_P  ("BEHAVIORAL"),
    .SYNC_STAGES_P    (2)
  )
  rst_w_sync_u (
    .clk_i     (clock_write),
    .rst_in_i  (RN_fifo),
    .rst_out_o (rst_w_sync_w) 
  ); 

  ni_sync_rst_m #(
    .TECH_LIB_VEND_P  ("BEHAVIORAL"),
    .SYNC_STAGES_P    (2)
  )
  rst_r_sync_u (
    .clk_i     (clock_read),
    .rst_in_i  (rst_w_sync_w),
    .rst_out_o (rst_r_sync_w) 
  ); 

  // Asynchronous stream FIFO
  ni_stream_afifo_m #(
    .WDATA_WIDTH_P (WDATA_WIDTH_P)
  )
  stream_afifo_u (
    // Write interface
    .clk_w_i (clock_write),
    .rst_w_i (rst_w_sync_w),
    .en_i    (GWTEnable),
    .wdata_i (dataIn),
    // Read interface
    .clk_r_i (clock_read),
    .rst_r_i (rst_r_sync_w),
    .rdata_o (rdata_w)
  );

  // Double data rate
  always @(posedge ~clock_read or `GD_RST_FEDGE_C(rst_r_sync_w)) begin
    if (`GD_RST_ACTIVE_C(rst_r_sync_w)) begin
      rdata_n_r <= {DDR_DATA_WIDTH_P{1'b0}};
    end
    else begin
      rdata_n_r <= rdata_w[RDATA_WIDTH_P-1:DDR_DATA_WIDTH_P];
    end
  end

  assign dataOutPosReg = rdata_w[DDR_DATA_WIDTH_P-1:0];
  assign dataOutNegReg = rdata_n_r;
  assign _dataOutPosReg = ~ dataOutPosReg;
  assign _dataOutNegReg = ~ dataOutNegReg;



  
  
  
  
  GWTLockDetector U1 (.reset (RN_dig), .clock (clock_read), .dllLate (dllLate), .Threshold_for_DLL_Lock (Threshold_for_DLL_Lock), .DLL_Lock (DLL_Lock));
  dllStartUp U2 ( .clock (clock_read), .dllConfirmCountSelect (dllConfirmCountSelect), .reset(RN_dig), .GWTEnable (GWTEnable), .startUpEnable (startUpEnable), .dllLate (dllLate), .dllForceDown (dllForceDown));


endmodule

`endif // NI_DIGITAL_IF

// ================================================================ Footer begin
// END OF FILE
// ================================================================== Footer end
