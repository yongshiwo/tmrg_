module generate07 #(
    parameter N  = 4
) (
    input clk,
    input data_i,
    output data_o
);
  // tmrg default triplicate
  // tmrg do_not_triplicate j N
  genvar j;
  generate
    for (j = 0; j < N; j = j + 1) begin : gen_comb_stage
      wire comb_in;
      wire comb_out;

      if (j == 0) begin
          assign comb_in = data_i;
      end else  begin
          assign comb_in = gen_comb_stage[j-1].comb_out;
      end

      if (i == N-1) begin 
        assign data_o = comb_out;
      end

    end
  endgenerate
endmodule
