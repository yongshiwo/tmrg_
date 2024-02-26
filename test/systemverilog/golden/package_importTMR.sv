package my_package_pkg;
  localparam int ZERO = 0;
  localparam int ONE = 1;
  localparam int TWO = 2;
endpackage

module package_importTMR;
import my_package_pkg::ZERO;
import my_package_pkg::ONE, my_package_pkg::TWO;
import my_package_pkg::*;
wire ciaoA = ZERO;
wire ciaoB = ZERO;
wire ciaoC = ZERO;
endmodule

