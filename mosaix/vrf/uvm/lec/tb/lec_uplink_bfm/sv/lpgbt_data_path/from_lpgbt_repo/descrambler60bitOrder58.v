/* Module: descrambler58bitOrder58                                      */
/* Created:  Paulo Moreira, 2015/09/17                                       */
/* Modified: Jose Fonseca, 2016/10/22                                        */
/* Institute: CERN                                                           */
/* Version: 1.0                                                              */

/* Descrambler width: 60 - bits                                              */
/* Descrambler order: 60                                                     */
/* Recursive equation used for the scrambler: Si = Di xnor Si-39 xnor Si-58  */

`timescale 1 ps / 1 ps

module descrambler60bitOrder58(
    input [59:0] scrambledData,
    input clock,
    input bypass,
    output reg [59:0] descrambledData
);

  reg  [59:0] memoryRegister;
  wire [59:0] iMemoryRegister;
  wire [59:0] iMemoryRegisterVoted = iMemoryRegister;

  wire [59:0] iDescrambledData;
  wire [59:0] iDescrambledDataVoted = iDescrambledData;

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
    iDescrambledData[59:58] = scrambledData[59:58] ~^ scrambledData[20:19]  ~^ scrambledData[1:0],
    iDescrambledData[57:39] = scrambledData[57:39] ~^ scrambledData[18:0]   ~^ memoryRegister[57:39],
    iDescrambledData[38:0]  = scrambledData[38:0]  ~^ memoryRegister[57:19] ~^ memoryRegister[38:0],
    iMemoryRegister[59:0]   = scrambledData[59:0];

endmodule
