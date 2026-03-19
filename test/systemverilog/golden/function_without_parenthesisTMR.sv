module function_without_parenthesisTMR;
logic var1A = $urandom;
logic var1B = $urandom;
logic var1C = $urandom;
logic var2A = $urandom;
logic var2B = $urandom;
logic var2C = $urandom;
initial
  var1A = $urandom;
initial
  var1B = $urandom;
initial
  var1C = $urandom;
initial
  var2A = $urandom;
initial
  var2B = $urandom;
initial
  var2C = $urandom;
initial
  begin
    $display("%d", $urandom);
    $display("%d", $urandom);
  end
endmodule

