module gf_log_4_mockup(op, err, res);

	input      [3:0] op;
	output reg       err;
	output reg [3:0] res;

	always @(*) begin
		case(op)
			4'd0 :
			begin
				err  = 1;
				res  = 4'd0;
			end

			4'd1 :
			begin
				err  = 0;
				res  = 4'd0;
			end

			4'd2 :
			begin
				err  = 0;
				res  = 4'd1;
			end

			4'd3 :
			begin
				err  = 0;
				res  = 4'd4;
			end

			4'd4 :
			begin
				err  = 0;
				res  = 4'd2;
			end

			4'd5 :
			begin
				err  = 0;
				res  = 4'd8;
			end

			4'd6 :
			begin
				err  = 0;
				res  = 4'd5;
			end

			4'd7 :
			begin
				err  = 0;
				res  = 4'd10;
			end

			4'd8 :
			begin
				err  = 0;
				res  = 4'd3;
			end

			4'd9 :
			begin
				err  = 0;
				res  = 4'd14;
			end

			4'd10 :
			begin
				err  = 0;
				res  = 4'd9;
			end

			4'd11 :
			begin
				err  = 0;
				res  = 4'd7;
			end

			4'd12 :
			begin
				err  = 0;
				res  = 4'd6;
			end

			4'd13 :
			begin
				err  = 0;
				res  = 4'd13;
			end

			4'd14 :
			begin
				err  = 0;
				res  = 4'd11;
			end

			4'd15 :
			begin
				err  = 0;
				res  = 4'd12;
			end

		endcase
	end
endmodule

