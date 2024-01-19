
//This is a generated file
module sc_lec_hs_channel_regs (

  output logic cfg_rw_uplink_cfg__scrambler_bypass,
  output logic cfg_rw_uplink_cfg__scrambler_rst,
  output logic cfg_rw_uplink_cfg__fec_bypass,
  output logic cfg_rw_uplink_cfg__interleaver_bypass,
  output logic [3:0] cfg_rw_uplink_cfg__test_pattern,
  output logic cfg_rw_uplink_cfg__data_rate,
  output logic cfg_rw_uplink_cfg__enable,
  output logic [15:0] cfg_rw_uplink_ctp_high_cfg__constant_test_pattern,
  output logic [15:0] cfg_rw_uplink_ctp_low_cfg__constant_test_pattern,
  output logic cfg_rw_gwt_psi_cfg_part1__en,
  output logic cfg_rw_gwt_psi_cfg_part1__rst,
  output logic [1:0] cfg_rw_gwt_psi_cfg_part1__cfg_dll_su,
  output logic cfg_rw_gwt_psi_cfg_part1__en_dll_su,
  output logic cfg_rw_gwt_psi_cfg_part1__rst_pll_ref,
  output logic cfg_rw_gwt_psi_cfg_part1__rst_dll,
  output logic [2:0] cfg_rw_gwt_psi_cfg_part1__cfg_dll,
  output logic cfg_rw_gwt_psi_cfg_part1__rst_bgr,
  output logic [1:0] cfg_rw_gwt_psi_cfg_part1__cfg_ldo,
  output logic [2:0] cfg_rw_gwt_psi_cfg_part1__cfg_pll_hi,
  output logic [15:0] cfg_rw_gwt_psi_cfg_part2__cfg_pll_lo,
  output logic [7:0] cfg_rw_gwt_psi_cfg_part3__cfg_bgr,
  input  logic cfg_ro_gwt_psi_status__lock_pll,
  input  logic cfg_ro_gwt_psi_status__lock_dll,
  input  logic [5:0] cfg_ro_gwt_psi_status__monitor,
  output logic [7:0] cfg_rw_gwt_psi_fsm_part1__cnt_rst_bgr_cfg,
  output logic [7:0] cfg_rw_gwt_psi_fsm_part1__cnt_rst_start_pll_cfg,
  output logic [7:0] cfg_rw_gwt_psi_fsm_part2__cnt_rst_wait_pll_cfg,
  output logic [7:0] cfg_rw_gwt_psi_fsm_part2__cnt_rst_wait_dll_cfg,
  output logic cfg_rw_prbs_cfg__rst,
  output logic cfg_rw_prbs_cfg__prbs_on,
  output logic [5:0] cfg_rw_prbs_cfg__channel_mux,
  input  logic [15:0] cfg_ro_prbs_error_counter__cnt_16bit,

  input  logic clk_i,
  input  logic rst_i,
  input  logic wen_i,
  input  logic [7:0] adr_i,
  input  logic [15:0] dat_i,
  output logic [15:0] dat_o
);

  ////////////////////////////////////////////////////////////////////////////
  // Register: uplink_cfg address:8'h0
  logic reg_uplink_cfg_wen;
  logic [9:0] reg_uplink_cfg_q;
  logic [9:0] reg_uplink_cfg_rst;

  assign reg_uplink_cfg_wen = wen_i & (adr_i == 8'h0);

  assign reg_uplink_cfg_rst[0:0] = 1'h1;
  assign reg_uplink_cfg_rst[1:1] = 1'h0;
  assign reg_uplink_cfg_rst[2:2] = 1'h1;
  assign reg_uplink_cfg_rst[3:3] = 1'h1;
  assign reg_uplink_cfg_rst[7:4] = 4'h0;
  assign reg_uplink_cfg_rst[8:8] = 1'h0;
  assign reg_uplink_cfg_rst[9:9] = 1'h1;

  assign cfg_rw_uplink_cfg__scrambler_bypass = reg_uplink_cfg_q[0:0];
  assign cfg_rw_uplink_cfg__scrambler_rst = reg_uplink_cfg_q[1:1];
  assign cfg_rw_uplink_cfg__fec_bypass = reg_uplink_cfg_q[2:2];
  assign cfg_rw_uplink_cfg__interleaver_bypass = reg_uplink_cfg_q[3:3];
  assign cfg_rw_uplink_cfg__test_pattern = reg_uplink_cfg_q[7:4];
  assign cfg_rw_uplink_cfg__data_rate = reg_uplink_cfg_q[8:8];
  assign cfg_rw_uplink_cfg__enable = reg_uplink_cfg_q[9:9];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_uplink_cfg_q <= reg_uplink_cfg_rst;
    end else begin
      reg_uplink_cfg_q <= reg_uplink_cfg_wen ? dat_i[9:0] : reg_uplink_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: uplink_ctp_high_cfg address:8'h1
  logic reg_uplink_ctp_high_cfg_wen;
  logic [15:0] reg_uplink_ctp_high_cfg_q;
  logic [15:0] reg_uplink_ctp_high_cfg_rst;

  assign reg_uplink_ctp_high_cfg_wen = wen_i & (adr_i == 8'h1);

  assign reg_uplink_ctp_high_cfg_rst[15:0] = 16'h0;

  assign cfg_rw_uplink_ctp_high_cfg__constant_test_pattern = reg_uplink_ctp_high_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_uplink_ctp_high_cfg_q <= reg_uplink_ctp_high_cfg_rst;
    end else begin
      reg_uplink_ctp_high_cfg_q <= reg_uplink_ctp_high_cfg_wen ? dat_i[15:0] : reg_uplink_ctp_high_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: uplink_ctp_low_cfg address:8'h2
  logic reg_uplink_ctp_low_cfg_wen;
  logic [15:0] reg_uplink_ctp_low_cfg_q;
  logic [15:0] reg_uplink_ctp_low_cfg_rst;

  assign reg_uplink_ctp_low_cfg_wen = wen_i & (adr_i == 8'h2);

  assign reg_uplink_ctp_low_cfg_rst[15:0] = 16'h1;

  assign cfg_rw_uplink_ctp_low_cfg__constant_test_pattern = reg_uplink_ctp_low_cfg_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_uplink_ctp_low_cfg_q <= reg_uplink_ctp_low_cfg_rst;
    end else begin
      reg_uplink_ctp_low_cfg_q <= reg_uplink_ctp_low_cfg_wen ? dat_i[15:0] : reg_uplink_ctp_low_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: gwt_psi_cfg_part1 address:8'h3
  logic reg_gwt_psi_cfg_part1_wen;
  logic [15:0] reg_gwt_psi_cfg_part1_q;
  logic [15:0] reg_gwt_psi_cfg_part1_rst;

  assign reg_gwt_psi_cfg_part1_wen = wen_i & (adr_i == 8'h3);

  assign reg_gwt_psi_cfg_part1_rst[0:0] = 1'h1;
  assign reg_gwt_psi_cfg_part1_rst[1:1] = 1'h1;
  assign reg_gwt_psi_cfg_part1_rst[3:2] = 2'h0;
  assign reg_gwt_psi_cfg_part1_rst[4:4] = 1'h0;
  assign reg_gwt_psi_cfg_part1_rst[5:5] = 1'h1;
  assign reg_gwt_psi_cfg_part1_rst[6:6] = 1'h1;
  assign reg_gwt_psi_cfg_part1_rst[9:7] = 3'h0;
  assign reg_gwt_psi_cfg_part1_rst[10:10] = 1'h1;
  assign reg_gwt_psi_cfg_part1_rst[12:11] = 2'h0;
  assign reg_gwt_psi_cfg_part1_rst[15:13] = 3'h0;

  assign cfg_rw_gwt_psi_cfg_part1__en = reg_gwt_psi_cfg_part1_q[0:0];
  assign cfg_rw_gwt_psi_cfg_part1__rst = reg_gwt_psi_cfg_part1_q[1:1];
  assign cfg_rw_gwt_psi_cfg_part1__cfg_dll_su = reg_gwt_psi_cfg_part1_q[3:2];
  assign cfg_rw_gwt_psi_cfg_part1__en_dll_su = reg_gwt_psi_cfg_part1_q[4:4];
  assign cfg_rw_gwt_psi_cfg_part1__rst_pll_ref = reg_gwt_psi_cfg_part1_q[5:5];
  assign cfg_rw_gwt_psi_cfg_part1__rst_dll = reg_gwt_psi_cfg_part1_q[6:6];
  assign cfg_rw_gwt_psi_cfg_part1__cfg_dll = reg_gwt_psi_cfg_part1_q[9:7];
  assign cfg_rw_gwt_psi_cfg_part1__rst_bgr = reg_gwt_psi_cfg_part1_q[10:10];
  assign cfg_rw_gwt_psi_cfg_part1__cfg_ldo = reg_gwt_psi_cfg_part1_q[12:11];
  assign cfg_rw_gwt_psi_cfg_part1__cfg_pll_hi = reg_gwt_psi_cfg_part1_q[15:13];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_gwt_psi_cfg_part1_q <= reg_gwt_psi_cfg_part1_rst;
    end else begin
      reg_gwt_psi_cfg_part1_q <= reg_gwt_psi_cfg_part1_wen ? dat_i[15:0] : reg_gwt_psi_cfg_part1_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: gwt_psi_cfg_part2 address:8'h4
  logic reg_gwt_psi_cfg_part2_wen;
  logic [15:0] reg_gwt_psi_cfg_part2_q;
  logic [15:0] reg_gwt_psi_cfg_part2_rst;

  assign reg_gwt_psi_cfg_part2_wen = wen_i & (adr_i == 8'h4);

  assign reg_gwt_psi_cfg_part2_rst[15:0] = 16'h0;

  assign cfg_rw_gwt_psi_cfg_part2__cfg_pll_lo = reg_gwt_psi_cfg_part2_q[15:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_gwt_psi_cfg_part2_q <= reg_gwt_psi_cfg_part2_rst;
    end else begin
      reg_gwt_psi_cfg_part2_q <= reg_gwt_psi_cfg_part2_wen ? dat_i[15:0] : reg_gwt_psi_cfg_part2_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: gwt_psi_cfg_part3 address:8'h5
  logic reg_gwt_psi_cfg_part3_wen;
  logic [7:0] reg_gwt_psi_cfg_part3_q;
  logic [7:0] reg_gwt_psi_cfg_part3_rst;

  assign reg_gwt_psi_cfg_part3_wen = wen_i & (adr_i == 8'h5);

  assign reg_gwt_psi_cfg_part3_rst[7:0] = 8'h0;

  assign cfg_rw_gwt_psi_cfg_part3__cfg_bgr = reg_gwt_psi_cfg_part3_q[7:0];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_gwt_psi_cfg_part3_q <= reg_gwt_psi_cfg_part3_rst;
    end else begin
      reg_gwt_psi_cfg_part3_q <= reg_gwt_psi_cfg_part3_wen ? dat_i[7:0] : reg_gwt_psi_cfg_part3_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: gwt_psi_fsm_part1 address:8'h7
  logic reg_gwt_psi_fsm_part1_wen;
  logic [15:0] reg_gwt_psi_fsm_part1_q;
  logic [15:0] reg_gwt_psi_fsm_part1_rst;

  assign reg_gwt_psi_fsm_part1_wen = wen_i & (adr_i == 8'h7);

  assign reg_gwt_psi_fsm_part1_rst[7:0] = 8'h4;
  assign reg_gwt_psi_fsm_part1_rst[15:8] = 8'h4;

  assign cfg_rw_gwt_psi_fsm_part1__cnt_rst_bgr_cfg = reg_gwt_psi_fsm_part1_q[7:0];
  assign cfg_rw_gwt_psi_fsm_part1__cnt_rst_start_pll_cfg = reg_gwt_psi_fsm_part1_q[15:8];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_gwt_psi_fsm_part1_q <= reg_gwt_psi_fsm_part1_rst;
    end else begin
      reg_gwt_psi_fsm_part1_q <= reg_gwt_psi_fsm_part1_wen ? dat_i[15:0] : reg_gwt_psi_fsm_part1_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: gwt_psi_fsm_part2 address:8'h8
  logic reg_gwt_psi_fsm_part2_wen;
  logic [15:0] reg_gwt_psi_fsm_part2_q;
  logic [15:0] reg_gwt_psi_fsm_part2_rst;

  assign reg_gwt_psi_fsm_part2_wen = wen_i & (adr_i == 8'h8);

  assign reg_gwt_psi_fsm_part2_rst[7:0] = 8'h78;
  assign reg_gwt_psi_fsm_part2_rst[15:8] = 8'h78;

  assign cfg_rw_gwt_psi_fsm_part2__cnt_rst_wait_pll_cfg = reg_gwt_psi_fsm_part2_q[7:0];
  assign cfg_rw_gwt_psi_fsm_part2__cnt_rst_wait_dll_cfg = reg_gwt_psi_fsm_part2_q[15:8];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_gwt_psi_fsm_part2_q <= reg_gwt_psi_fsm_part2_rst;
    end else begin
      reg_gwt_psi_fsm_part2_q <= reg_gwt_psi_fsm_part2_wen ? dat_i[15:0] : reg_gwt_psi_fsm_part2_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_cfg address:8'h9
  logic reg_prbs_cfg_wen;
  logic [7:0] reg_prbs_cfg_q;
  logic [7:0] reg_prbs_cfg_rst;

  assign reg_prbs_cfg_wen = wen_i & (adr_i == 8'h9);

  assign reg_prbs_cfg_rst[0:0] = 1'h0;
  assign reg_prbs_cfg_rst[1:1] = 1'h0;
  assign reg_prbs_cfg_rst[7:2] = 6'h0;

  assign cfg_rw_prbs_cfg__rst = reg_prbs_cfg_q[0:0];
  assign cfg_rw_prbs_cfg__prbs_on = reg_prbs_cfg_q[1:1];
  assign cfg_rw_prbs_cfg__channel_mux = reg_prbs_cfg_q[7:2];

  always @(posedge clk_i or posedge rst_i) begin
    if (rst_i) begin
      reg_prbs_cfg_q <= reg_prbs_cfg_rst;
    end else begin
      reg_prbs_cfg_q <= reg_prbs_cfg_wen ? dat_i[7:0] : reg_prbs_cfg_q;
    end
  end
  ////////////////////////////////////////////////////////////////////////////


  ////////////////////////////////////////////////////////////////////////////
  // Register: gwt_psi_status address:8'h6
  logic [7:0] reg_gwt_psi_status_q;
  assign reg_gwt_psi_status_q[0:0] = cfg_ro_gwt_psi_status__lock_pll;
  assign reg_gwt_psi_status_q[1:1] = cfg_ro_gwt_psi_status__lock_dll;
  assign reg_gwt_psi_status_q[7:2] = cfg_ro_gwt_psi_status__monitor;
  ////////////////////////////////////////////////////////////////////////////

  ////////////////////////////////////////////////////////////////////////////
  // Register: prbs_error_counter address:8'ha
  logic [15:0] reg_prbs_error_counter_q;
  assign reg_prbs_error_counter_q[15:0] = cfg_ro_prbs_error_counter__cnt_16bit;
  ////////////////////////////////////////////////////////////////////////////


  // Readout multiplexer
  logic [15:0] data_read_mux;
  always @(*)
    case (adr_i)
      8'h0: data_read_mux = {6'h0, reg_uplink_cfg_q};
      8'h1: data_read_mux = reg_uplink_ctp_high_cfg_q;
      8'h2: data_read_mux = reg_uplink_ctp_low_cfg_q;
      8'h3: data_read_mux = reg_gwt_psi_cfg_part1_q;
      8'h4: data_read_mux = reg_gwt_psi_cfg_part2_q;
      8'h5: data_read_mux = {8'h0, reg_gwt_psi_cfg_part3_q};
      8'h6: data_read_mux = {8'h0, reg_gwt_psi_status_q};
      8'h7: data_read_mux = reg_gwt_psi_fsm_part1_q;
      8'h8: data_read_mux = reg_gwt_psi_fsm_part2_q;
      8'h9: data_read_mux = {8'h0, reg_prbs_cfg_q};
      8'ha: data_read_mux = reg_prbs_error_counter_q;
      default: data_read_mux = 16'hDEAD;
    endcase
  assign dat_o = data_read_mux;

endmodule
