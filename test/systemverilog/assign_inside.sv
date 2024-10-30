module assign_inside;

// tmrg default triplicate
// tmrg do_not_triplicate c

wire [1:0] a;
wire b, c, d;

assign b = a[1] | (a inside {0, 1});

assign d = a[1] | (a inside {b, c});

endmodule
