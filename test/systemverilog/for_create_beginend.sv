module dut;

wire [2:0] ciao;
for(genvar a=0; a<3; a++)
	assign ciao[a] = 1'b1;
wire pippo;

endmodule
