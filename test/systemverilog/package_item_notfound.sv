package x_pkg;
localparam int x = 0;
endpackage

module a import x_pkg::*;;
import x_pkg::b;
endmodule
