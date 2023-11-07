// GWT-PSI serializer wrapper
// Creates a wrapper over NIKHEF's GWT_PSI block

`timescale 1ps / 1ps

module gwt_psi_wrapper (
    input  wire        clk_i,
    input  wire        rst_i,
    input  wire        en_i,
    input  wire [31:0] data_32b_320M_i,
    input  wire [ 1:0] cfg_su_dll_i,
    input  wire        en_su_dll_i,
    input  wire        clk_ref_i,
    input  wire        rst_ref_i,
    input  wire [18:0] cfg_pll_i,
    input  wire        rst_dll_i,
    input  wire [ 2:0] cfg_dll_i,
    input  wire        rst_bgr_i,
    input  wire [ 1:0] cfg_ldo_i,
    input  wire [ 7:0] cfg_bgr_i,
    output wire        lock_pll_o,
    output wire        lock_dll_o,
    output wire [ 5:0] monitor_o,
    output wire        sdata_o,
    output wire        sdata_n_o
);

  ni_gwt_psi_m gwt_psi (
      // Digital data IF
      .clk_dp_i    (clk_i),
      .rst_dp_i    (rst_i),
      .en_i        (en_i),
      .pdata_i     (data_32b_320M_i),
      // Digital configuration IF
      .cfg_su_dll_i(cfg_su_dll_i),
      .en_su_dll_i (en_su_dll_i),
      // PLL IF
      .clk_ref_i   (clk_ref_i),
      .rst_ref_i   (rst_ref_i),
      .cfg_pll_i   (cfg_pll_i),
      // DLL IF
      .rst_dll_i   (rst_dll_i),
      .cfg_dll_i   (cfg_dll_i),
      // Serial data IF
      .sdata_o     (sdata_o),
      .sdata_n_o   (sdata_n_o),
      // Digital monitor IF
      .lock_pll_o  (lock_pll_o),
      .lock_dll_o  (lock_dll_o),
      .monitor_o   (monitor_o),
      // Bandgap and LDO configuration IF
      .rst_bgr_i   (rst_bgr_i),
      .cfg_ldo_i   (cfg_ldo_i),
      .cfg_bgr_i   (cfg_bgr_i)
  );

endmodule
