`define BITS  1
`define BITS2 2

module test;
  function automatic logic [`BITS-1:0] extend_bxid(logic [`BITS2-1:0] coarse, logic [`BITS-1:0] current_bxid);

    logic [`BITS-`BITS2-1:0] tmp;
    logic [`BITS-`BITS2-1:0] tmp_m1;

    tmp = current_bxid[`BITS-1:`BITS2];
    tmp_m1 = tmp - 1;

    if ({tmp, coarse} > current_bxid) return {tmp_m1, coarse};
    else return {tmp, coarse};
  endfunction

  logic [`BITS2-1:0] a;
  logic [`BITS-1 :0] b, c;
  always_comb
    c = extend_bxid(a,b);
endmodule
