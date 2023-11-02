// GWT-PSI serializer wrapper
// Creates a wrapper over NIKHEF's GWT_PSI block

`timescale 1ps / 1ps

module gwt_psi_wrapper (
    input  wire        clk_gwt_psi_ref_40M_i,       // 40M reference for GWT serializer
    input  wire        clk_fifo_wr_320M_i,          // fifo write clk at 320M
    input  wire [31:0] data_32b_320M_i,             // fifo data to be written
    input  wire        reset_digital_i,
    input  wire        reset_fifo_i,
    input  wire        reset_analog_core_i,
    input  wire        gwt_psi_enable,
    input  wire [ 5:0] dll_lock_threshold_i,
    input  wire [ 1:0] dll_confirm_count_select_i,
    output wire        dll_lock_o,
    input  wire        startup_enable_i,
    output wire        data_out_o,
    output wire        data_out_bar_o
);

  /*
  gwt_psi gwt_psi (
      .clock_write(clk_fifo_wr_320M_i),
      .clk_ref_40MHz(clk_gwt_psi_ref_40M_i),
      .RN_dig(reset_digital_i),
      .RN_fifo(reset_fifo_i),
      .RN_analog(reset_analog_core_i),
      .GWTEnable(gwt_psi_enable),
      .dataIn(data_32b_320M_i),
      .Threshold_for_DLL_Lock(dll_lock_threshold_i),
      .DLL_Lock(dll_lock_o),
      .dllConfirmCountSelect(dll_confirm_count_select_i),
      .startUpEnable(startup_enable_i),
      .driver_out(data_out_o),
      ._driver_out(data_out_bar_o)
  );
  */

  ni_gwt_psi_m gwt_psi (
      // Digital data IF
      .clk_dp_i    (clk_dp),
      .rst_dp_i    (rst_dp),
      .en_i        (en_dp),
      .pdata_i     (pdata),
      // Digital configuration IF
      .cfg_su_dll_i(2'b00),
      .en_su_dll_i (1'b0),
      // PLL IF
      .clk_ref_i   (clk_ref),
      .rst_ref_i   (rst_ref),
      .cfg_pll_i   (19'd0),
      // DLL IF
      .rst_dll_i   (rst_dll),
      .cfg_dll_i   (3'b000),
      // Serial data IF
      .sdata_o     (sdata),
      .sdata_n_o   (sdata_n),
      // Digital monitor IF
      .lock_pll_o  (lock_pll_w),
      .lock_dll_o  (lock_dll_w),
      .monitor_o   (),
      // Bandgap and LDO configuration IF
      .rst_bgr_i   (rst_bgr),
      .cfg_ldo_i   (2'b00),
      .cfg_bgr_i   (8'b0000_0000)
  );

endmodule
