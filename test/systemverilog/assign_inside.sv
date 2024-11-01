module assign_inside;

// tmrg default triplicate
// tmrg do_not_triplicate c

wire [1:0] a;
wire b, c, d;

assign b = a[1] | (a inside {0, 1});
assign d = a[1] | (a inside {b, c});

wire e,f,g,h,j,k,l;
logic [1:0] i [3];
assign i = '{2'b00, 2'b01, 2'b11};

assign e = a inside {[b:c], [0:1], 3'd1};
assign f = b inside {1};
assign g = 3'bz11 inside {3'b1?1, 3'b011};
assign h = a inside {i};
assign j = a inside {[0:1],i};
assign k = a inside {1,0};
assign l = a inside {[1:0]};

endmodule
