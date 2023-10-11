`timescale 1ns/10fs

module ni_gwt_psi_tb;

  localparam CLK_REF_HPER_P = 12.5;
  localparam CLK_DP_HPER_P = 1.5625;
  
  bit clk_ref, clk_dp;
  bit rst_ref, rst_dll, rst_dp;
  bit en_dp;
  bit [31:0] pdata_i;
  
  logic lock_pll_w, lock_dll_w;

  always #CLK_REF_HPER_P clk_ref <= !clk_ref;
  always #CLK_DP_HPER_P clk_dp <= !clk_dp;
  
  // Reset
  initial begin
    #5;
    rst_ref = 1'b0;
    rst_dll = 1'b0;
    rst_dp  = 1'b0;
    en_dp   = 1'b0;
    #100;
    rst_ref = 1'b1;
    // Wait for PLL lock
    while (!lock_pll_w) begin
      wait (lock_pll_w);
      repeat (5) @(posedge clk_ref);
    end
    #100;
    rst_dll = 1'b1;
/*  ERROR: DLL model does not lock!
    // Wait for DLL lock
    while (!lock_dll_w) begin
      wait (lock_dll_w);
      repeat (5) @(posedge clk_dp); // TODO: Refer to clk_ref_dll posedge
    end
*/
    #100;
    rst_dp  = 1'b1;
  end
  
  // Data
  initial begin
    wait (rst_dp) #10000 en_dp = 1'b1;
    @(posedge clk_dp) #0.1 pdata_i = 32'hDEAD_BEEF;
//    @(posedge clk_dp) #1 en_dp = 1'b0;
    #1000 $finish;
  end

ni_gwt_psi_m DUT (
  // Digital data IF
  .clk_dp_i     (clk_dp),
  .rst_dp_i     (rst_dp),
  .en_dp_i      (en_dp),
  .pdata_i      (pdata_i),
  // Digital configuration IF
  .cfg_su_dll_i (2'b00),
  .en_su_dll_i  (1'b0),
  // PLL IF
  .clk_ref_i    (clk_ref),
  .rst_ref_i    (rst_ref),
  .cfg_pll_i    (19'd0),
  // DLL IF
  .rst_dll_i    (rst_dll),
  .cfg_dll_i    (3'b000),
  // Serial data IF
  .sdata_o      (),
  .sdata_n_o    (),
  // Digital monitor IF
  .lock_pll_o   (lock_pll_w),
  .lock_dll_o   (lock_dll_w)
);

endmodule
