module testTMR;
  logic [31:0] outputsA;
  logic [31:0] outputsB;
  logic [31:0] outputsC;
  logic [2:0] selected_inputsA;
  logic [2:0] selected_inputsB;
  logic [2:0] selected_inputsC;

  generate
    for(genvar i = 0; i<=4; i++)
      assign outputsA[i] = i * 4;

  endgenerate

  always_comb
    for(int iA = 0; iA<3; iA++)
      selected_inputsA[iA] = 1'b1;

  always_comb
    for(int iB = 0; iB<3; iB++)
      selected_inputsB[iB] = 1'b1;

  always_comb
    for(int iC = 0; iC<3; iC++)
      selected_inputsC[iC] = 1'b1;
endmodule
