module tb;

test_t a;

logic b;
logic c;
initial begin
	a.ciao = b;
	c = a.bello;
end

endmodule
