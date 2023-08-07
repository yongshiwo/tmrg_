`timescale 1ns / 1ns

module pe_for_seri (
    pix_i,
    // enable_o,
    reset_o,
    enable_i,
    valid_o,
    reset_i,
    addr_o
);
  parameter ADR_WIDTH = 2;
  parameter NUM_STATES = 1 << ADR_WIDTH;
  input [NUM_STATES-1:0] pix_i;
  input reset_i;
  input enable_i;
  output [ADR_WIDTH-1:0] addr_o;
  reg [ADR_WIDTH-1:0] addr_o;
  output valid_o;
  // output reg [NUM_STATES-1:0] enable_o;
  output reg [NUM_STATES-1:0] reset_o;


  function automatic [ADR_WIDTH-1:0] pe_address;
    input st;
    integer i;
    begin
      pe_address = st;
      for (i = NUM_STATES - 1; i >= 0; i = i - 1) begin
        if (pix_i[i] == 1'b1) begin
          pe_address = i;
        end
      end
    end
  endfunction
  always @(pix_i or enable_i) begin
    addr_o = pe_address(0) & {ADR_WIDTH{enable_i}};
  end

  function automatic [NUM_STATES-1:0] func_i_en;
    input st;
    integer i;
    begin
      func_i_en = st;
      for (i = NUM_STATES - 1; i >= 0; i = i - 1) begin
        if (pix_i[i] == 1'b1) begin
          func_i_en = 0;
          func_i_en[i] = 1;
        end
      end
    end
  endfunction

  always @(pix_i or valid_o or reset_i or enable_i) begin
    reset_o = {NUM_STATES{reset_i}} & func_i_en(0);
    // enable_o = {NUM_STATES{enable_i}} & func_i_en(0);
  end


  assign valid_o = |pix_i;
endmodule  // pe_for_seri
