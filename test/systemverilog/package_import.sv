package my_package_pkg;
	localparam int ZERO = 0;
	localparam int ONE = 1, TWO = 2;
endpackage

module package_import;
  import my_package_pkg::ZERO;
  import my_package_pkg::ONE, my_package_pkg::TWO;
  import my_package_pkg::*;

  wire ciao = ZERO;
endmodule
