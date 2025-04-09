module test(input clock_i,
            input reset_i,
            output stream_output_o);
  // pragma coverage toggle = off
  logic shifter2sel_r;
  // pragma coverage toggle = on
  logic [1:0] shifter;

  // pragma coverage block = off
  always @(negedge clock_i or posedge reset_i)
    if (reset_i) shifter2sel_r <= 1'b1;
    else shifter2sel_r <= ~shifter2sel_r;
  // pragma coverage block = on

  assign stream_output_o = (clock_i) ? shifter[0] : shifter[1];
endmodule
