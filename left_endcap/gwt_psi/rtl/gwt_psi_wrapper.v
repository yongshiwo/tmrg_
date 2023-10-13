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

  reg [4:0] cnt;
  reg rst;
  always @(posedge clk_gwt_psi_ref_40M_i) begin
    if (!reset_analog_core_i) begin
      cnt <= #1 4'd0;
      rst <= #1 1;
    end else if (cnt == 5'h1F) begin
      rst <= #1 1;
    end else begin
      cnt <= #1 cnt + 4'd1;
      rst <= #1 0;
    end
  end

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
endmodule
