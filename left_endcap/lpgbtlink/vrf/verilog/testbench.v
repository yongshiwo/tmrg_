`timescale 1 ps / 1 ps

module testbench;

  // clk generation
  reg clk640M;
  initial clk640M = 0;

  wire clk40M;
  wire clk40Mser;
  wire clk80Mser;
  wire clk160Mser;
  wire clk320Mser;
  wire clk640Mser;

  localparam CLK_640 = 1_500;
  always #(CLK_640 / 2) clk640M = !clk640M;
  reg [3:0] clkdiv;
  initial clkdiv = 0;
  always @(posedge clk640M) begin
    clkdiv <= #1 clkdiv - 1;
  end

  assign clk40M     = clkdiv[3];
  assign clk40Mser  = clkdiv[3];
  assign clk80Mser  = clkdiv[2];
  assign clk160Mser = clkdiv[1];
  assign clk320Mser = clkdiv[0];
  assign clk640Mser = clk640M;

  // data inputs
  reg [31:0] upLinkData0;
  reg [31:0] upLinkData1;
  reg [31:0] upLinkData2;
  reg [31:0] upLinkData3;
  reg [31:0] upLinkData4;
  reg [31:0] upLinkData5;
  reg upLinkScramblerBypass;
  reg upLinkScramblerReset;
  reg upLinkFecBypass;
  reg upLinkInterleaverBypass;
  reg txDataRate;
  reg uplinkEnable;
  reg [3:0] upLinkTestPattern;
  reg [31:0] constantPattern;

  // data outputs
  reg [31:0] txData32b320M;

`ifdef TMR
  wire clk40MA;
  assign clk40MA = clk40M;
  wire clk40MB;
  assign clk40MB = clk40M;
  wire clk40MC;
  assign clk40MC = clk40M;
  wire [31:0] upLinkData0A;
  assign upLinkData0A = upLinkData0;
  wire [31:0] upLinkData1A;
  assign upLinkData1A = upLinkData1;
  wire [31:0] upLinkData2A;
  assign upLinkData2A = upLinkData2;
  wire [31:0] upLinkData3A;
  assign upLinkData3A = upLinkData3;
  wire [31:0] upLinkData4A;
  assign upLinkData4A = upLinkData4;
  wire [31:0] upLinkData5A;
  assign upLinkData5A = upLinkData5;
  wire [31:0] upLinkData0B;
  assign upLinkData0B = upLinkData0;
  wire [31:0] upLinkData1B;
  assign upLinkData1B = upLinkData1;
  wire [31:0] upLinkData2B;
  assign upLinkData2B = upLinkData2;
  wire [31:0] upLinkData3B;
  assign upLinkData3B = upLinkData3;
  wire [31:0] upLinkData4B;
  assign upLinkData4B = upLinkData4;
  wire [31:0] upLinkData5B;
  assign upLinkData5B = upLinkData5;
  wire [31:0] upLinkData0C;
  assign upLinkData0C = upLinkData0;
  wire [31:0] upLinkData1C;
  assign upLinkData1C = upLinkData1;
  wire [31:0] upLinkData2C;
  assign upLinkData2C = upLinkData2;
  wire [31:0] upLinkData3C;
  assign upLinkData3C = upLinkData3;
  wire [31:0] upLinkData4C;
  assign upLinkData4C = upLinkData4;
  wire [31:0] upLinkData5C;
  assign upLinkData5C = upLinkData5;
  wire upLinkScramblerBypassA;
  assign upLinkScramblerBypassA = upLinkScramblerBypass;
  wire upLinkScramblerBypassB;
  assign upLinkScramblerBypassB = upLinkScramblerBypass;
  wire upLinkScramblerBypassC;
  assign upLinkScramblerBypassC = upLinkScramblerBypass;
  wire upLinkScramblerResetA;
  assign upLinkScramblerResetA = upLinkScramblerReset;
  wire upLinkFecBypassA;
  assign upLinkFecBypassA = upLinkFecBypass;
  wire upLinkInterleaverBypassA;
  assign upLinkInterleaverBypassA = upLinkInterleaverBypass;
  wire txDataRateA;
  assign txDataRateA = txDataRate;
  wire uplinkEnableA;
  assign uplinkEnableA = uplinkEnable;
  wire [3:0] upLinkTestPatternA;
  assign upLinkTestPatternA = upLinkTestPattern;
  wire [31:0] constantPatternA;
  assign constantPatternA = constantPattern;
  wire upLinkScramblerResetB;
  assign upLinkScramblerResetB = upLinkScramblerReset;
  wire upLinkFecBypassB;
  assign upLinkFecBypassB = upLinkFecBypass;
  wire upLinkInterleaverBypassB;
  assign upLinkInterleaverBypassB = upLinkInterleaverBypass;
  wire txDataRateB;
  assign txDataRateB = txDataRate;
  wire uplinkEnableB;
  assign uplinkEnableB = uplinkEnable;
  wire [3:0] upLinkTestPatternB;
  assign upLinkTestPatternB = upLinkTestPattern;
  wire [31:0] constantPatternB;
  assign constantPatternB = constantPattern;
  wire upLinkScramblerResetC;
  assign upLinkScramblerResetC = upLinkScramblerReset;
  wire upLinkFecBypassC;
  assign upLinkFecBypassC = upLinkFecBypass;
  wire upLinkInterleaverBypassC;
  assign upLinkInterleaverBypassC = upLinkInterleaverBypass;
  wire txDataRateC;
  assign txDataRateC = txDataRate;
  wire uplinkEnableC;
  assign uplinkEnableC = uplinkEnable;
  wire [3:0] upLinkTestPatternC;
  assign upLinkTestPatternC = upLinkTestPattern;
  wire [31:0] constantPatternC;
  assign constantPatternC = constantPattern;

  lpgbtlink_txTMR DUT (
      .clk_40M_iA(clk40MA),
      .clk_40M_iB(clk40MB),
      .clk_40M_iC(clk40MC),
      .clk_40M_ser_i(clk40Mser),
      .clk_80M_ser_i(clk80Mser),
      .clk_160M_ser_i(clk160Mser),
      .clk_320M_ser_i(clk320Mser),
      .uplink_data_0_iA(upLinkData0A),
      .uplink_data_0_iB(upLinkData0B),
      .uplink_data_0_iC(upLinkData0C),
      .uplink_data_1_iA(upLinkData1A),
      .uplink_data_1_iB(upLinkData1B),
      .uplink_data_1_iC(upLinkData1C),
      .uplink_data_2_iA(upLinkData2A),
      .uplink_data_2_iB(upLinkData2B),
      .uplink_data_2_iC(upLinkData2C),
      .uplink_data_3_iA(upLinkData3A),
      .uplink_data_3_iB(upLinkData3B),
      .uplink_data_3_iC(upLinkData3C),
      .uplink_data_4_iA(upLinkData4A),
      .uplink_data_4_iB(upLinkData4B),
      .uplink_data_4_iC(upLinkData4C),
      .uplink_data_5_iA(upLinkData5A),
      .uplink_data_5_iB(upLinkData5B),
      .uplink_data_5_iC(upLinkData5C),
      .uplink_scrambler_bypass_iA(upLinkScramblerBypassA),
      .uplink_scrambler_bypass_iB(upLinkScramblerBypassB),
      .uplink_scrambler_bypass_iC(upLinkScramblerBypassC),
      .uplink_scrambler_reset_iA(upLinkScramblerResetA),
      .uplink_scrambler_reset_iB(upLinkScramblerResetB),
      .uplink_scrambler_reset_iC(upLinkScramblerResetC),
      .uplink_fec_bypass_iA(upLinkFecBypassA),
      .uplink_fec_bypass_iB(upLinkFecBypassB),
      .uplink_fec_bypass_iC(upLinkFecBypassC),
      .uplink_interleaver_bypass_iA(upLinkInterleaverBypassA),
      .uplink_interleaver_bypass_iB(upLinkInterleaverBypassB),
      .uplink_interleaver_bypass_iC(upLinkInterleaverBypassC),
      .uplink_tx_data_rate_iA(txDataRateA),
      .uplink_tx_data_rate_iB(txDataRateB),
      .uplink_tx_data_rate_iC(txDataRateC),
      .uplink_test_pattern_iA(upLinkTestPatternA),
      .uplink_test_pattern_iB(upLinkTestPatternB),
      .uplink_test_pattern_iC(upLinkTestPatternC),
      .uplink_constant_test_pattern_iA(constantPatternA),
      .uplink_constant_test_pattern_iB(constantPatternB),
      .uplink_constant_test_pattern_iC(constantPatternC),
      .uplink_enable_iA(uplinkEnableA),
      .uplink_enable_iB(uplinkEnableB),
      .uplink_enable_iC(uplinkEnableC),
      .uplink_tx_data_32b320M_o(txData32b320M)
  );
