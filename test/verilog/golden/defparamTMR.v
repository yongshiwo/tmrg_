module dut;

parameter CIAO = 1;

initial $display("CIAO: %d", CIAO);

endmodule

module tb;

defparam dut.CIAO = 99;

dut dut ();

endmodule
