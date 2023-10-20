module gf_inv_4_mockup(op, res);

                input      [3:0] op;
                output reg [3:0] res;

                always @(*) begin
                                case(op)
                                                4'd0 :
                                                                res  = 4'd0;
                                                4'd1 :
                                                                res  = 4'd1;
                                                4'd2 :
                                                                res  = 4'd9;
                                                4'd3 :
                                                                res  = 4'd14;
                                                4'd4 :
                                                                res  = 4'd13;
                                                4'd5 :
                                                                res  = 4'd11;
                                                4'd6 :
                                                                res  = 4'd7;
                                                4'd7 :
                                                                res  = 4'd6;
                                                4'd8 :
                                                                res  = 4'd15;
                                                4'd9 :
                                                                res  = 4'd2;
                                                4'd10 :
                                                                res  = 4'd12;
                                                4'd11 :
                                                                res  = 4'd5;
                                                4'd12 :
                                                                res  = 4'd10;
                                                4'd13 :
                                                                res  = 4'd4;
                                                4'd14 :
                                                                res  = 4'd3;
                                                4'd15 :
                                                                res  = 4'd8;
                                endcase
                end
endmodule


