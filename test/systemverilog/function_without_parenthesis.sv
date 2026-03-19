module function_without_parenthesis;

    logic var1 = $urandom();
    logic var2 = $urandom;
    initial var1 = $urandom();
    initial var2 = $urandom;

    initial begin
        $display("%d", $urandom());
        $display("%d", $urandom);
    end

endmodule // function_without_parenthesis
