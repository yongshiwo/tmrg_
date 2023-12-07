`timescale 1ns/10fs

`define SCLK_REF_D DUT.analog_unit_u.U1.sel
`define CLK_DLL_D DUT.analog_unit_u.clk_ref_dll_o

module ni_gwt_psi_tb;

  // verilog_lint: waive-start parameter-name-style
  localparam CLK_REF_HPER_P = 12.5ns;
  localparam CLK_DP_HPER_P = 1.5625ns;
  localparam TEST_WORDS_NUM_P = 100;
  // verilog_lint: waive-stop parameter-name-style

  bit clk_ref, clk_dp;
  bit rst_ref, rst_dll, rst_dp, rst_bgr;
  bit en_dp;
  bit [31:0] pdata;
  bit chk;
  // verilog_lint: waive unpacked-dimensions-range-ordering
  bit [31:0] test_data [0:TEST_WORDS_NUM_P-1];
  bit error;

  logic lock_pll_w, lock_dll_w;
  logic sdata, sdata_n;
  logic [31:0] rdata_mon;

  always #CLK_REF_HPER_P clk_ref <= !clk_ref;
  always #CLK_DP_HPER_P clk_dp <= !clk_dp;

  // Configure and Reset
  initial begin: reset_cfg_l
    integer w;
    bit filtered_pll_lock, filtered_dll_lock;
    // Data initialization
    for (w = 0; w <= TEST_WORDS_NUM_P-1; w = w + 1) begin
      test_data[w] = $urandom();
    end
    #5ns;
    // Set configuration
    rst_ref = 1'b0;
    rst_dll = 1'b0;
    rst_dp  = 1'b0;
    rst_bgr = 1'b0;
    en_dp   = 1'b1;
    #100ns;
    // Start the reset sequence
    rst_bgr = 1'b1;
    #100ns;
    rst_bgr = 1'b0;
    #100ns;
    rst_ref = 1'b1;
    // Wait for PLL lock
    filtered_pll_lock = 0;
    // 3us pulse filter
    while (!filtered_pll_lock) begin
      @(posedge lock_pll_w);
      fork
        begin
          @(negedge lock_pll_w);
          filtered_pll_lock = 0;
        end
        begin
          #3us;
          filtered_pll_lock = 1;
        end
      join_any
    end
    rst_dll = 1'b1;
    // Wait for DLL lock
    filtered_dll_lock = 0;
    // 3us pulse filter
    while (!filtered_dll_lock) begin
      @(posedge lock_dll_w);
      fork
        begin
          @(negedge lock_dll_w);
          filtered_dll_lock = 0;
        end
        begin
          #3us;
          filtered_dll_lock = 1;
        end
      join_any
    end
    rst_dp  = 1'b1;
  end

  // Send Parallel Data
  initial begin: send_pdata_l
    integer w;
    wait (rst_dp) #100ns;
    for (w = 0; w <= TEST_WORDS_NUM_P-1; w = w + 1) begin
      @(posedge clk_dp) #0.1ns pdata = test_data[w];
    end
  end

  // Serial to parallel data converter and checker
  initial begin: rx_checker_l
    integer i, j, w;
    error = 1'b0;
    wait (rst_dp & en_dp);
    i = 0;
    for (w = 0; w <= TEST_WORDS_NUM_P-1; w = w + 1) begin
      i = 0;
      while (i <= 31) begin
        @(`SCLK_REF_D) #10fs;
        rdata_mon[i] = sdata;
        chk = (rdata_mon[i] == test_data[w][i]);
        if (chk) begin
          i = i + 1;
        end
        else begin
          j = 0;
          rdata_mon = rdata_mon >> 1;
          while ((j != i) && (i > 0)) begin
            while ((j < i) && (rdata_mon[j] == test_data[w][j])) begin
              j = j + 1;
            end
            if (j != i) begin
              rdata_mon = rdata_mon >> 1;
              i = i - 1;
            end
          end
        end
      end
      if (test_data[w] == rdata_mon) begin
        $display($time, " - Received data (%3d): %8h", w, rdata_mon);
      end
      else begin
        $error("Checker: Sent test data %8h and received serial data %8h are not equal!", test_data[w], rdata_mon);
        error = 1'b1;
      end
    end
    if (~error) $display("PASSED!");
    else $fatal("FAILED! Due to wrong received data...");
    $finish;
  end

  // Watchdog
  initial begin
    #500us;
    $fatal("FAILED! Due to timeout...");
  end

ni_gwt_psi_m DUT (
  // Digital data IF
  .clk_dp_i     (clk_dp),
  .rst_dp_i     (rst_dp),
  .en_i         (en_dp),
  .pdata_i      (pdata),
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
  .sdata_o      (sdata),
  .sdata_n_o    (sdata_n),
  // Digital monitor IF
  .lock_pll_o   (lock_pll_w),
  .lock_dll_o   (lock_dll_w),
  .monitor_o    (),
  // Bandgap and LDO configuration IF
  .rst_bgr_i    (rst_bgr),
  .cfg_ldo_i    (2'b00),
  .cfg_bgr_i    (8'b0000_0000)
);

endmodule
