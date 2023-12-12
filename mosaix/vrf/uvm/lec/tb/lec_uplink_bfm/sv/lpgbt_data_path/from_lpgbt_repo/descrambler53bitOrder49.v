/* Module: descrambler51bitOrder49                                      */
/* Created: Paulo Moreira, 2015/09/17                                        */
/* Modified: Jose Fonseca, 2016/10/21                                        */
/* Institute: CERN                                                           */
/* Version: 1.0                                                              */

/* Descrambler width: 53 - bits                                              */
/* Descrambler order: 49                                                     */
/* Recursive equation used for the scrambler: Si = Di xnor Si-40 xnor Si-49  */

`timescale 1 ps / 1 ps

module descrambler53bitOrder49(
    input [52:0] scrambledData,
    input clock,
    input bypass,
    output reg [52:0] descrambledData
);

  reg  [52:0] memoryRegister;
  wire [52:0] iMemoryRegister;
  wire [52:0] iMemoryRegisterVoted = iMemoryRegister;

  wire [52:0] iDescrambledData;
  wire [52:0] iDescrambledDataVoted = iDescrambledData;

  always @(posedge clock) begin
    if(bypass) begin
      memoryRegister  <= iMemoryRegisterVoted;
      descrambledData <= scrambledData;
    end else begin
      memoryRegister  <= iMemoryRegisterVoted;
      descrambledData <= iDescrambledDataVoted;
    end
  end

// synopsys translate_off
  initial begin
    memoryRegister = $random;
    descrambledData = $random;
  end
// synopsys translate_on


  // Descrambler polynomial
  assign
    iDescrambledData[52:49] = scrambledData[52:49] ~^ scrambledData[12:9]   ~^ scrambledData[3:0],
    iDescrambledData[48:40] = scrambledData[48:40] ~^ scrambledData[8:0]    ~^ memoryRegister[50:42],
    iDescrambledData[39:0]  = scrambledData[39:0]  ~^ memoryRegister[50:11] ~^ memoryRegister[41:2],
    iMemoryRegister[50:0]   = scrambledData[50:0];
endmodule
