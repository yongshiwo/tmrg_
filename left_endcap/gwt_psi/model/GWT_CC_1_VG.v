//Verilog HDL for "GWT_CC_1_VG", "GWT_CC_1_VG" "functional"

/*
  GWT_CC_1_VG macrocell
  Cell used in timepix4
  to be replaced by GWT_PSI block
*/

module GWT_CC_1_VG (
    rst_vcntr_vdd_DLL,
    adj_cp_PLL,
    GWT_en,
    RN_dig,
    cap_large_PLL,
    RN_ana_core,
    Threshold_for_DLL_Lock,
    cap_small_PLL,
    res_PLL,
    en_pll,
    RN_fifo,
    clk_ref_40MHz,
    dataIn,
    CP_cur,
    clock_write,
    start_up_en,
    dllConfirmCountSelect,
    adj_vco_PLL,
    icp_PLL,
    rst_vcntr_vdd_PLL,
    _driver_out,
    driver_out,
    instant_lock_PLL,
    clk_320MHz_PLL,
    clk_640MHz_PLL,
    DLL_Lock
);

  output DLL_Lock;
  input [3:0] res_PLL;
  input [2:0] CP_cur;
  output clock_read;
  output clk_320MHz_PLL;
  output _driver_out;
  input rst_vcntr_vdd_DLL;
  input [3:0] cap_small_PLL;
  input clock_write;
  input start_up_en;
  output clk_640MHz_PLL;
  output instant_lock_PLL;
  input RN_dig;
  input en_pll;
  input [2:0] icp_PLL;
  input [3:0] adj_cp_PLL;
  input [3:0] adj_vco_PLL;
  input rst_vcntr_vdd_PLL;
  input GWT_en;
  input [3:0] cap_large_PLL;
  input [1:0] dllConfirmCountSelect;
  input clk_ref_40MHz;
  input RN_fifo;
  input [31:0] dataIn;
  input [5:0] Threshold_for_DLL_Lock;
  output driver_out;
  input RN_ana_core;

  wire       dllLate;  ///> Output of the Phase Detector block in the DLL cell
  wire       startUpEnable;
  wire       dllForceDown;

  wire [7:0] dataOutPosReg;
  wire [7:0] _dataOutPosReg;
  wire [7:0] dataOutNegReg;
  wire [7:0] _dataOutNegReg;

  // PLL analog macro cell
  wire [4:0] pll_clks_out;
  poorsman_pll #(
      .UPSCALE_FACTOR(2 ** 4),
      .BASE_PERIOD_NS(25)
  ) gwt_pll (
      .clk_i (clk_ref_40MHz),
      .clks_o(pll_clks_out)
  );
  assign clk_640M = pll_clks_out[0];
  assign clk_640MHz_PLL = pll_clks_out[0];
  assign clk_320MHz_PLL = pll_clks_out[1];

  // Digital cell
  GWTDigital_1_VG gwt_digital (
      .clock_write(clock_write),
      .clock_read(clock_read),
      .RN_dig(RN_dig),
      .RN_fifo(RN_fifo),
      .GWTEnable(GWT_en),
      .dataIn(dataIn),

      .dllLate(dllLate),  ///> Output of the Phase Detector block in the DLL cell
      .Threshold_for_DLL_Lock(Threshold_for_DLL_Lock),    ///> Threshold for consecutives 0s or 1s : range: 4 ...64
      .DLL_Lock(DLL_Lock),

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

  // Serializer analog macro cell
  wire data_out_;
  GWTSerializer gwt_serializer (
      .clk(clk_640M),
      .reset(RN_ana_core),
      .data_in_pos(dataOutPosReg),
      .data_in_neg(dataOutNegReg),
      .data_out(data_out_)
  );

  assign _driver_out = !data_out_;
  assign driver_out  = data_out_;

endmodule
