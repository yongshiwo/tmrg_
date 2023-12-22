/* Module: descrambler51bitOrder49                                      */
/* Created: Paulo Moreira, 2015/09/17                                        */
/* Institute: CERN                                                           */
/* Version: 1.0                                                              */

/* Descrambler width: 51 - bits                                              */
/* Descrambler order: 49                                                     */
/* Recursive equation used for the scrambler: Si = Di xnor Si-40 xnor Si-49  */

`timescale 1 ps / 1 ps

module descrambler51bitOrder49(
    input [50:0] scrambledData,
    input clock,
    input bypass,
    output reg [50:0] descrambledData
);

  reg  [50:0] memoryRegister;
  wire [50:0] iMemoryRegister;
  wire [50:0] iMemoryRegisterVoted = iMemoryRegister;

  wire [50:0] iDescrambledData;
  wire [50:0] iDescrambledDataVoted = iDescrambledData;

  always @(posedge clock) begin
    memoryRegister  <= iMemoryRegisterVoted;
    descrambledData <= iDescrambledDataVoted;
  end

// synopsys translate_off
  initial begin
    memoryRegister = $random;
    descrambledData = $random;
  end
// synopsys translate_on


  // Descrambler polynomial and bypass mux
  assign
    iDescrambledData[50:49] = (bypass)? scrambledData[50:49] : scrambledData[50:49] ~^ scrambledData[10:9]   ~^ scrambledData[1:0],
    iDescrambledData[48:40] = (bypass)? scrambledData[48:40] : scrambledData[48:40] ~^ scrambledData[8:0]    ~^ memoryRegister[50:42],
    iDescrambledData[39:0]  = (bypass)? scrambledData[39:0]  : scrambledData[39:0]  ~^ memoryRegister[50:11] ~^ memoryRegister[41:2],
    iMemoryRegister[50:0]   = (bypass)? 51'h0000000000000 : scrambledData[50:0];
endmodule
