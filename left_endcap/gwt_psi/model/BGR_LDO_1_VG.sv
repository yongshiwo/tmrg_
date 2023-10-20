//Verilog HDL for "ITS3", "PLL_5_VG" "functional"
`timescale 1ps/10fs

module BGR_LDO_1_VG ( 
  input  clk_ref_in,
  input  rst_bgr_i,
  output clk_ref_out
);

reg q_pos_edge;
reg q_neg_edge;

initial begin
  #1;
  forever @ (posedge rst_bgr_i) begin
    q_pos_edge <= 1'b1;
  end 
end	  

always @ (negedge rst_bgr_i)
          begin
            q_neg_edge <= q_pos_edge   ;                                                                                                                        
          end 
assign clk_ref_out = q_neg_edge ? clk_ref_in : 1'bX;
	  	   
		  
endmodule : BGR_LDO_1_VG  