`else
  lpgbtlink_tx DUT (
      .clk_40M_i                     (clk40M),
      .clk_40M_ser_i                 (clk40Mser),
      .clk_80M_ser_i                 (clk80Mser),
      .clk_160M_ser_i                (clk160Mser),
      .clk_320M_ser_i                (clk320Mser),
      .uplink_data_0_i               (upLinkData0),
      .uplink_data_1_i               (upLinkData1),
      .uplink_data_2_i               (upLinkData2),
      .uplink_data_3_i               (upLinkData3),
      .uplink_data_4_i               (upLinkData4),
      .uplink_data_5_i               (upLinkData5),
      .uplink_scrambler_bypass_i     (upLinkScramblerBypass),
      .uplink_scrambler_reset_i      (upLinkScramblerReset),
      .uplink_fec_bypass_i           (upLinkFecBypass),
      .uplink_interleaver_bypass_i   (upLinkInterleaverBypass),
      .uplink_tx_data_rate_i         (txDataRate),
      .uplink_test_pattern_i         (upLinkTestPattern),
      .uplink_constant_test_pattern_i(constantPattern),
      .uplink_enable_i               (uplinkEnable),
      .uplink_tx_data_32b320M_o      (txData32b320M)
  );
`endif

  // - - - - - - - - - - - - Stimuli section - - - - - - - - - - - - -
  initial begin
    upLinkData0 = 0;
    upLinkData1 = 0;
    upLinkData2 = 0;
    upLinkData3 = 0;
    upLinkData4 = 0;
    upLinkData5 = 0;
    upLinkScramblerBypass = 0;
    upLinkScramblerReset = 0;
    upLinkFecBypass = 0;
    upLinkInterleaverBypass = 0;
    txDataRate = 0;
    upLinkTestPattern = 0;
    constantPattern = 0;
    uplinkEnable = 0;

    @(negedge clk40M);
    upLinkScramblerReset = 1;
    uplinkEnable = 1;

    repeat (32) @(negedge clk40M);
    upLinkScramblerReset = 0;

    for (integer i = 0; i < 2; i = i + 1) begin
      txDataRate = i;
      upLinkScramblerReset = 1;
      repeat (32) @(negedge clk40M);
      upLinkScramblerReset = 0;
      repeat (32) @(negedge clk40M);

      $display("[%t ps] Start of txDataRate '%d'", $realtime, txDataRate);
      repeat (1000) begin
        @(negedge clk40M);
        upLinkData0 = $urandom;
        upLinkData1 = $urandom;
        upLinkData2 = $urandom;
        upLinkData3 = $urandom;
        upLinkData4 = $urandom;
        upLinkData5 = $urandom;
      end
      $display("[%t ps] endof of txDataRate '%d'", $realtime, txDataRate);
    end

    repeat (10) @(negedge clk40M);
    $finish();
  end

  // - - - - - - - - - - - - Timing annotation section - - - - - - - - - - - - -
`ifdef NETLIST
  initial
`ifdef TMR
  $sdf_annotate("lpgbtlink_txTMR.sdf", DUT,, "sdf.log");
`else
  $sdf_annotate("lpgbtlink_tx.sdf", DUT,, "sdf.log");
`endif
`endif

  // - - - - - - - - - - - - - - - VCD section - - - - - - - - - - - - - - - - -
`ifdef VCD
  initial begin
    $dumpfile("dut.vcd");
    $dumpvars(0, DUT);
  end
`endif
endmodule

`ifdef TMR
module tb_voter (
    inA,
    inB,
    inC,
    out,
    tmrErr
);
  parameter WIDTH = 1;
  input [(WIDTH-1):0] inA, inB, inC;
  output [(WIDTH-1):0] out;
  output tmrErr;
  reg tmrErr;
  assign out = (inA & inB) | (inA & inC) | (inB & inC);
  always @(inA or inB or inC) begin
    if (inA != inB || inA != inC || inB != inC) tmrErr = 1;
    else tmrErr = 0;
  end
endmodule
`endif
