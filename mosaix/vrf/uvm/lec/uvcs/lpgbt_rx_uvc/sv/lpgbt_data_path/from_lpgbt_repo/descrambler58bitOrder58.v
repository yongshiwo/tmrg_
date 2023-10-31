/* Module: descrambler58bitOrder58                                      */
/* Created: Paulo Moreira, 2015/09/17                                        */
/* Institute: CERN                                                           */
/* Version: 1.0                                                              */

/* Descrambler width: 58 - bits                                              */
/* Descrambler order: 58                                                     */
/* Recursive equation used for the scrambler: Si = Di xnor Si-39 xnor Si-58  */

`timescale 1 ps / 1 ps

module descrambler58bitOrder58(
    input [57:0] scrambledData,
    input clock,
    input bypass,
    output reg [57:0] descrambledData
);

  reg  [57:0] memoryRegister;
  wire [57:0] iMemoryRegister;
  wire [57:0] iMemoryRegisterVoted = iMemoryRegister;

  wire [57:0] iDescrambledData;
  wire [57:0] iDescrambledDataVoted = iDescrambledData;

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
    iDescrambledData[57:39] = (bypass)? scrambledData[57:39] : scrambledData[57:39] ~^ scrambledData[18:0]   ~^ memoryRegister[57:39],
    iDescrambledData[38:0]  = (bypass)? scrambledData[38:0]  : scrambledData[38:0]  ~^ memoryRegister[57:19] ~^ memoryRegister[38:0],
    iMemoryRegister[57:0]   = (bypass)? 58'h000000000000000  : scrambledData[57:0];

endmodule
