module dutTMR;
wire [2:0] ciaoA;
wire [2:0] ciaoB;
wire [2:0] ciaoC;
for(genvar a = 0; a<3; a++)
begin
  assign ciaoA[a] = 1'b1;
  assign ciaoB[a] = 1'b1;
  assign ciaoC[a] = 1'b1;
end
wire pippoA;
wire pippoB;
wire pippoC;
endmodule

