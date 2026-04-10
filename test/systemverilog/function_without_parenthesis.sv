module function_without_parenthesis;

    logic var1 = $urandom(10);
    logic var2 = $urandom();
    logic var3 = $urandom;

    initial var1 = $urandom(10);
    initial var2 = $urandom();
    initial var3 = $urandom;

    initial begin
        $display("%d", $urandom(10));
        $display("%d", $urandom());
        $display("%d", $urandom);
    end

endmodule // function_without_parenthesis
