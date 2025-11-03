module test_unpacked_array_init;
  localparam int N = 4;
  logic b [N];

  always_comb begin
    b = '{default:1'b1};
  end

  always_comb begin
    b = '{N{1'b1}};
  end
endmodule

