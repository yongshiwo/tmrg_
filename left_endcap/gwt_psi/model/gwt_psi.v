/*******************************************************************************
// GWT-PSI serializer block provided by NIKHEF
// self containted block with:
//    - digital control
//    - serializer
//    - PLL
//    - LDO
**                                                                             *
**                                                                             *
**  History:                                                                   *
**  Nikhef    : Created                                                        *
**  2023/08/29 Piotr Dorosz    : adapted for synthesis                         *
**                                                                             *
********************************************************************************/
// verilog_lint: waive-start module-filename
// verilog_lint: waive-start macro-name-style

`timescale 1fs / 1fs `celldefine
module gwt_psi (
    input wire clock_write,   //clk_wr_fifo_320M_i,
    input wire clk_ref_40MHz, //clk_gwt_psi_ref_40M_i,

    input wire RN_dig,
    input wire RN_fifo,
    input wire RN_analog,
    input wire GWTEnable,
    input wire [31:0] dataIn,
    input wire [5:0] Threshold_for_DLL_Lock,
    output wire DLL_Lock,
    input wire [1:0] dllConfirmCountSelect,
    input wire startUpEnable,

    output wire driver_out,
    output wire _driver_out

);
  wire DLL_Lock_tmp;
  wire pll_clk640M;
  reg [3:0] cnt;

  // PLL analog macro cell
  reg dllLate_rndm;
  parameter BasePeriodFs = 25_000_000.0;
  reg pll_clk10G24;  // if this model needs to be synthesized, this signal has to come from outside
  initial pll_clk10G24 = 0;
  always #(BasePeriodFs / 256 / 2) pll_clk10G24 = !pll_clk10G24;

  always @(posedge pll_clk10G24) begin
    if (!RN_dig) begin
      cnt <= #1 4'd0;
      dllLate_rndm <= #1 0;
    end else cnt <= #1 cnt + 4'd1;
  end

  assign pll_clk640M = cnt[3];

  // interconnects
  wire dllLate;
  wire dllForceDown;

  wire [7:0] dataOutPosReg;
  wire [7:0] _dataOutPosReg;
  wire [7:0] dataOutNegReg;
  wire [7:0] _dataOutNegReg;

  // Digital control
  GWTDigital_1_VG GWTDigital_1_VG (
      .clock_write(clock_write),
      .clock_read(pll_clk640M),
      .RN_dig(RN_dig),
      .RN_fifo(RN_fifo),
      .GWTEnable(GWTEnable),
      .dataIn(dataIn),

      .dllLate(dllLate),  ///> Output of the Phase Detector block in the DLL cell
      .Threshold_for_DLL_Lock(Threshold_for_DLL_Lock),                   ///> Threshold for consecutives 0s or 1s : range: 4 ...64
      .DLL_Lock(DLL_Lock_tmp),

      .dllConfirmCountSelect(dllConfirmCountSelect),
      .startUpEnable(startUpEnable),
      .dllForceDown(dllForceDown),

      .dataOutPosReg (dataOutPosReg),
      ._dataOutPosReg(_dataOutPosReg),
      .dataOutNegReg (dataOutNegReg),
      ._dataOutNegReg(_dataOutNegReg),

      .data_mux(),
      .start_write(),
      .start_read(),
      .sel_in_wrt(),
      .sel_read(),
      .data_mem_0(),
      .data_mem_1(),
      .data_mem_2(),
      .data_mem_3(),
      .data_pos()
  );

  // DLL late simulator

  always @(posedge pll_clk640M) begin
    if (!RN_dig) dllLate_rndm <= #1 0;
    else dllLate_rndm <= #1 !dllLate_rndm;
  end
  assign dllLate = dllLate_rndm;

  // serializer
  wire data_out;
  GWTSerializer GWTSerializer (
      .clk(pll_clk640M),
      .fast_clk(pll_clk10G24),
      .data_in_pos(dataOutPosReg),
      .data_in_neg(dataOutNegReg),
      .data_out(data_out)
  );

  assign #(1: 2: 3) driver_out = data_out;
  assign #(1: 2: 3) _driver_out = !data_out;
  assign #(1: 2: 3) DLL_Lock = DLL_Lock_tmp;

endmodule
`endcelldefine
