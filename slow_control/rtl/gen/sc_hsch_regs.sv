
//This is a generated file
module sc_hsch_regs (

  output logic cfg_rw_uplink_cfg__scrambler_bypass,
  output logic cfg_rw_uplink_cfg__scrambler_rst,
  output logic cfg_rw_uplink_cfg__fec_bypass,
  output logic cfg_rw_uplink_cfg__interleaver_bypass,
  output logic [3:0] cfg_rw_uplink_cfg__test_pattern,
  output logic [15:0] cfg_rw_uplink_ctp_high_cfg__constant_test_pattern,
  output logic [15:0] cfg_rw_uplink_ctp_low_cfg__constant_test_pattern,
  output logic cfg_rw_gwt_psi_cfg__enable,
  output logic [5:0] cfg_rw_gwt_psi_cfg__dll_lock_threshold,
  output logic [1:0] cfg_rw_gwt_psi_cfg__dll_confirm_count_select,
  output logic cfg_rw_gwt_psi_cfg__startup_enable,
  input  logic cfg_ro_gwt_psi_status__lock,

  input  logic clk,
  input  logic rst,
  input  logic wen_i,
  input  logic [6:0] adr_i,
  input  logic [15:0] dat_i,
  output logic [15:0] dat_o
);

  ////////////////////////////////////////////////////////////////////////////
  // Register: uplink_cfg address:7'h0
  logic reg_uplink_cfg_wen;
  logic [7:0] reg_uplink_cfg_q;
  logic [7:0] reg_uplink_cfg_rst;

  assign reg_uplink_cfg_wen = wen_i & (adr_i == 7'h0);

  assign reg_uplink_cfg_rst[0:0] = 1'h1;
  assign reg_uplink_cfg_rst[1:1] = 1'h0;
  assign reg_uplink_cfg_rst[2:2] = 1'h1;
  assign reg_uplink_cfg_rst[3:3] = 1'h1;
  assign reg_uplink_cfg_rst[7:4] = 4'h0;

  assign cfg_rw_uplink_cfg__scrambler_bypass = reg_uplink_cfg_q[0:0];
  assign cfg_rw_uplink_cfg__scrambler_rst = reg_uplink_cfg_q[1:1];
  assign cfg_rw_uplink_cfg__fec_bypass = reg_uplink_cfg_q[2:2];
  assign cfg_rw_uplink_cfg__interleaver_bypass = reg_uplink_cfg_q[3:3];
  assign cfg_rw_uplink_cfg__test_pattern = reg_uplink_cfg_q[7:4];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_uplink_cfg_q <= reg_uplink_cfg_rst;
    end else begin
      reg_uplink_cfg_q <= reg_uplink_cfg_wen ? dat_i[7:0] : reg_uplink_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: uplink_ctp_high_cfg address:7'h1
  logic reg_uplink_ctp_high_cfg_wen;
  logic [15:0] reg_uplink_ctp_high_cfg_q;
  logic [15:0] reg_uplink_ctp_high_cfg_rst;

  assign reg_uplink_ctp_high_cfg_wen = wen_i & (adr_i == 7'h1);

  assign reg_uplink_ctp_high_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_uplink_ctp_high_cfg__constant_test_pattern = reg_uplink_ctp_high_cfg_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_uplink_ctp_high_cfg_q <= reg_uplink_ctp_high_cfg_rst;
    end else begin
      reg_uplink_ctp_high_cfg_q <= reg_uplink_ctp_high_cfg_wen ? dat_i[15:0] : reg_uplink_ctp_high_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: uplink_ctp_low_cfg address:7'h2
  logic reg_uplink_ctp_low_cfg_wen;
  logic [15:0] reg_uplink_ctp_low_cfg_q;
  logic [15:0] reg_uplink_ctp_low_cfg_rst;

  assign reg_uplink_ctp_low_cfg_wen = wen_i & (adr_i == 7'h2);

  assign reg_uplink_ctp_low_cfg_rst[15:0] = 16'h1;

  assign cfg_rw_uplink_ctp_low_cfg__constant_test_pattern = reg_uplink_ctp_low_cfg_q[15:0];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_uplink_ctp_low_cfg_q <= reg_uplink_ctp_low_cfg_rst;
    end else begin
      reg_uplink_ctp_low_cfg_q <= reg_uplink_ctp_low_cfg_wen ? dat_i[15:0] : reg_uplink_ctp_low_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: gwt_psi_cfg address:7'h3
  logic reg_gwt_psi_cfg_wen;
  logic [9:0] reg_gwt_psi_cfg_q;
  logic [9:0] reg_gwt_psi_cfg_rst;

  assign reg_gwt_psi_cfg_wen = wen_i & (adr_i == 7'h3);

  assign reg_gwt_psi_cfg_rst[0:0] = 1'h1;
  assign reg_gwt_psi_cfg_rst[6:1] = 6'ha;
  assign reg_gwt_psi_cfg_rst[8:7] = 2'h1;
  assign reg_gwt_psi_cfg_rst[9:9] = 1'h1;

  assign cfg_rw_gwt_psi_cfg__enable = reg_gwt_psi_cfg_q[0:0];
  assign cfg_rw_gwt_psi_cfg__dll_lock_threshold = reg_gwt_psi_cfg_q[6:1];
  assign cfg_rw_gwt_psi_cfg__dll_confirm_count_select = reg_gwt_psi_cfg_q[8:7];
  assign cfg_rw_gwt_psi_cfg__startup_enable = reg_gwt_psi_cfg_q[9:9];

  always @(posedge clk or posedge rst) begin
    if (rst) begin
      reg_gwt_psi_cfg_q <= reg_gwt_psi_cfg_rst;
    end else begin
      reg_gwt_psi_cfg_q <= reg_gwt_psi_cfg_wen ? dat_i[9:0] : reg_gwt_psi_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////


  ////////////////////////////////////////////////////////////////////////////
  // Register: gwt_psi_status address:7'h4
  logic [0:0] reg_gwt_psi_status_q;
  assign reg_gwt_psi_status_q[0:0] = cfg_ro_gwt_psi_status__lock;
  ////////////////////////////////////////////////////////////////////////////


  // Readout multiplexer
  logic [15:0] data_read_mux;
  always @(*)
    case (adr_i)
      7'h0: data_read_mux = {8'h0, reg_uplink_cfg_q};
      7'h1: data_read_mux = reg_uplink_ctp_high_cfg_q;
      7'h2: data_read_mux = reg_uplink_ctp_low_cfg_q;
      7'h3: data_read_mux = {6'h0, reg_gwt_psi_cfg_q};
      7'h4: data_read_mux = {15'h0, reg_gwt_psi_status_q};
      default: data_read_mux = 16'hDEAD;
    endcase
  assign dat_o = data_read_mux;

endmodule
