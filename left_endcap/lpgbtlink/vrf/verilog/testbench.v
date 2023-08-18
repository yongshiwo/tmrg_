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
  reg [15:0] upLinkData0;
  reg [15:0] upLinkData1;
  reg [15:0] upLinkData2;
  reg [15:0] upLinkData3;
  reg [15:0] upLinkData4;
  reg [15:0] upLinkData5;
  reg upLinkScramblerBypass;
  reg upLinkScramblerReset;
  reg upLinkFecBypass;
  reg upLinkInterleaverBypass;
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
  wire [15:0] upLinkData0A;
  assign upLinkData0A = upLinkData0;
  wire [15:0] upLinkData1A;
  assign upLinkData1A = upLinkData1;
  wire [15:0] upLinkData2A;
  assign upLinkData2A = upLinkData2;
  wire [15:0] upLinkData3A;
  assign upLinkData3A = upLinkData3;
  wire [15:0] upLinkData4A;
  assign upLinkData4A = upLinkData4;
  wire [15:0] upLinkData5A;
  assign upLinkData5A = upLinkData5;
  wire [15:0] upLinkData0B;
  assign upLinkData0B = upLinkData0;
  wire [15:0] upLinkData1B;
  assign upLinkData1B = upLinkData1;
  wire [15:0] upLinkData2B;
  assign upLinkData2B = upLinkData2;
  wire [15:0] upLinkData3B;
  assign upLinkData3B = upLinkData3;
  wire [15:0] upLinkData4B;
  assign upLinkData4B = upLinkData4;
  wire [15:0] upLinkData5B;
  assign upLinkData5B = upLinkData5;
  wire [15:0] upLinkData0C;
  assign upLinkData0C = upLinkData0;
  wire [15:0] upLinkData1C;
  assign upLinkData1C = upLinkData1;
  wire [15:0] upLinkData2C;
  assign upLinkData2C = upLinkData2;
  wire [15:0] upLinkData3C;
  assign upLinkData3C = upLinkData3;
  wire [15:0] upLinkData4C;
  assign upLinkData4C = upLinkData4;
  wire [15:0] upLinkData5C;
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
      .uplink_test_pattern_iA(upLinkTestPatternA),
      .uplink_test_pattern_iB(upLinkTestPatternB),
      .uplink_test_pattern_iC(upLinkTestPatternC),
      .uplink_constant_test_pattern_iA(constantPatternA),
      .uplink_constant_test_pattern_iB(constantPatternB),
      .uplink_constant_test_pattern_iC(constantPatternC),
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
      .uplink_test_pattern_i         (upLinkTestPattern),
      .uplink_constant_test_pattern_i(constantPattern),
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
    upLinkTestPattern = 0;
    constantPattern = 0;

    @(negedge clk40M);
    upLinkScramblerReset = 1;

    repeat (32) @(negedge clk40M);
    upLinkScramblerReset = 0;

    for (integer i = 0; i < 1; i = i + 1) begin
      upLinkScramblerReset = 1;
      repeat (32) @(negedge clk40M);
      upLinkScramblerReset = 0;
      repeat (32) @(negedge clk40M);

      $display("[%t ps] Start of stimuli at 5GFEC12", $realtime);
      repeat (1000) begin
        @(negedge clk40M);
        upLinkData0 = $urandom;
        upLinkData1 = $urandom;
        upLinkData2 = $urandom;
        upLinkData3 = $urandom;
        upLinkData4 = $urandom;
        upLinkData5 = $urandom;
      end
      $display("[%t ps] endof of stimuli at 5GFEC12", $realtime);
    end

    repeat (10) @(negedge clk40M);
    $finish();
  end


  // - - - - - - - - - - - - poorsman receiver
  wire rx_locked_o;
  wire [15:0] uplink_data_0_o;
  wire [15:0] uplink_data_1_o;
  wire [15:0] uplink_data_2_o;
  wire [15:0] uplink_data_3_o;
  wire [15:0] uplink_data_4_o;
  wire [15:0] uplink_data_5_o;

  tb_lpgbtlink_rx tb_lpgbtlink_rx (
      .clk320M_i(clk320Mser),
      .rx_data_32b320M_i(txData32b320M),
      .rx_locked_o(rx_locked_o),
      .uplink_data_0_o(uplink_data_0_o),
      .uplink_data_1_o(uplink_data_1_o),
      .uplink_data_2_o(uplink_data_2_o),
      .uplink_data_3_o(uplink_data_3_o),
      .uplink_data_4_o(uplink_data_4_o),
      .uplink_data_5_o(uplink_data_5_o)
  );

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

module tb_lpgbtlink_rx (
    input wire clk320M_i,
    input wire [31:0] rx_data_32b320M_i,

    output wire rx_locked_o,
    output wire [15:0] uplink_data_0_o,
    output wire [15:0] uplink_data_1_o,
    output wire [15:0] uplink_data_2_o,
    output wire [15:0] uplink_data_3_o,
    output wire [15:0] uplink_data_4_o,
    output wire [15:0] uplink_data_5_o
);

  // clk generation from frame alignment
  wire clk320M;
  wire clk40M;
  reg  skip_cycle;
  tb_lpgbtlink_rx_clkdiv tb_lpgbtlink_rx_clkdiv (
      .clk320M_i(clk320M_i),
      .skip_cycle_i(skip_cycle),
      .clk320M_o(clk320M),
      .clk40M_o(clk40M)
  );

  // input sampling
  reg [31:0] rx_data_32b320M;
  always @(posedge clk320M) rx_data_32b320M <= #1 rx_data_32b320M_i;
  reg [255:0] rx_data_255b40M;
  always @(posedge clk40M) rx_data_255b40M <= #1{rx_data_255b40M, rx_data_32b320M};

  // frame alignment
  initial begin
    skip_cycle = 0;
    forever begin
      repeat (256) @(posedge clk320M_i);
      @(posedge clk320M_i);
      skip_cycle = 1;
      @(posedge clk320M_i);
      skip_cycle = 0;
    end
  end


endmodule

module tb_lpgbtlink_rx_clkdiv (
    input  wire clk320M_i,
    input  wire skip_cycle_i,
    output wire clk320M_o,
    output wire clk40M_o
);

  reg [2:0] clkdiv;
  initial clkdiv = $urandom;
  always @(posedge clk320M_i) begin
    clkdiv <= #1 skip_cycle_i ? clkdiv : clkdiv - 1;
  end

  assign clk320M_o = clk320M_i;
  assign clk40M_o  = clkdiv[2];

endmodule
