package p;
`ifdef SIM
	typedef real signal_t;
	`define ITS_A_REAL
`else
	typedef logic signal_t;
`endif
endpackage

module tb (
	input wire p::signal_t c
);
endmodule
