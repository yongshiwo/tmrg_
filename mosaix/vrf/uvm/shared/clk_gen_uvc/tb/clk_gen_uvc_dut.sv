module dummy_counter (
    input  logic    clk,
    input  logic    rst_b,
    input  logic    enable,
    output logic    div
);

logic[2:0] value;

assign div = value[2];

always_ff @(posedge clk or negedge rst_b) begin
    if (rst_b == '0) begin
        value <= '0;
    end
    else begin
        if (enable == '1) begin
            value <= value+1;
        end
    end
end

endmodule
