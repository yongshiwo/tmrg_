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
**  2023/08/29 Piotr Dorosz    : hand-written directives for .lib creation     *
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
  // LDO block
  // <blank>

  // PLL analog macro cell
  wire pll_clk40M;
  wire pll_clk80M;
  wire pll_clk160M;
  wire pll_clk320M;
  wire pll_clk640M;
  wire pll_clk1G28M;
  wire pll_clk2G56M;
  wire pll_clk5G12;
  wire pll_clk10G24;
  poorsman_pll gwt_pll (
      .clk_i(clk_ref_40MHz),
      .skip_cycle(1'b0),
      .clk40M_o(pll_clk40M),
      .clk80M_o(pll_clk80M),
      .clk160M_o(pll_clk160M),
      .clk320M_o(pll_clk320M),
      .clk640M_o(pll_clk640M),
      .clk1G28M_o(pll_clk1G28M),
      .clk2G56M_o(pll_clk2G56M),
      .clk5G12_o(pll_clk5G12),
      .clk10G24_o(pll_clk10G24)
  );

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
  reg dllLate_rndm;
  always @(posedge pll_clk640M) begin
    dllLate_rndm <= $urandom;
  end
  assign dllLate = dllLate_rndm;

  // serializer
  //GWT_CC_1_VG GWT_CC_1_VG();
  wire data_out;
  GWTSerializer GWTSerializer (
      .clk(pll_clk640M),
      .reset(RN_analog),
      .data_in_pos(dataOutPosReg),
      .data_in_neg(dataOutNegReg),
      .data_out(data_out)
  );


  assign #(1: 2: 3) driver_out = data_out;
  assign #(1: 2: 3) _driver_out = !data_out;
  assign #(1: 2: 3) DLL_Lock = DLL_Lock_tmp;

endmodule
`endcelldefine
