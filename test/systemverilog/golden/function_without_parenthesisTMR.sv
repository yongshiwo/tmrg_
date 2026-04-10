module function_without_parenthesisTMR;
logic var1A = $urandom(10);
logic var1B = $urandom(10);
logic var1C = $urandom(10);
logic var2A = $urandom;
logic var2B = $urandom;
logic var2C = $urandom;
logic var3A = $urandom;
logic var3B = $urandom;
logic var3C = $urandom;
initial
  var1A = $urandom(10);
initial
  var1B = $urandom(10);
initial
  var1C = $urandom(10);
initial
  var2A = $urandom;
initial
  var2B = $urandom;
initial
  var2C = $urandom;
initial
  var3A = $urandom;
initial
  var3B = $urandom;
initial
  var3C = $urandom;
initial
  begin
    $display("%d", $urandom(10));
    $display("%d", $urandom);
    $display("%d", $urandom);
  end
endmodule

